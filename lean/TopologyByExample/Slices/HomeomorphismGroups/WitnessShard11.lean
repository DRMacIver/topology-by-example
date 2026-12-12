/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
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
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SharpLayeredSpace
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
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
Generated witness proof shard 11 for explicit study spaces.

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
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
private theorem fact4 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
private theorem fact5 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact6 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
private theorem fact7 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact8 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact9 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic12 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact10 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
private theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact12 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
private theorem fact13 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic37 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic93 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact22 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact23 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact24 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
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
  propLogic138 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
private theorem fact27 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact28 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h45 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h45
  (by
    let X := ℝ
    let h_nontrivial := h45
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact29 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic27 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
private theorem fact30 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact31 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact32 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic11 _ _ fact10 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact33 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact34 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact35 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact36 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact37 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact39 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h65 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h65
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h65
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic20 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact41 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact42 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h71 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h71
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h71
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact43 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic149 _ _ _ _ fact42 fact33 fact39 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact44 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic22 _ _ _ fact41 fact43 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact45 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact44 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact40 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact47 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h82 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h82
  have h83 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h82
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h83
  have h84 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h84
  have h85 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h85
  have h86 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h82
    let h_nonempty := h83
    let h_no_bot := h84
    let h_countable := h85
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h82
    let h_nonempty := h83
    let h_no_bot := h84
    let h_countable := h85
    let h_countable_coinitial := h86
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact48 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact49 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact48 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact50 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ _ fact34 fact49 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic20 _ _ _ fact33 fact39 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact52 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic139 _ _ _ fact33 fact39 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact53 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact54 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h99 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h99
  (by
    let X := ℕᵒᵈ
    let h_countable := h99
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact55 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h101 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h101
  have h102 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h101
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h101
    let h_countable_cofinal_below := h102
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem fact56 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic30 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic29 _ _ _ fact56 fact51 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic20 _ _ _ fact52 fact39 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact59 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact60 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact61 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact62 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact63 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact65 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic20 _ _ _ fact52 fact39 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact66 : TopologyByExample.RigidSpace (Topology.WithUpper ℕ) := TopologyByExample.HomeoGroups.rightOrderNat_rigid
private theorem fact67 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact68 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact69 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact70 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕ)))
private theorem fact71 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕ)))
private theorem fact72 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h132 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h132
  (by
    let X := ℕ
    let h_nontrivial := h132
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic20 _ _ _ fact66 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact74 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact75 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
private theorem fact76 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ)) := TopologyByExample.HomeoGroups.rightOrderNat_not_cdh
private theorem fact77 : ¬(DiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ fact76 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact78 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic109 _ _ _ _ fact69 fact75 fact77 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact79 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ fact73 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact80 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h148 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h148
  have h149 : Countable ℕ := inferInstance
  let : Countable ℕ := h149
  have h150 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h148
    let h_countable := h149
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h148
    let h_countable := h149
    let h_countable_cofinal := h150
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty (Topology.WithUpper ℕ) := by
  have h152 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h153 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h152
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h153
  have h151 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h152
    let h_nonempty := h153
    exact (inferInstance))
  exact h151
private theorem fact82 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have _h154 : Nonempty (Topology.WithUpper ℕ) := condition81
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
private theorem fact83 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ fact82 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
private theorem fact84 : ¬(Finite (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ _ fact75 fact83 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper ℕ)))
private theorem fact85 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic9 _ _ _ fact67 fact84 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕ)))
private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ)) :=
  propLogic20 _ _ _ fact66 fact72 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact87 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ) :=
  propLogic139 _ _ _ fact66 fact72 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)) (h2 := h2))
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ fact86 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
private theorem fact89 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic20 _ _ _ fact87 fact72 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact90 : Countable (Topology.WithUpper ℕ) :=
  have h169 : Countable ℕ := inferInstance
  let : Countable ℕ := h169
  (by
    let X := ℕ
    let h_countable := h169
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact91 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact92 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact93 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic138 _ _ _ fact92 fact77 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact94 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic14 _ _ _ fact90 fact93 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact95 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact96 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic27 _ _ _ fact95 fact72 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact97 : CompactSpace (Topology.WithUpper ℕ) :=
  have h181 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h181
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
private theorem fact98 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact99 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact100 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕ)))
private theorem fact102 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic138 _ _ _ Shared02.fact100 Shared02.fact96 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact103 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic109 _ _ _ _ Shared02.fact86 Shared02.fact110 Shared02.fact101 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact105 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic85 _ _ _ _ Shared02.fact87 Shared02.fact108 Shared02.fact101 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic109 _ _ _ _ Shared02.fact86 Shared02.fact110 Shared02.fact101 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ _ Shared02.fact107 Shared02.fact105 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h203 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h202 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact108 h203
  exact h202
private theorem fact110 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h205 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h204 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic11 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact110 h205
  exact h204
private theorem fact112 : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
private theorem fact113 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h207 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h206 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic16 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact112 fact113 h207
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h211 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h210 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact113 h211
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h212 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h209 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact115 h212
  exact h209
private theorem fact117 : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h215 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h214 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic11 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact110 h215
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h216 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h213 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic150 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact114 fact117 fact118 h216
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h217 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h208 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic27 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact116 fact119 h217
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h219 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h218 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic8 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact113 fact108 h219
  exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h221 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h220 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic11 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact121 h221
  exact h220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h223 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h222 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact115 h223
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h226 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h225 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic11 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) fact108 h226
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h227 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h224 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic29 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact113 fact124 h227
  exact h224
private theorem fact126 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h230 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h229 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic11 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact110 h230
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h231 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h228 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic132 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact113 fact126 fact127 h231
  exact h228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h233 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h232 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic104 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact112 fact127 h233
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h235 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h234 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic29 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact113 fact110 h235
  exact h234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h237 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h236 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic27 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact117 fact127 h237
  exact h236
private theorem fact132 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h239 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h238 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic27 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact132 fact124 h239
  exact h238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h241 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h240 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic28 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact126 fact116 fact131 h241
  exact h240
private theorem fact135 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h244 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h243 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact135 h244
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h245 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h242 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact136 h245
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h247 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h246 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact133 h247
  exact h246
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
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact33, fact34, fact35, fact36, fact37, fact38, fact40, fact44, fact45, fact46, fact50, fact51, fact52, fact53, fact57, fact58, fact43, fact59, fact48, fact63, fact64, fact65, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact33) (dec_true fact34) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_false fact40) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact57) (dec_false fact58) (dec_false fact43) (dec_false fact59) (dec_false fact48) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact41, realises48⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨fact66, fact67, fact68, fact69, fact70, fact71, fact73, fact74, fact78, fact79, fact85, fact86, fact87, fact88, fact76, fact89, fact94, fact96, fact97, fact100, fact101, fact77, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact73) (dec_false fact74) (dec_false fact78) (dec_false fact79) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact76) (dec_false fact89) (dec_false fact94) (dec_false fact96) (dec_true fact97) (dec_true fact100) (dec_false fact101) (dec_false fact77) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, fact75, realises49⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared02.fact85, Shared02.fact99, Shared02.fact100, Shared02.fact86, Shared02.fact111, Shared02.fact89, fact102, fact103, fact104, fact105, Shared02.fact104, Shared02.fact109, Shared02.fact107, fact106, Shared02.fact98, fact107, Shared02.fact102, Shared02.fact88, Shared02.fact87, Shared02.fact92, Shared02.fact108, Shared02.fact101, Shared02.fact103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared02.fact85) (dec_true Shared02.fact99) (dec_true Shared02.fact100) (dec_true Shared02.fact86) (dec_true Shared02.fact111) (dec_true Shared02.fact89) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false Shared02.fact104) (dec_false Shared02.fact109) (dec_true Shared02.fact107) (dec_false fact106) (dec_false Shared02.fact98) (dec_false fact107) (dec_true Shared02.fact102) (dec_true Shared02.fact88) (dec_true Shared02.fact87) (dec_true Shared02.fact92) (dec_true Shared02.fact108) (dec_false Shared02.fact101) (dec_false Shared02.fact103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared02.fact110, realises53⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨fact109, fact111, fact114, fact108, fact120, fact110, fact115, fact121, fact122, fact113, fact123, fact116, fact125, fact128, fact129, fact130, fact131, fact133, fact134, fact137, fact138, fact127, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false fact109) (dec_false fact111) (dec_true fact114) (dec_false fact108) (dec_false fact120) (dec_false fact110) (dec_true fact115) (dec_false fact121) (dec_false fact122) (dec_true fact113) (dec_true fact123) (dec_true fact116) (dec_false fact125) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_true fact137) (dec_false fact138) (dec_false fact127) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, fact126, realises78⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
