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
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
private theorem fact4 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
private theorem fact5 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact6 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
private theorem fact7 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact8 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact9 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic7 _ _ _ fact5 fact8 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact10 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
private theorem fact11 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic12 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact12 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
private theorem fact13 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
private theorem fact14 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic43 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_bihomogeneous
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ)) :=
  propLogic132 _ _ _ _ fact4 fact12 fact13 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Topology.WithUpper ℝ)))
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
  propLogic25 _ _ _ fact24 fact25 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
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
  propLogic51 _ _ _ fact27 fact28 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
private theorem fact30 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
private theorem fact31 : WeaklyLocallyCompactSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
private theorem fact32 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic3 _ _ _ fact4 fact20 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (Topology.WithUpper ℝ)))
private theorem fact33 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic21 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Topology.WithUpper ℝ)))
private theorem fact34 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
private theorem fact35 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ) :=
  propLogic1 _ _ Shared01.fact233 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕ)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic41 _ _ _ Shared01.fact233 Shared01.fact250 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact38 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic146 _ _ _ _ fact35 Shared01.fact243 Shared01.fact242 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℕ)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕ)))
private theorem fact40 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ)) :=
  propLogic4 _ _ Shared01.fact256 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕ)))
private theorem fact41 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ)) :=
  propLogic41 _ _ _ Shared01.fact251 Shared01.fact250 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
private theorem fact42 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ Shared01.fact249 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
private theorem fact43 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact44 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
private theorem fact45 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic94 _ _ _ Shared03.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact46 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared03.fact147 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact47 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared03.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact48 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared03.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact49 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared03.fact162 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact50 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic100 _ _ _ fact0 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact51 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
private theorem fact52 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
private theorem fact53 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic25 _ _ _ fact52 fact13 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact54 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty ℕ := by
  have h96 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h96
  have h95 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h96
    exact (inferInstance))
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty (Topology.WithUpper ℝ) := by
  have h99 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h99
  have h100 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h99
    exact (inferInstance))
  let : Nonempty ℝ := h100
  have h98 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h99
    let h_nonempty := h100
    exact (inferInstance))
  exact h98
private theorem fact57 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h97 : Nonempty ℕ := condition55
  have _h101 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic204 _ _ _ _ _ Shared03.fact165 fact54 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact58 : T0Space (sp8) :=
  propLogic97 _ _ _ Shared03.fact159 fact12 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact59 : ¬(T1Space (sp8)) :=
  propLogic103 _ _ _ fact26 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic16 _ _ _ fact58 fact59 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact61 : ¬(PreconnectedSpace (sp8)) :=
  have _h111 : Nonempty ℕ := condition55
  have _h112 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact62 : ¬(TotallySeparatedSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℝ)))
private theorem fact63 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic103 _ _ _ fact62 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact64 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic82 _ _ _ fact61 fact63 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact65 : ¬(DiscreteTopology (sp8)) :=
  propLogic103 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact66 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic84 _ _ _ fact61 fact65 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact67 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact149 fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact68 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic97 _ _ _ Shared03.fact154 fact5 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact69 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  propLogic105 _ _ _ Shared03.fact150 fact19 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact70 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic39 _ _ _ Shared03.fact153 fact4 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact71 : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h134 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h134
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
private theorem fact72 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpper ℝ)))
private theorem fact73 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℝ))) :=
  have h138 : NoMaxOrder ℝ := inferInstance
  let : NoMaxOrder ℝ := h138
  have h139 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h140 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℝ
    let h_no_top := h138
    let h_embeds_in_reals := h139
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_no_top := h138
    let h_embeds_in_reals := h139
    let h_countable_cofinal := h140
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
private theorem fact74 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℝ)))
private theorem fact75 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact158 fact72 Shared03.fact133 fact74 fact20 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact76 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
private theorem fact77 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h151 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h151
  have h152 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h151
    exact (inferInstance))
  let : Nonempty ℝ := h152
  have h153 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h153
  have h154 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h155 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h151
    let h_nonempty := h152
    let h_no_bot := h153
    let h_embeds_in_reals := h154
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h151
    let h_nonempty := h152
    let h_no_bot := h153
    let h_embeds_in_reals := h154
    let h_countable_coinitial := h155
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
private theorem fact78 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
private theorem fact79 : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic21 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
private theorem fact80 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
private theorem fact81 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic103 _ _ _ fact80 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact83 : ¬(T2Space (sp8)) :=
  propLogic103 _ _ _ fact29 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact84 : ¬(CompactSpace (sp8)) :=
  propLogic96 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic103 _ _ _ fact33 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact86 : ¬(Finite (sp8)) :=
  propLogic96 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact87 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic94 _ _ _ Shared00.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact88 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic94 _ _ _ Shared00.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact89 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic94 _ _ _ Shared00.fact61 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact90 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic94 _ _ _ Shared00.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact91 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic94 _ _ _ Shared00.fact81 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact92 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic94 _ _ _ Shared00.fact52 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact93 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h184 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h184
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h185 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition94
  have _h186 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic95 _ _ _ Shared00.fact72 fact93 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact96 : T0Space (sp1) :=
  propLogic97 _ _ _ Shared00.fact78 fact12 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact97 : ¬(T1Space (sp1)) :=
  propLogic103 _ _ _ fact26 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact98 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact99 : ¬(PreconnectedSpace (sp1)) :=
  have _h196 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition94
  have _h197 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact100 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic103 _ _ _ fact62 («conditional_rule.sum-totally-separated» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact101 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact99 fact100 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact102 : ¬(DiscreteTopology (sp1)) :=
  propLogic96 _ _ _ Shared00.fact62 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact103 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact99 fact102 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact104 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic39 _ _ _ Shared00.fact68 fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact105 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic97 _ _ _ Shared00.fact74 fact5 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact106 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic105 _ _ _ Shared00.fact70 fact19 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact107 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic39 _ _ _ Shared00.fact76 fact4 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact108 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact59 («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact109 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact108 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact110 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic103 _ _ _ fact80 («conditional_rule.sum-completely-regular» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact111 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact112 : ¬(T2Space (sp1)) :=
  propLogic103 _ _ _ fact29 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact113 : ¬(CompactSpace (sp1)) :=
  propLogic96 _ _ _ Shared00.fact42 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact114 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic103 _ _ _ fact33 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact115 : ¬(Finite (sp1)) :=
  propLogic96 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact116 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic100 _ _ _ fact1 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact117 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact3 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact118 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact119 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact14 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact120 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact121 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic100 _ _ _ fact0 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty Unit := by
  have h243 : Nonempty Unit := inferInstance
  exact h243
private theorem fact123 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h244 : Nonempty Unit := condition122
  have _h245 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic204 _ _ _ _ _ Shared00.fact217 fact54 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact124 : T0Space (sp6) :=
  propLogic97 _ _ _ Shared00.fact213 fact12 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact125 : ¬(T1Space (sp6)) :=
  propLogic103 _ _ _ fact26 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic16 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact127 : ¬(PreconnectedSpace (sp6)) :=
  have _h255 : Nonempty Unit := condition122
  have _h256 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic103 _ _ _ fact62 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact127 fact128 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact130 : ¬(DiscreteTopology (sp6)) :=
  propLogic103 _ _ _ fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact131 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact127 fact130 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact132 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic39 _ _ _ Shared00.fact204 fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact133 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic97 _ _ _ Shared00.fact208 fact5 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact134 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h270 : Nonempty Unit := condition122
  have _h271 : Nonempty (Topology.WithUpper ℝ) := condition56
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 fact74 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact135 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic39 _ _ _ Shared00.fact212 fact4 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact136 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic211 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact211 fact72 Shared00.fact198 fact74 fact20 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact137 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic103 _ _ _ fact80 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact138 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact139 : ¬(T2Space (sp6)) :=
  propLogic103 _ _ _ fact29 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact140 : ¬(CompactSpace (sp6)) :=
  propLogic103 _ _ _ fact30 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact141 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic103 _ _ _ fact33 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact142 : ¬(Finite (sp6)) :=
  propLogic103 _ _ _ fact34 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact143 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic94 _ _ _ Shared03.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact144 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic94 _ _ _ Shared03.fact147 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact145 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic94 _ _ _ Shared03.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact146 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic94 _ _ _ Shared03.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact147 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic94 _ _ _ Shared03.fact162 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty (Topology.WithUpper ℕ) := by
  have h302 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h303 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h302
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h303
  have h301 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h302
    let h_nonempty := h303
    exact (inferInstance))
  exact h301
private theorem fact149 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h300 : Nonempty ℕ := condition55
  have _h304 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic126 _ _ _ _ _ Shared03.fact133 Shared03.fact139 Shared01.fact234 Shared01.fact248 («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h307 : Nonempty ℕ := condition55
  have _h308 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic204 _ _ _ _ _ Shared03.fact165 Shared01.fact261 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact151 : T0Space (sp7) :=
  propLogic97 _ _ _ Shared03.fact159 Shared01.fact243 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact152 : ¬(T1Space (sp7)) :=
  propLogic103 _ _ _ Shared01.fact259 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic16 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact154 : ¬(PreconnectedSpace (sp7)) :=
  have _h318 : Nonempty ℕ := condition55
  have _h319 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact155 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic103 _ _ _ Shared01.fact262 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact156 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic82 _ _ _ fact154 fact155 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact157 : ¬(DiscreteTopology (sp7)) :=
  propLogic103 _ _ _ Shared01.fact242 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact158 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact154 fact157 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact159 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  have _h329 : Nonempty ℕ := condition55
  have _h330 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic166 _ _ _ _ Shared03.fact133 Shared01.fact248 Shared01.fact246 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact160 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic103 _ _ _ Shared01.fact256 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact161 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h335 : Nonempty ℕ := condition55
  have _h336 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic99 _ _ _ _ Shared03.fact133 Shared01.fact251 Shared01.fact248 («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact162 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact163 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic118 _ _ _ _ _ _ _ Shared03.fact157 Shared01.fact257 Shared01.fact238 Shared01.fact242 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact164 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic103 _ _ _ Shared01.fact237 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact165 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact166 : ¬(T2Space (sp7)) :=
  propLogic103 _ _ _ Shared01.fact254 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact167 : ¬(CompactSpace (sp7)) :=
  propLogic96 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact168 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic103 _ _ _ Shared01.fact255 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact169 : ¬(Finite (sp7)) :=
  propLogic96 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact170 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic94 _ _ _ Shared02.fact83 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact171 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic94 _ _ _ Shared02.fact74 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact172 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic94 _ _ _ Shared02.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact173 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic94 _ _ _ Shared02.fact65 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact174 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic94 _ _ _ Shared02.fact89 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition175 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h366 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h366
  have h367 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h366
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h367
  have h365 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h366
    let h_infinite := h367
    exact (inferInstance))
  exact h365
private theorem fact176 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h368 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition175
  have _h369 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic126 _ _ _ _ _ Shared02.fact63 Shared02.fact70 Shared01.fact234 Shared01.fact248 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h372 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition175
  have _h373 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic204 _ _ _ _ _ Shared02.fact92 Shared01.fact261 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact178 : T0Space (sp0) :=
  propLogic97 _ _ _ Shared02.fact86 Shared01.fact243 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact179 : ¬(T1Space (sp0)) :=
  propLogic103 _ _ _ Shared01.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact180 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact181 : ¬(PreconnectedSpace (sp0)) :=
  have _h383 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition175
  have _h384 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact182 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic103 _ _ _ Shared01.fact262 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact183 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact181 fact182 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact184 : ¬(DiscreteTopology (sp0)) :=
  propLogic103 _ _ _ Shared01.fact242 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact185 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact181 fact184 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact186 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h394 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition175
  have _h395 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic166 _ _ _ _ Shared02.fact63 Shared01.fact248 Shared01.fact246 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact187 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic103 _ _ _ Shared01.fact256 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact188 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h400 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition175
  have _h401 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic99 _ _ _ _ Shared02.fact63 Shared01.fact251 Shared01.fact248 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact189 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact190 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic96 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact191 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic22 _ _ fact190 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact192 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic103 _ _ _ Shared01.fact237 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact193 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact194 : ¬(T2Space (sp0)) :=
  propLogic103 _ _ _ Shared01.fact254 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact195 : ¬(CompactSpace (sp0)) :=
  propLogic96 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact196 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic103 _ _ _ Shared01.fact255 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact197 : ¬(Finite (sp0)) :=
  propLogic96 _ _ _ Shared02.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (Topology.WithUpper ℕ)))
private theorem fact198 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic88 _ _ _ Shared01.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact199 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic78 _ _ _ Shared03.fact242 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact200 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RightOrderIntegers) :=
  propLogic12 _ _ _ Shared03.fact244 Shared03.fact239 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty Bool := by
  have h429 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h429
  have h428 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h429
    exact (inferInstance))
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h431 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h431
private theorem fact203 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h430 : Nonempty Bool := condition201
  have _h432 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact125 Shared03.fact238 fact200 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact204 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h435 : Nonempty Bool := condition201
  have _h436 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact121 Shared03.fact228 fact200 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact205 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic78 _ _ _ Shared03.fact241 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact206 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic78 _ _ _ Shared03.fact230 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h444 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h444
private theorem fact208 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h443 : Nonempty Bool := condition201
  have _h445 : Nontrivial TopologyByExample.RightOrderIntegers := condition207
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact80 Shared03.fact236 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact209 : T0Space (sp2) :=
  propLogic87 _ _ _ Shared01.fact41 Shared03.fact231 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact210 : ¬(T1Space (sp2)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact211 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact212 : ¬(PreconnectedSpace (sp2)) :=
  have _h455 : Nonempty Bool := condition201
  have _h456 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact213 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact214 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic82 _ _ _ fact212 fact213 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact215 : ¬(DiscreteTopology (sp2)) :=
  propLogic83 _ _ _ Shared03.fact239 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact216 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ fact212 fact215 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact217 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact126 Shared03.fact245 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact218 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic87 _ _ _ Shared01.fact128 Shared03.fact250 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact219 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic92 _ _ _ Shared01.fact61 Shared03.fact247 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact220 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic146 _ _ _ _ fact204 fact209 fact215 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp2)))
private theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h474 : Nonempty Bool := condition201
  have _h475 : Nontrivial TopologyByExample.RightOrderIntegers := condition207
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact130 Shared03.fact252 Shared01.fact80 Shared03.fact236 Shared03.fact237 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact222 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact235 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact223 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact224 : ¬(T2Space (sp2)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact225 : ¬(CompactSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact229 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact226 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic83 _ _ _ Shared03.fact249 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact227 : ¬(Finite (sp2)) :=
  propLogic83 _ _ _ Shared03.fact240 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact228 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic100 _ _ _ Shared03.fact251 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact229 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact242 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact230 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h494 : Nonempty Unit := condition122
  have _h495 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact200 Shared03.fact238 fact200 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact231 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  have _h498 : Nonempty Unit := condition122
  have _h499 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact192 Shared03.fact228 fact200 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact232 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact241 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact233 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact230 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact234 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h506 : Nonempty Unit := condition122
  have _h507 : Nontrivial TopologyByExample.RightOrderIntegers := condition207
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact217 Shared03.fact236 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact235 : T0Space (sp3) :=
  propLogic97 _ _ _ Shared00.fact213 Shared03.fact231 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact236 : ¬(T1Space (sp3)) :=
  propLogic103 _ _ _ Shared03.fact232 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact237 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact238 : ¬(PreconnectedSpace (sp3)) :=
  have _h517 : Nonempty Unit := condition122
  have _h518 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact239 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact240 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic82 _ _ _ fact238 fact239 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact241 : ¬(DiscreteTopology (sp3)) :=
  propLogic103 _ _ _ Shared03.fact239 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact242 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact238 fact241 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact243 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic39 _ _ _ Shared00.fact204 Shared03.fact245 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact244 : TopologyByExample.OpenOrbitsSpace (sp3) :=
  propLogic97 _ _ _ Shared00.fact208 Shared03.fact250 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact245 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h532 : Nonempty Unit := condition122
  have _h533 : Nonempty TopologyByExample.RightOrderIntegers := condition202
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 fact200 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact246 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic146 _ _ _ _ fact231 fact235 fact241 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact247 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h538 : Nonempty Unit := condition122
  have _h539 : Nontrivial TopologyByExample.RightOrderIntegers := condition207
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact211 Shared03.fact252 Shared00.fact217 Shared03.fact236 Shared03.fact237 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact248 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact235 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact250 : ¬(T2Space (sp3)) :=
  propLogic103 _ _ _ Shared03.fact248 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact251 : ¬(CompactSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact229 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact249 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact253 : ¬(Finite (sp3)) :=
  propLogic103 _ _ _ Shared03.fact240 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact254 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic88 _ _ _ Shared01.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact255 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h556 : Nonempty Bool := condition201
  have _h557 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic190 _ _ _ _ _ Shared01.fact39 Shared01.fact124 Shared01.fact240 Shared01.fact248 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact256 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h560 : Nonempty Bool := condition201
  have _h561 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact125 Shared01.fact241 Shared01.fact248 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact257 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h564 : Nonempty Bool := condition201
  have _h565 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact121 fact35 Shared01.fact248 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact258 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h568 : Nonempty Bool := condition201
  have _h569 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic191 _ _ _ _ _ Shared01.fact39 Shared01.fact132 Shared01.fact260 Shared01.fact248 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact259 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h572 : Nonempty Bool := condition201
  have _h573 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact122 Shared01.fact234 Shared01.fact248 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact260 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h576 : Nonempty Bool := condition201
  have _h577 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic209 _ _ _ _ _ Shared01.fact80 Shared01.fact261 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact261 : T0Space (sp4) :=
  propLogic87 _ _ _ Shared01.fact41 Shared01.fact243 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact262 : ¬(T1Space (sp4)) :=
  propLogic83 _ _ _ Shared01.fact259 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic16 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
private theorem fact264 : ¬(PreconnectedSpace (sp4)) :=
  have _h587 : Nonempty Bool := condition201
  have _h588 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic83 _ _ _ Shared01.fact262 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact266 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact264 fact265 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact267 : ¬(DiscreteTopology (sp4)) :=
  propLogic83 _ _ _ Shared01.fact242 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact268 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact264 fact267 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact269 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h598 : Nonempty Bool := condition201
  have _h599 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic166 _ _ _ _ Shared01.fact39 Shared01.fact248 Shared01.fact246 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact270 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic83 _ _ _ Shared01.fact256 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact271 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h604 : Nonempty Bool := condition201
  have _h605 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic99 _ _ _ _ Shared01.fact39 Shared01.fact251 Shared01.fact248 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact272 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact273 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic148 _ _ _ _ _ _ _ Shared01.fact72 Shared01.fact257 Shared01.fact238 Shared01.fact242 («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact274 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic83 _ _ _ Shared01.fact237 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact275 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact274 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact276 : ¬(T2Space (sp4)) :=
  propLogic83 _ _ _ Shared01.fact254 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact277 : CompactSpace (sp4) :=
  propLogic87 _ _ _ Shared01.fact47 Shared01.fact232 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact278 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic83 _ _ _ Shared01.fact255 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact279 : ¬(Finite (sp4)) :=
  propLogic83 _ _ _ Shared01.fact245 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact280 : TopologyByExample.RigidSpace (sp5) :=
  propLogic212 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact198 Shared01.fact248 Shared00.fact191 Shared01.fact233 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact281 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h626 : Nonempty Unit := condition122
  have _h627 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic186 _ _ _ _ _ Shared00.fact198 Shared00.fact203 Shared01.fact240 Shared01.fact248 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact282 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h630 : Nonempty Unit := condition122
  have _h631 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact200 Shared01.fact241 Shared01.fact248 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact283 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have _h634 : Nonempty Unit := condition122
  have _h635 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact192 fact35 Shared01.fact248 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact284 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h638 : Nonempty Unit := condition122
  have _h639 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic187 _ _ _ _ _ Shared00.fact198 Shared00.fact216 Shared01.fact260 Shared01.fact248 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact285 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h642 : Nonempty Unit := condition122
  have _h643 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact196 Shared01.fact234 Shared01.fact248 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact286 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h646 : Nonempty Unit := condition122
  have _h647 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic204 _ _ _ _ _ Shared00.fact217 Shared01.fact261 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact287 : T0Space (sp5) :=
  propLogic97 _ _ _ Shared00.fact213 Shared01.fact243 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact288 : ¬(T1Space (sp5)) :=
  propLogic103 _ _ _ Shared01.fact259 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact289 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic16 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp5)))
private theorem fact290 : ¬(PreconnectedSpace (sp5)) :=
  have _h657 : Nonempty Unit := condition122
  have _h658 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact291 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic103 _ _ _ Shared01.fact262 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact292 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact290 fact291 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact293 : ¬(DiscreteTopology (sp5)) :=
  propLogic103 _ _ _ Shared01.fact242 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact294 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact290 fact293 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact295 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h668 : Nonempty Unit := condition122
  have _h669 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic166 _ _ _ _ Shared00.fact198 Shared01.fact248 Shared01.fact246 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact296 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic103 _ _ _ Shared01.fact256 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact297 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h674 : Nonempty Unit := condition122
  have _h675 : Nonempty (Topology.WithUpper ℕ) := condition148
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 Shared01.fact248 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact298 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact299 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic118 _ _ _ _ _ _ _ Shared00.fact210 Shared01.fact257 Shared01.fact238 Shared01.fact242 («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact300 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic103 _ _ _ Shared01.fact237 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact302 : ¬(T2Space (sp5)) :=
  propLogic103 _ _ _ Shared01.fact254 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact303 : CompactSpace (sp5) :=
  propLogic97 _ _ _ Shared00.fact195 Shared01.fact232 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact304 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic103 _ _ _ Shared01.fact255 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
private theorem fact305 : ¬(Finite (sp5)) :=
  propLogic103 _ _ _ Shared01.fact245 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℕ)))
-- 00000010001101000001000: right-order-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℝ))) ∧ (¬(T1Space (Topology.WithUpper ℝ))) ∧ (¬(T2Space (Topology.WithUpper ℝ))) ∧ (¬(CompactSpace (Topology.WithUpper ℝ))) ∧ (PreconnectedSpace (Topology.WithUpper ℝ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℝ))) ∧ (¬(Finite (Topology.WithUpper ℝ))) := ⟨fact1, fact3, fact11, fact14, fact2, fact0, fact9, fact15, fact16, fact17, fact18, fact5, fact19, fact4, fact20, fact21, fact26, fact29, fact30, fact8, fact33, fact13, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Topology.WithUpper ℝ) = (fun i ↦ (535616 : Nat).testBit i.val) :=
  Core.mk_realises 535616 (dec_false fact1) (dec_false fact3) (dec_false fact11) (dec_false fact14) (dec_false fact2) (dec_false fact0) (dec_true fact9) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact5) (dec_false fact19) (dec_true fact4) (dec_false fact20) (dec_false fact21) (dec_false fact26) (dec_false fact29) (dec_false fact30) (dec_true fact8) (dec_false fact33) (dec_false fact13) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (535616 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℝ), inferInstance, fact12, realises2⟩
-- 11111100000010000011000: right-order-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕ))) ∧ (¬(T1Space (Topology.WithUpper ℕ))) ∧ (¬(T2Space (Topology.WithUpper ℕ))) ∧ (CompactSpace (Topology.WithUpper ℕ)) ∧ (PreconnectedSpace (Topology.WithUpper ℕ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕ))) ∧ (¬(Finite (Topology.WithUpper ℕ))) := ⟨Shared01.fact233, Shared01.fact240, Shared01.fact241, fact35, Shared01.fact260, Shared01.fact234, fact36, fact37, fact38, fact39, Shared01.fact246, Shared01.fact256, Shared01.fact251, fact40, Shared01.fact239, fact41, Shared01.fact259, Shared01.fact254, Shared01.fact232, fact44, Shared01.fact255, Shared01.fact242, Shared01.fact245⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow (Topology.WithUpper ℕ) = (fun i ↦ (790591 : Nat).testBit i.val) :=
  Core.mk_realises 790591 (dec_true Shared01.fact233) (dec_true Shared01.fact240) (dec_true Shared01.fact241) (dec_true fact35) (dec_true Shared01.fact260) (dec_true Shared01.fact234) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false Shared01.fact246) (dec_false Shared01.fact256) (dec_true Shared01.fact251) (dec_false fact40) (dec_false Shared01.fact239) (dec_false fact41) (dec_false Shared01.fact259) (dec_false Shared01.fact254) (dec_true Shared01.fact232) (dec_true fact44) (dec_false Shared01.fact255) (dec_false Shared01.fact242) (dec_false Shared01.fact245)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790591 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕ), inferInstance, Shared01.fact243, realises49⟩
-- 00000000001101000000000: sum(discrete-naturals, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact45, fact46, fact47, fact48, fact49, fact50, fact57, fact60, fact64, fact66, fact67, fact68, fact69, fact70, fact75, fact82, fact59, fact83, fact84, fact61, fact85, fact65, fact86⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact57) (dec_false fact60) (dec_false fact64) (dec_false fact66) (dec_true fact67) (dec_true fact68) (dec_false fact69) (dec_true fact70) (dec_false fact75) (dec_false fact82) (dec_false fact59) (dec_false fact83) (dec_false fact84) (dec_false fact61) (dec_false fact85) (dec_false fact65) (dec_false fact86)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact58, realises107⟩
-- 00000000001101100000000: sum(baire-metric-c, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact87, fact88, fact89, fact90, fact91, fact92, fact95, fact98, fact101, fact103, fact104, fact105, fact106, fact107, fact109, fact111, fact97, fact112, fact113, fact99, fact114, fact102, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (27648 : Nat).testBit i.val) :=
  Core.mk_realises 27648 (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact95) (dec_false fact98) (dec_false fact101) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_true fact109) (dec_false fact111) (dec_false fact97) (dec_false fact112) (dec_false fact113) (dec_false fact99) (dec_false fact114) (dec_false fact102) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (27648 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact96, realises111⟩
-- 00000000001111000000000: sum(one-point-space, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact116, fact117, fact118, fact119, fact120, fact121, fact123, fact126, fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact138, fact125, fact139, fact140, fact127, fact141, fact130, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact123) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact138) (dec_false fact125) (dec_false fact139) (dec_false fact140) (dec_false fact127) (dec_false fact141) (dec_false fact130) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact124, realises115⟩
-- 00000100000010000000000: sum(discrete-naturals, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact143, fact144, fact145, fact146, fact147, fact149, fact150, fact153, fact156, fact158, fact159, fact160, fact161, fact162, fact163, fact165, fact152, fact166, fact167, fact154, fact168, fact157, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (4128 : Nat).testBit i.val) :=
  Core.mk_realises 4128 (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact149) (dec_false fact150) (dec_false fact153) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact152) (dec_false fact166) (dec_false fact167) (dec_false fact154) (dec_false fact168) (dec_false fact157) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4128 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact151, realises126⟩
-- 00000100000010100000000: sum(discrete-ordinal-limit-successors, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact170, fact171, fact172, fact173, fact174, fact176, fact177, fact180, fact183, fact185, fact186, fact187, fact188, fact189, fact191, fact193, fact179, fact194, fact195, fact181, fact196, fact184, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (20512 : Nat).testBit i.val) :=
  Core.mk_realises 20512 (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact176) (dec_false fact177) (dec_false fact180) (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_true fact191) (dec_false fact193) (dec_false fact179) (dec_false fact194) (dec_false fact195) (dec_false fact181) (dec_false fact196) (dec_false fact184) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact178, realises130⟩
-- 00110000001100000000000: sum(finite-discrete, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact198, fact199, fact203, fact204, fact205, fact206, fact208, fact211, fact214, fact216, fact217, fact218, fact219, fact220, fact221, fact223, fact210, fact224, fact225, fact212, fact226, fact215, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (3084 : Nat).testBit i.val) :=
  Core.mk_realises 3084 (dec_false fact198) (dec_false fact199) (dec_true fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_false fact211) (dec_false fact214) (dec_false fact216) (dec_true fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact210) (dec_false fact224) (dec_false fact225) (dec_false fact212) (dec_false fact226) (dec_false fact215) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3084 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact209, realises170⟩
-- 00110000001110000000000: sum(one-point-space, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact237, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact249, fact236, fact250, fact251, fact238, fact252, fact241, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (7180 : Nat).testBit i.val) :=
  Core.mk_realises 7180 (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact237) (dec_false fact240) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact249) (dec_false fact236) (dec_false fact250) (dec_false fact251) (dec_false fact238) (dec_false fact252) (dec_false fact241) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7180 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact235, realises172⟩
-- 01111100000010000010000: sum(finite-discrete, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Bool) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact263, fact266, fact268, fact269, fact270, fact271, fact272, fact273, fact275, fact262, fact276, fact277, fact264, fact278, fact267, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((Bool) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266302 : Nat).testBit i.val) :=
  Core.mk_realises 266302 (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact263) (dec_false fact266) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_false fact262) (dec_false fact276) (dec_true fact277) (dec_false fact264) (dec_false fact278) (dec_false fact267) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266302 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact261, realises179⟩
-- 11111100000010000010000: sum(one-point-space, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Unit) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℕ)))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact289, fact292, fact294, fact295, fact296, fact297, fact298, fact299, fact301, fact288, fact302, fact303, fact290, fact304, fact293, fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266303 : Nat).testBit i.val) :=
  Core.mk_realises 266303 (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact289) (dec_false fact292) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact288) (dec_false fact302) (dec_true fact303) (dec_false fact290) (dec_false fact304) (dec_false fact293) (dec_false fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266303 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℕ)), inferInstance, fact287, realises182⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
