/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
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
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.CountableEndomorphisms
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
private noncomputable abbrev sp0 := (TopologyByExample.SierpinskiCube) ⊕ (Bool)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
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
  propLogic28 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact10 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
private theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic18 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact12 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
private theorem fact13 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic37 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic88 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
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
  propLogic121 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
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
  propLogic26 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
private theorem fact30 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact31 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact32 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ Shared00.fact104 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact34 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared00.fact105 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact35 : TopologyByExample.CountableEndomorphisms TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared00.fact105 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact36 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact37 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared00.fact105 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact39 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ Shared00.fact104 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact40 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic17 _ _ _ Shared00.fact107 fact39 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic35 _ _ _ Shared00.fact111 fact40 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact42 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic10 _ _ _ Shared00.fact110 fact42 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact44 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic38 _ _ _ fact45 fact39 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact47 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic3 _ _ _ Shared00.fact110 fact42 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact48 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic5 _ _ _ fact37 fact47 (fun _ _ ↦ «conditional_rule.open-orbits-torsion-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact49 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact50 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic106 _ _ _ Shared00.fact108 fact40 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
private theorem fact51 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic10 _ _ _ Shared00.fact110 fact51 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact53 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ fact51 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact54 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact55 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact56 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact57 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact58 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact60 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h103 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h103
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h103
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ _ fact54 fact60 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact62 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact63 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h109 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h109
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h109
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact64 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic143 _ _ _ _ fact63 fact54 fact60 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact62 fact64 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact67 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact68 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h120 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h120
  have h121 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h120
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h121
  have h122 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h122
  have h123 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h123
  have h124 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h120
    let h_nonempty := h121
    let h_no_bot := h122
    let h_countable := h123
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h120
    let h_nonempty := h121
    let h_no_bot := h122
    let h_countable := h123
    let h_countable_coinitial := h124
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact69 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact70 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact69 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact71 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic31 _ _ _ fact55 fact70 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact72 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ _ fact54 fact60 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact73 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic122 _ _ _ fact54 fact60 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact74 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact72 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact75 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h137 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h137
  (by
    let X := ℕᵒᵈ
    let h_countable := h137
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact76 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h139 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h139
  have h140 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h139
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h139
    let h_countable_cofinal_below := h140
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem fact77 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic9 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact78 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic99 _ _ _ fact77 fact72 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact79 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ _ fact73 fact60 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact80 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact81 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact82 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact83 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact84 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact86 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ _ fact73 fact60 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact87 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic121 _ _ _ Shared01.fact68 Shared01.fact64 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact88 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact89 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic114 _ _ _ _ Shared01.fact54 Shared01.fact78 Shared01.fact69 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact90 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact91 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic114 _ _ _ _ Shared01.fact54 Shared01.fact78 Shared01.fact69 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact92 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic3 _ _ _ Shared01.fact75 Shared01.fact73 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact93 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic67 _ _ _ Shared03.fact51 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h173 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty Bool := by
  have h176 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h176
  have h175 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h176
    exact (inferInstance))
  exact h175
private theorem fact96 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h174 : Nontrivial TopologyByExample.SierpinskiCube := condition94
  have _h177 : Nonempty Bool := condition95
  propLogic115 _ _ _ _ _ Shared00.fact107 Shared03.fact40 fact34 Shared03.fact47 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact97 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h180 : Nontrivial TopologyByExample.SierpinskiCube := condition94
  have _h181 : Nonempty Bool := condition95
  propLogic115 _ _ _ _ _ Shared00.fact107 Shared03.fact40 fact36 Shared03.fact46 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact98 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic66 _ _ _ Shared00.fact104 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact99 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h186 : Nontrivial TopologyByExample.SierpinskiCube := condition94
  have _h187 : Nonempty Bool := condition95
  propLogic115 _ _ _ _ _ Shared00.fact107 Shared03.fact40 fact37 Shared03.fact53 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact100 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h190 : Nontrivial TopologyByExample.SierpinskiCube := condition94
  have _h191 : Nonempty Bool := condition95
  propLogic116 _ _ _ _ _ Shared00.fact107 Shared03.fact40 fact38 Shared03.fact43 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact101 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h194 : Nontrivial TopologyByExample.SierpinskiCube := condition94
  have _h195 : Nonempty Bool := condition95
  propLogic117 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact107 Shared03.fact40 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact102 : T0Space (sp0) :=
  propLogic68 _ _ _ Shared00.fact110 Shared03.fact3 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact103 : ¬(T1Space (sp0)) :=
  propLogic71 _ _ _ fact42 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty TopologyByExample.SierpinskiCube := by
  have h205 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h205
private theorem fact106 : ¬(PreconnectedSpace (sp0)) :=
  have _h206 : Nonempty TopologyByExample.SierpinskiCube := condition105
  have _h207 : Nonempty Bool := condition95
  propLogic58 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact107 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact108 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic71 _ _ _ fact107 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact109 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic60 _ _ _ fact106 fact108 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact110 : ¬(DiscreteTopology (sp0)) :=
  propLogic71 _ _ _ fact40 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact111 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic48 _ _ _ fact106 fact110 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact112 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic7 _ _ _ Shared00.fact109 Shared03.fact48 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact113 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic71 _ _ _ fact48 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact114 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h223 : Nontrivial TopologyByExample.SierpinskiCube := condition94
  have _h224 : Nonempty Bool := condition95
  propLogic62 _ _ _ _ Shared00.fact107 Shared03.fact40 fact45 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact115 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact116 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared00.fact105 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact117 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic118 _ _ _ _ _ _ _ fact116 Shared03.fact33 Shared00.fact111 fact40 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact118 : ¬(T2Space (sp0)) :=
  propLogic71 _ _ _ fact51 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ _ fact102 fact118 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact120 : CompactSpace (sp0) :=
  propLogic68 _ _ _ Shared00.fact106 Shared03.fact9 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic71 _ _ _ fact53 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact122 : Finite (sp0) :=
  propLogic68 _ _ _ Shared00.fact105 Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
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
-- 01101100001010000011001: sierpinski-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact33, fact34, fact36, Shared00.fact104, fact37, fact38, fact41, fact43, fact44, fact46, Shared00.fact109, fact48, fact45, fact49, fact50, fact52, fact42, fact51, Shared00.fact106, Shared00.fact107, fact53, fact40, Shared00.fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact33) (dec_true fact34) (dec_true fact36) (dec_false Shared00.fact104) (dec_true fact37) (dec_true fact38) (dec_false fact41) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_true Shared00.fact109) (dec_false fact48) (dec_true fact45) (dec_false fact49) (dec_false fact50) (dec_false fact52) (dec_false fact42) (dec_false fact51) (dec_true Shared00.fact106) (dec_true Shared00.fact107) (dec_false fact53) (dec_false fact40) (dec_true Shared00.fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, Shared00.fact110, realises38⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact65, fact66, fact67, fact71, fact72, fact73, fact74, fact78, fact79, fact64, fact80, fact69, fact84, fact85, fact86, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_false fact61) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact78) (dec_false fact79) (dec_false fact64) (dec_false fact80) (dec_false fact69) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact62, realises48⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared01.fact53, Shared01.fact67, Shared01.fact68, Shared01.fact54, Shared01.fact79, Shared01.fact57, fact87, fact88, fact89, fact90, Shared01.fact72, Shared01.fact77, Shared01.fact75, fact91, Shared01.fact66, fact92, Shared01.fact70, Shared01.fact56, Shared01.fact55, Shared01.fact60, Shared01.fact76, Shared01.fact69, Shared01.fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared01.fact53) (dec_true Shared01.fact67) (dec_true Shared01.fact68) (dec_true Shared01.fact54) (dec_true Shared01.fact79) (dec_true Shared01.fact57) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false Shared01.fact72) (dec_false Shared01.fact77) (dec_true Shared01.fact75) (dec_false fact91) (dec_false Shared01.fact66) (dec_false fact92) (dec_true Shared01.fact70) (dec_true Shared01.fact56) (dec_true Shared01.fact55) (dec_true Shared01.fact60) (dec_true Shared01.fact76) (dec_false Shared01.fact69) (dec_false Shared01.fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared01.fact78, realises53⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact93, fact96, fact97, fact98, fact99, fact100, fact101, fact104, fact109, fact111, fact112, fact113, fact114, fact115, fact117, fact119, fact103, fact118, fact120, fact106, fact121, fact110, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact93) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_true fact99) (dec_true fact100) (dec_false fact101) (dec_false fact104) (dec_false fact109) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact103) (dec_false fact118) (dec_true fact120) (dec_false fact106) (dec_false fact121) (dec_false fact110) (dec_true fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact102, realises66⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
