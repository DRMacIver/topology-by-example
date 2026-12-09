/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
import TopologyByExample.Theorems.RightRayArcs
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
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
private theorem fact4 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
private theorem fact5 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact6 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
private theorem fact7 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact8 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact9 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic24 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact10 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
private theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact12 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
private theorem fact13 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic35 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic28 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact22 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact23 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact24 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact25 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h35 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h35
  have h36 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h35
    exact (inferInstance))
  let : Nonempty ℝ := h36
  have h37 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h37
  have h38 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h39 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h35
    let h_nonempty := h36
    let h_no_bot := h37
    let h_embeds_in_reals := h38
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h35
    let h_nonempty := h36
    let h_no_bot := h37
    let h_embeds_in_reals := h38
    let h_countable_coinitial := h39
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact26 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic86 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
private theorem fact27 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact28 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h45 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h45
  (by
    let X := ℝ
    let h_nontrivial := h45
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact29 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic23 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
private theorem fact30 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact31 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact32 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic5 _ _ fact10 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact33 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact34 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact35 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact36 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact37 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact39 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h65 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h65
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h65
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact43 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact40 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact44 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h77 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h77
  have h78 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h77
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h78
  have h79 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h79
  have h80 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h80
  have h81 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h77
    let h_nonempty := h78
    let h_no_bot := h79
    let h_countable := h80
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h77
    let h_nonempty := h78
    let h_no_bot := h79
    let h_countable := h80
    let h_countable_coinitial := h81
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact45 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact46 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact47 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic16 _ _ _ fact34 fact46 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact48 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic87 _ _ _ fact33 fact39 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact50 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact48 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact51 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h93 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h93
  (by
    let X := ℕᵒᵈ
    let h_countable := h93
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact52 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact49 fact39 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact53 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic79 _ _ _ fact51 fact52 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact49 fact39 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact55 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h101 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h101
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h101
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact56 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic108 _ _ _ _ fact55 fact33 fact39 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact57 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact58 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact59 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact60 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact59 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact61 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact62 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic8 _ _ fact57 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact63 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact64 : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) := TopologyByExample.HomeoGroups.rightOrderNat_rigid
private theorem fact65 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact66 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact67 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact68 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact69 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕ)))
private theorem fact70 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h127 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h127
  (by
    let X := ℕ
    let h_nontrivial := h127
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact71 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic29 _ _ _ fact64 fact70 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact72 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic8 _ _ fact71 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact73 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
private theorem fact75 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact76 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic78 _ _ _ _ fact67 fact73 fact75 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact77 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact78 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h143 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h143
  have h144 : Countable ℕ := inferInstance
  let : Countable ℕ := h144
  have h145 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h143
    let h_countable := h144
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h143
    let h_countable := h144
    let h_countable_cofinal := h145
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (Topology.WithUpper ℕ) := by
  have h147 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h148 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h147
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h148
  have h146 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h147
    let h_nonempty := h148
    exact (inferInstance))
  exact h146
private theorem fact80 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h149 : Nonempty (Topology.WithUpper ℕ) := condition79
  propLogic8 _ _ fact78 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
private theorem fact81 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact80 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
private theorem fact82 : ¬(Finite (Topology.WithUpper ℕ)) :=
  propLogic14 _ _ _ fact73 fact81 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper ℕ)))
private theorem fact83 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic16 _ _ _ fact65 fact82 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕ)))
private theorem fact84 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic29 _ _ _ fact64 fact70 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact85 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ) :=
  propLogic87 _ _ _ fact64 fact70 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)) (h2 := h2))
private theorem fact86 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact84 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
private theorem fact87 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic29 _ _ _ fact85 fact70 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact88 : Countable (Topology.WithUpper ℕ) :=
  have h164 : Countable ℕ := inferInstance
  let : Countable ℕ := h164
  (by
    let X := ℕ
    let h_countable := h164
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact89 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact90 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact91 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic86 _ _ _ fact90 fact75 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact92 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic3 _ _ _ fact88 fact91 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact93 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact94 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic23 _ _ _ fact93 fact70 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact95 : CompactSpace (Topology.WithUpper ℕ) :=
  have h176 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h176
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
private theorem fact96 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact97 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact98 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ)) :=
  propLogic8 _ _ fact94 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕ)))
private theorem fact100 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic86 _ _ _ Shared01.fact38 Shared01.fact30 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic8 _ _ fact100 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact102 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic78 _ _ _ _ Shared01.fact20 Shared03.fact84 Shared01.fact36 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact103 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic5 _ _ fact100 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic78 _ _ _ _ Shared01.fact20 Shared03.fact84 Shared01.fact36 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic29 _ _ _ Shared01.fact43 Shared01.fact41 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
-- 00000010001101000001000: right-order-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ))) ∧ (¬(T1Space (Topology.WithUpper ℝ))) ∧ (¬(T2Space (Topology.WithUpper ℝ))) ∧ (¬(CompactSpace (Topology.WithUpper ℝ))) ∧ (PreconnectedSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℝ))) ∧ (¬(Finite (Topology.WithUpper ℝ))) := ⟨fact1, fact3, fact11, fact14, fact2, fact0, fact9, fact15, fact16, fact17, fact18, fact5, fact19, fact4, fact20, fact21, fact26, fact29, fact30, fact8, fact31, fact13, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Topology.WithUpper ℝ) = (fun i ↦ (535616 : Nat).testBit i.val) :=
  Core.mk_realises 535616 (dec_false fact1) (dec_false fact3) (dec_false fact11) (dec_false fact14) (dec_false fact2) (dec_false fact0) (dec_true fact9) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact5) (dec_false fact19) (dec_true fact4) (dec_false fact20) (dec_false fact21) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_true fact8) (dec_false fact31) (dec_false fact13) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (535616 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℝ), inferInstance, fact12, realises2⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact33, fact34, fact35, fact36, fact37, fact38, fact40, fact41, fact42, fact43, fact47, fact48, fact49, fact50, fact53, fact54, fact56, fact57, fact45, fact61, fact62, fact52, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact47) (dec_false fact48) (dec_true fact49) (dec_false fact50) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_false fact57) (dec_false fact45) (dec_true fact61) (dec_false fact62) (dec_false fact52) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact63, realises48⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨fact64, fact65, fact66, fact67, fact68, fact69, fact71, fact72, fact76, fact77, fact83, fact84, fact85, fact86, fact74, fact87, fact92, fact94, fact95, fact98, fact99, fact75, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_false fact71) (dec_false fact72) (dec_false fact76) (dec_false fact77) (dec_false fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact74) (dec_false fact87) (dec_false fact92) (dec_false fact94) (dec_true fact95) (dec_true fact98) (dec_false fact99) (dec_false fact75) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, fact73, realises49⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared01.fact19, Shared01.fact33, Shared01.fact38, Shared01.fact20, Shared01.fact34, Shared01.fact23, fact100, fact101, fact102, fact103, Shared01.fact40, Shared01.fact45, Shared01.fact43, fact104, Shared01.fact37, fact105, Shared03.fact71, Shared03.fact66, Shared03.fact64, Shared01.fact26, Shared03.fact79, Shared01.fact36, Shared03.fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared01.fact19) (dec_true Shared01.fact33) (dec_true Shared01.fact38) (dec_true Shared01.fact20) (dec_true Shared01.fact34) (dec_true Shared01.fact23) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false Shared01.fact40) (dec_false Shared01.fact45) (dec_true Shared01.fact43) (dec_false fact104) (dec_false Shared01.fact37) (dec_false fact105) (dec_true Shared03.fact71) (dec_true Shared03.fact66) (dec_true Shared03.fact64) (dec_true Shared01.fact26) (dec_true Shared03.fact79) (dec_false Shared01.fact36) (dec_false Shared03.fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared03.fact84, realises53⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
