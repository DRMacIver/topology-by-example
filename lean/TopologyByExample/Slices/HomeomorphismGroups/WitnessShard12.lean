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
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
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
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp1 := (ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)
private noncomputable abbrev sp2 := (Bool) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp3 := (Unit) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp4 := (Bool) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp5 := (Unit) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp6 := (Unit) ⊕ (Topology.WithUpper ℝ)
private noncomputable abbrev sp7 := (ℕ) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev sp8 := (ℕ) ⊕ (Topology.WithUpper ℝ)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
private theorem fact4 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
private theorem fact5 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic14 _ _ fact4 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact6 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
private theorem fact7 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact8 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic14 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact9 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic19 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact10 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
private theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic34 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact12 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
private theorem fact13 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic22 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic134 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic14 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact22 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact23 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact24 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic14 _ _ fact23 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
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
  propLogic12 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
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
  propLogic60 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
private theorem fact30 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact31 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact29 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact32 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact33 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic14 _ _ Shared03.fact224 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact34 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic45 _ _ _ Shared03.fact224 Shared03.fact241 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact35 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic13 _ _ fact34 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact36 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic149 _ _ _ _ fact33 Shared03.fact234 Shared03.fact233 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact37 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact38 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ Shared03.fact247 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
private theorem fact39 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic45 _ _ _ Shared03.fact242 Shared03.fact241 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact40 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ Shared03.fact240 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic14 _ _ fact40 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact42 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic14 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact43 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact48 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic92 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact49 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
private theorem fact50 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact51 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic14 _ _ fact50 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h90 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty (Topology.WithUpper ℝ) := by
  have h93 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h93
  have h94 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h93
    exact (inferInstance))
  let : Nonempty ℝ := h94
  have h92 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h93
    let h_nonempty := h94
    exact (inferInstance))
  exact h92
private theorem fact54 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h91 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition52
  have _h95 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic93 _ _ _ Shared00.fact38 fact51 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact55 : T0Space (sp1) :=
  propLogic95 _ _ _ Shared00.fact44 fact12 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact56 : ¬(T1Space (sp1)) :=
  propLogic105 _ _ _ fact26 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact57 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ _ fact55 fact56 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact58 : ¬(PreconnectedSpace (sp1)) :=
  have _h105 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition52
  have _h106 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact59 : ¬(TotallySeparatedSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact29 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact60 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic105 _ _ _ fact59 («conditional_rule.sum-totally-separated» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact61 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact58 fact60 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact62 : ¬(DiscreteTopology (sp1)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact63 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact58 fact62 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact64 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact34 fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact65 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic95 _ _ _ Shared00.fact40 fact5 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact66 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic106 _ _ _ Shared00.fact36 fact19 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact67 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic38 _ _ _ Shared00.fact42 fact4 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact25 («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact69 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact68 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact70 : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h135 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h135
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
private theorem fact71 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
private theorem fact72 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h139 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h139
  have h140 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h139
    exact (inferInstance))
  let : Nonempty ℝ := h140
  have h141 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h141
  have h142 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h143 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h139
    let h_nonempty := h140
    let h_no_bot := h141
    let h_embeds_in_reals := h142
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h139
    let h_nonempty := h140
    let h_no_bot := h141
    let h_embeds_in_reals := h142
    let h_countable_coinitial := h143
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
private theorem fact73 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
private theorem fact74 : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
private theorem fact75 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact74 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
private theorem fact76 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic105 _ _ _ fact75 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact76 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact78 : ¬(T2Space (sp1)) :=
  propLogic105 _ _ _ fact29 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact79 : ¬(CompactSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic105 _ _ _ fact31 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact81 : ¬(Finite (sp1)) :=
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact82 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic92 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact83 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic92 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact84 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic92 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact85 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic92 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact86 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic92 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty ℕ := by
  have h169 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h169
  have h168 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h169
    exact (inferInstance))
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nonempty (Topology.WithUpper ℕ) := by
  have h172 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h173 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h172
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h173
  have h171 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h172
    let h_nonempty := h173
    exact (inferInstance))
  exact h171
private theorem fact89 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h170 : Nonempty ℕ := condition87
  have _h174 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic126 _ _ _ _ _ Shared03.fact203 Shared01.fact131 Shared03.fact225 Shared03.fact239 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h177 : Nonempty ℕ := condition87
  have _h178 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic208 _ _ _ _ _ Shared01.fact156 Shared03.fact252 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact91 : T0Space (sp7) :=
  propLogic95 _ _ _ Shared03.fact212 Shared03.fact234 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact92 : ¬(T1Space (sp7)) :=
  propLogic105 _ _ _ Shared03.fact250 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact94 : ¬(PreconnectedSpace (sp7)) :=
  have _h188 : Nonempty ℕ := condition87
  have _h189 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact95 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic105 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact96 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic85 _ _ _ fact94 fact95 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact97 : ¬(DiscreteTopology (sp7)) :=
  propLogic105 _ _ _ Shared03.fact233 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact98 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact94 fact97 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact99 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  have _h199 : Nonempty ℕ := condition87
  have _h200 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic168 _ _ _ _ Shared03.fact203 Shared03.fact239 Shared03.fact237 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact100 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic105 _ _ _ Shared03.fact247 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact101 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h205 : Nonempty ℕ := condition87
  have _h206 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic97 _ _ _ _ Shared03.fact203 Shared03.fact242 Shared03.fact239 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact102 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact100 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact103 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic118 _ _ _ _ _ _ _ Shared01.fact148 Shared03.fact248 Shared03.fact229 Shared03.fact233 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact104 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic105 _ _ _ Shared03.fact228 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact104 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact106 : ¬(T2Space (sp7)) :=
  propLogic105 _ _ _ Shared03.fact245 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact107 : ¬(CompactSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact108 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic105 _ _ _ Shared03.fact246 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact109 : ¬(Finite (sp7)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact110 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic92 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact111 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact112 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact113 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact114 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact115 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic102 _ _ _ fact0 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact116 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic12 _ _ _ fact50 fact13 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact117 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Topology.WithUpper ℝ)))
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h241 : Nonempty ℕ := condition87
  have _h242 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic208 _ _ _ _ _ Shared01.fact156 fact117 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact119 : T0Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact212 fact12 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact120 : ¬(T1Space (sp8)) :=
  propLogic105 _ _ _ fact26 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact122 : ¬(PreconnectedSpace (sp8)) :=
  have _h252 : Nonempty ℕ := condition87
  have _h253 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact123 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic105 _ _ _ fact59 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact124 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic85 _ _ _ fact122 fact123 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact125 : ¬(DiscreteTopology (sp8)) :=
  propLogic105 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact126 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic79 _ _ _ fact122 fact125 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact127 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic38 _ _ _ Shared01.fact140 fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact128 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic95 _ _ _ Shared01.fact145 fact5 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact129 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  propLogic106 _ _ _ Shared01.fact141 fact19 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact130 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic38 _ _ _ Shared01.fact144 fact4 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact131 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpper ℝ)))
private theorem fact132 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℝ))) :=
  have h275 : NoMaxOrder ℝ := inferInstance
  let : NoMaxOrder ℝ := h275
  have h276 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h277 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℝ
    let h_no_top := h275
    let h_embeds_in_reals := h276
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_no_top := h275
    let h_embeds_in_reals := h276
    let h_countable_cofinal := h277
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
private theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℝ)) :=
  propLogic13 _ _ fact132 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℝ)))
private theorem fact134 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact149 fact131 Shared03.fact203 fact133 fact20 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact135 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic105 _ _ _ fact75 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact136 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic13 _ _ fact135 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact137 : ¬(T2Space (sp8)) :=
  propLogic105 _ _ _ fact29 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact138 : ¬(CompactSpace (sp8)) :=
  propLogic94 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact139 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic105 _ _ _ fact31 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact140 : ¬(Finite (sp8)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact141 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic92 _ _ _ Shared01.fact179 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact142 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact170 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact143 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact169 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact161 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact145 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact185 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition146 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h304 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h304
  have h305 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h304
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h305
  have h303 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h304
    let h_infinite := h305
    exact (inferInstance))
  exact h303
private theorem fact147 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h306 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition146
  have _h307 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic126 _ _ _ _ _ Shared01.fact159 Shared01.fact166 Shared03.fact225 Shared03.fact239 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact148 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h310 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition146
  have _h311 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic208 _ _ _ _ _ Shared01.fact188 Shared03.fact252 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact149 : T0Space (sp0) :=
  propLogic95 _ _ _ Shared01.fact182 Shared03.fact234 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact150 : ¬(T1Space (sp0)) :=
  propLogic105 _ _ _ Shared03.fact250 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact151 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact149 fact150 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact152 : ¬(PreconnectedSpace (sp0)) :=
  have _h321 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition146
  have _h322 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact153 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic105 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact154 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact152 fact153 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact155 : ¬(DiscreteTopology (sp0)) :=
  propLogic105 _ _ _ Shared03.fact233 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact156 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact152 fact155 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact157 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h332 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition146
  have _h333 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic168 _ _ _ _ Shared01.fact159 Shared03.fact239 Shared03.fact237 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact158 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic105 _ _ _ Shared03.fact247 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact159 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h338 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition146
  have _h339 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic97 _ _ _ _ Shared01.fact159 Shared03.fact242 Shared03.fact239 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact161 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic94 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact162 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact161 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact163 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic105 _ _ _ Shared03.fact228 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact164 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact163 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact165 : ¬(T2Space (sp0)) :=
  propLogic105 _ _ _ Shared03.fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact166 : ¬(CompactSpace (sp0)) :=
  propLogic94 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact167 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic105 _ _ _ Shared03.fact246 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact168 : ¬(Finite (sp0)) :=
  propLogic94 _ _ _ Shared01.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact169 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic80 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact170 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ Shared02.fact191 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact171 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RightOrderIntegers) :=
  propLogic34 _ _ _ Shared02.fact193 Shared02.fact188 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition172 : Nonempty Bool := by
  have h367 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h367
  have h366 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h367
    exact (inferInstance))
  exact h366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h369 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h369
private theorem fact174 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h368 : Nonempty Bool := condition172
  have _h370 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact62 Shared02.fact187 fact171 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact175 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h373 : Nonempty Bool := condition172
  have _h374 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact49 Shared02.fact177 fact171 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact176 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ Shared02.fact190 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact177 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic81 _ _ _ Shared02.fact179 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h382 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h382
private theorem fact179 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h381 : Nonempty Bool := condition172
  have _h383 : Nontrivial TopologyByExample.RightOrderIntegers := condition178
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared02.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact180 : T0Space (sp2) :=
  propLogic89 _ _ _ Shared03.fact37 Shared02.fact180 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact181 : ¬(T1Space (sp2)) :=
  propLogic84 _ _ _ Shared02.fact181 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact182 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact183 : ¬(PreconnectedSpace (sp2)) :=
  have _h393 : Nonempty Bool := condition172
  have _h394 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact184 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic84 _ _ _ Shared02.fact202 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact185 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact183 fact184 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact186 : ¬(DiscreteTopology (sp2)) :=
  propLogic84 _ _ _ Shared02.fact188 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact187 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact183 fact186 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact188 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic29 _ _ _ Shared02.fact64 Shared02.fact194 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact189 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic89 _ _ _ Shared02.fact70 Shared02.fact199 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact190 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic88 _ _ _ Shared03.fact57 Shared02.fact196 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact191 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic149 _ _ _ _ fact175 fact180 fact186 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact192 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h412 : Nonempty Bool := condition172
  have _h413 : Nontrivial TopologyByExample.RightOrderIntegers := condition178
  propLogic195 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact74 Shared02.fact201 Shared03.fact76 Shared02.fact185 Shared02.fact186 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact193 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic84 _ _ _ Shared02.fact184 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact194 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact193 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact195 : ¬(T2Space (sp2)) :=
  propLogic84 _ _ _ Shared02.fact197 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact196 : ¬(CompactSpace (sp2)) :=
  propLogic84 _ _ _ Shared02.fact178 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact197 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic84 _ _ _ Shared02.fact198 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact198 : ¬(Finite (sp2)) :=
  propLogic84 _ _ _ Shared02.fact189 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact199 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact200 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h430 : Nonempty Bool := condition172
  have _h431 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic193 _ _ _ _ _ Shared03.fact35 Shared02.fact61 Shared03.fact231 Shared03.fact239 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact201 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h434 : Nonempty Bool := condition172
  have _h435 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact62 Shared03.fact232 Shared03.fact239 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact202 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h438 : Nonempty Bool := condition172
  have _h439 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact49 fact33 Shared03.fact239 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact203 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h442 : Nonempty Bool := condition172
  have _h443 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic194 _ _ _ _ _ Shared03.fact35 Shared02.fact79 Shared03.fact251 Shared03.fact239 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact204 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h446 : Nonempty Bool := condition172
  have _h447 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact56 Shared03.fact225 Shared03.fact239 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact205 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h450 : Nonempty Bool := condition172
  have _h451 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic213 _ _ _ _ _ Shared03.fact76 Shared03.fact252 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact206 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact37 Shared03.fact234 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact207 : ¬(T1Space (sp4)) :=
  propLogic84 _ _ _ Shared03.fact250 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ _ fact206 fact207 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact209 : ¬(PreconnectedSpace (sp4)) :=
  have _h461 : Nonempty Bool := condition172
  have _h462 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact210 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact211 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact209 fact210 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact212 : ¬(DiscreteTopology (sp4)) :=
  propLogic84 _ _ _ Shared03.fact233 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact213 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact209 fact212 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact214 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h472 : Nonempty Bool := condition172
  have _h473 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic168 _ _ _ _ Shared03.fact35 Shared03.fact239 Shared03.fact237 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact215 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact247 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact216 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h478 : Nonempty Bool := condition172
  have _h479 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic97 _ _ _ _ Shared03.fact35 Shared03.fact242 Shared03.fact239 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact217 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact215 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact218 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic157 _ _ _ _ _ _ _ Shared03.fact68 Shared03.fact248 Shared03.fact229 Shared03.fact233 («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact219 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact228 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact220 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact219 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact221 : ¬(T2Space (sp4)) :=
  propLogic84 _ _ _ Shared03.fact245 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact222 : CompactSpace (sp4) :=
  propLogic89 _ _ _ Shared03.fact43 Shared03.fact223 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic84 _ _ _ Shared03.fact246 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact224 : ¬(Finite (sp4)) :=
  propLogic84 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact225 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic102 _ _ _ Shared02.fact200 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact226 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact191 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition227 : Nonempty Unit := by
  have h502 : Nonempty Unit := inferInstance
  exact h502
private theorem fact228 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h503 : Nonempty Unit := condition227
  have _h504 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact166 Shared02.fact187 fact171 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact229 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  have _h507 : Nonempty Unit := condition227
  have _h508 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact158 Shared02.fact177 fact171 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact230 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact190 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact231 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact179 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact232 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h515 : Nonempty Unit := condition227
  have _h516 : Nontrivial TopologyByExample.RightOrderIntegers := condition178
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared02.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact233 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared00.fact179 Shared02.fact180 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact234 : ¬(T1Space (sp3)) :=
  propLogic105 _ _ _ Shared02.fact181 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact235 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact236 : ¬(PreconnectedSpace (sp3)) :=
  have _h526 : Nonempty Unit := condition227
  have _h527 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact237 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact202 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact238 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact236 fact237 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact239 : ¬(DiscreteTopology (sp3)) :=
  propLogic105 _ _ _ Shared02.fact188 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact240 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact236 fact239 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact241 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic38 _ _ _ Shared00.fact170 Shared02.fact194 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact242 : TopologyByExample.OpenOrbitsSpace (sp3) :=
  propLogic95 _ _ _ Shared00.fact174 Shared02.fact199 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact243 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h541 : Nonempty Unit := condition227
  have _h542 : Nonempty TopologyByExample.RightOrderIntegers := condition173
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 fact171 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact244 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic149 _ _ _ _ fact229 fact233 fact239 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact245 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h547 : Nonempty Unit := condition227
  have _h548 : Nontrivial TopologyByExample.RightOrderIntegers := condition178
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact177 Shared02.fact201 Shared00.fact183 Shared02.fact185 Shared02.fact186 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact246 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact184 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact246 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact248 : ¬(T2Space (sp3)) :=
  propLogic105 _ _ _ Shared02.fact197 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact249 : ¬(CompactSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact178 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact250 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact198 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact251 : ¬(Finite (sp3)) :=
  propLogic105 _ _ _ Shared02.fact189 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact252 : TopologyByExample.RigidSpace (sp5) :=
  propLogic216 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact164 Shared03.fact239 Shared00.fact157 Shared03.fact224 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact253 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h565 : Nonempty Unit := condition227
  have _h566 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic189 _ _ _ _ _ Shared00.fact164 Shared00.fact169 Shared03.fact231 Shared03.fact239 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact254 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h569 : Nonempty Unit := condition227
  have _h570 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact166 Shared03.fact232 Shared03.fact239 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact255 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have _h573 : Nonempty Unit := condition227
  have _h574 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact158 fact33 Shared03.fact239 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact256 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h577 : Nonempty Unit := condition227
  have _h578 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic190 _ _ _ _ _ Shared00.fact164 Shared00.fact182 Shared03.fact251 Shared03.fact239 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact257 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h581 : Nonempty Unit := condition227
  have _h582 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact162 Shared03.fact225 Shared03.fact239 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact258 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h585 : Nonempty Unit := condition227
  have _h586 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic208 _ _ _ _ _ Shared00.fact183 Shared03.fact252 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact259 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact179 Shared03.fact234 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact260 : ¬(T1Space (sp5)) :=
  propLogic105 _ _ _ Shared03.fact250 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact261 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ _ fact259 fact260 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact262 : ¬(PreconnectedSpace (sp5)) :=
  have _h596 : Nonempty Unit := condition227
  have _h597 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact263 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact264 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact262 fact263 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact265 : ¬(DiscreteTopology (sp5)) :=
  propLogic105 _ _ _ Shared03.fact233 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact266 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact262 fact265 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact267 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h607 : Nonempty Unit := condition227
  have _h608 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic168 _ _ _ _ Shared00.fact164 Shared03.fact239 Shared03.fact237 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact268 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact247 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact269 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h613 : Nonempty Unit := condition227
  have _h614 : Nonempty (Topology.WithUpper ℕ) := condition88
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 Shared03.fact239 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact270 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact268 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact271 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic118 _ _ _ _ _ _ _ Shared00.fact176 Shared03.fact248 Shared03.fact229 Shared03.fact233 («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact272 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact228 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact273 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact272 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact274 : ¬(T2Space (sp5)) :=
  propLogic105 _ _ _ Shared03.fact245 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact275 : CompactSpace (sp5) :=
  propLogic95 _ _ _ Shared00.fact161 Shared03.fact223 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact276 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact246 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact277 : ¬(Finite (sp5)) :=
  propLogic105 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact278 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic102 _ _ _ fact1 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact279 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact3 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact280 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact281 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact14 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact282 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact283 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic102 _ _ _ fact0 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact284 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h645 : Nonempty Unit := condition227
  have _h646 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic208 _ _ _ _ _ Shared00.fact183 fact117 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact285 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared00.fact179 fact12 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact286 : ¬(T1Space (sp6)) :=
  propLogic105 _ _ _ fact26 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact287 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact288 : ¬(PreconnectedSpace (sp6)) :=
  have _h656 : Nonempty Unit := condition227
  have _h657 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact289 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic105 _ _ _ fact59 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact290 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact288 fact289 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact291 : ¬(DiscreteTopology (sp6)) :=
  propLogic105 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact292 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact288 fact291 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact293 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact170 fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact294 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic95 _ _ _ Shared00.fact174 fact5 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact295 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h671 : Nonempty Unit := condition227
  have _h672 : Nonempty (Topology.WithUpper ℝ) := condition53
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 fact133 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact296 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic38 _ _ _ Shared00.fact178 fact4 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact297 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic215 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact177 fact131 Shared00.fact164 fact133 fact20 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact298 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic105 _ _ _ fact75 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact299 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact298 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact300 : ¬(T2Space (sp6)) :=
  propLogic105 _ _ _ fact29 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact301 : ¬(CompactSpace (sp6)) :=
  propLogic105 _ _ _ fact30 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact302 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic105 _ _ _ fact31 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact303 : ¬(Finite (sp6)) :=
  propLogic105 _ _ _ fact32 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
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
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨Shared03.fact224, Shared03.fact231, Shared03.fact232, fact33, Shared03.fact251, Shared03.fact225, fact34, fact35, fact36, fact37, Shared03.fact237, Shared03.fact247, Shared03.fact242, fact38, Shared03.fact230, fact39, Shared03.fact250, Shared03.fact245, Shared03.fact223, fact42, Shared03.fact246, Shared03.fact233, Shared03.fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true Shared03.fact224) (dec_true Shared03.fact231) (dec_true Shared03.fact232) (dec_true fact33) (dec_true Shared03.fact251) (dec_true Shared03.fact225) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false Shared03.fact237) (dec_false Shared03.fact247) (dec_true Shared03.fact242) (dec_false fact38) (dec_false Shared03.fact230) (dec_false fact39) (dec_false Shared03.fact250) (dec_false Shared03.fact245) (dec_true Shared03.fact223) (dec_true fact42) (dec_false Shared03.fact246) (dec_false Shared03.fact233) (dec_false Shared03.fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, Shared03.fact234, realises49⟩
-- 00000000001101100000000: sum(baire-metric-c, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact43, fact44, fact45, fact46, fact47, fact48, fact54, fact57, fact61, fact63, fact64, fact65, fact66, fact67, fact69, fact77, fact56, fact78, fact79, fact58, fact80, fact62, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (27648 : Nat).testBit i.val) :=
  Core.mk_realises 27648 (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact54) (dec_false fact57) (dec_false fact61) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_false fact66) (dec_true fact67) (dec_true fact69) (dec_false fact77) (dec_false fact56) (dec_false fact78) (dec_false fact79) (dec_false fact58) (dec_false fact80) (dec_false fact62) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (27648 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact55, realises119⟩
-- 00000100000010000000000: sum(discrete-naturals, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact82, fact83, fact84, fact85, fact86, fact89, fact90, fact93, fact96, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact92, fact106, fact107, fact94, fact108, fact97, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (4128 : Nat).testBit i.val) :=
  Core.mk_realises 4128 (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact89) (dec_false fact90) (dec_false fact93) (dec_false fact96) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact92) (dec_false fact106) (dec_false fact107) (dec_false fact94) (dec_false fact108) (dec_false fact97) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4128 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact91, realises148⟩
-- 00000000001101000000000: sum(discrete-naturals, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact118, fact121, fact124, fact126, fact127, fact128, fact129, fact130, fact134, fact136, fact120, fact137, fact138, fact122, fact139, fact125, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact118) (dec_false fact121) (dec_false fact124) (dec_false fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_true fact130) (dec_false fact134) (dec_false fact136) (dec_false fact120) (dec_false fact137) (dec_false fact138) (dec_false fact122) (dec_false fact139) (dec_false fact125) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact119, realises149⟩
-- 00000100000010100000000: sum(discrete-ordinal-limit-successors, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact141, fact142, fact143, fact144, fact145, fact147, fact148, fact151, fact154, fact156, fact157, fact158, fact159, fact160, fact162, fact164, fact150, fact165, fact166, fact152, fact167, fact155, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (20512 : Nat).testBit i.val) :=
  Core.mk_realises 20512 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact147) (dec_false fact148) (dec_false fact151) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_true fact162) (dec_false fact164) (dec_false fact150) (dec_false fact165) (dec_false fact166) (dec_false fact152) (dec_false fact167) (dec_false fact155) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact149, realises152⟩
-- 00110000001100000000000: sum(finite-discrete, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact169, fact170, fact174, fact175, fact176, fact177, fact179, fact182, fact185, fact187, fact188, fact189, fact190, fact191, fact192, fact194, fact181, fact195, fact196, fact183, fact197, fact186, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (3084 : Nat).testBit i.val) :=
  Core.mk_realises 3084 (dec_false fact169) (dec_false fact170) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact179) (dec_false fact182) (dec_false fact185) (dec_false fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact194) (dec_false fact181) (dec_false fact195) (dec_false fact196) (dec_false fact183) (dec_false fact197) (dec_false fact186) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3084 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact180, realises158⟩
-- 01111100000010000010000: sum(finite-discrete, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Bool) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact208, fact211, fact213, fact214, fact215, fact216, fact217, fact218, fact220, fact207, fact221, fact222, fact209, fact223, fact212, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((Bool) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266302 : Nat).testBit i.val) :=
  Core.mk_realises 266302 (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_true fact202) (dec_true fact203) (dec_true fact204) (dec_false fact205) (dec_false fact208) (dec_false fact211) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact220) (dec_false fact207) (dec_false fact221) (dec_true fact222) (dec_false fact209) (dec_false fact223) (dec_false fact212) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266302 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact206, realises159⟩
-- 00110000001110000000000: sum(one-point-space, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact225, fact226, fact228, fact229, fact230, fact231, fact232, fact235, fact238, fact240, fact241, fact242, fact243, fact244, fact245, fact247, fact234, fact248, fact249, fact236, fact250, fact239, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (7180 : Nat).testBit i.val) :=
  Core.mk_realises 7180 (dec_false fact225) (dec_false fact226) (dec_true fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact235) (dec_false fact238) (dec_false fact240) (dec_true fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact247) (dec_false fact234) (dec_false fact248) (dec_false fact249) (dec_false fact236) (dec_false fact250) (dec_false fact239) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7180 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact233, realises171⟩
-- 11111100000010000010000: sum(one-point-space, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact261, fact264, fact266, fact267, fact268, fact269, fact270, fact271, fact273, fact260, fact274, fact275, fact262, fact276, fact265, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266303 : Nat).testBit i.val) :=
  Core.mk_realises 266303 (dec_true fact252) (dec_true fact253) (dec_true fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_false fact261) (dec_false fact264) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact273) (dec_false fact260) (dec_false fact274) (dec_true fact275) (dec_false fact262) (dec_false fact276) (dec_false fact265) (dec_false fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266303 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact259, realises172⟩
-- 00000000001111000000000: sum(one-point-space, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact287, fact290, fact292, fact293, fact294, fact295, fact296, fact297, fact299, fact286, fact300, fact301, fact288, fact302, fact291, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact287) (dec_false fact290) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact299) (dec_false fact286) (dec_false fact300) (dec_false fact301) (dec_false fact288) (dec_false fact302) (dec_false fact291) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact285, realises173⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
