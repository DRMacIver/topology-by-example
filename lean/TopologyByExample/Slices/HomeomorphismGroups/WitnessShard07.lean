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
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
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
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishSpacesExamples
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
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)
private noncomputable abbrev sp3 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)
private noncomputable abbrev sp4 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)
private noncomputable abbrev sp5 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean
private noncomputable abbrev sp6 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary
private noncomputable abbrev sp7 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic
private noncomputable abbrev sp8 := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic65 _ _ _ Shared00.fact161 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared00.fact170 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic130 _ _ _ _ _ _ Shared00.fact159 fact8 Shared00.fact161 Shared00.fact168 fact2 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition12 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h19 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h19
private theorem fact13 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty (Set.Ico (0 : ℝ) 1) := condition12
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic41 _ _ _ fact6 fact13 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ Shared01.fact165 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact16 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic16 _ _ _ Shared01.fact152 Shared01.fact153 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact17 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic4 _ _ Shared01.fact165 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic49 _ _ _ Shared01.fact168 Shared01.fact165 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic16 _ _ _ Shared01.fact152 Shared01.fact160 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact22 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic88 _ _ _ Shared01.fact166 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition23 : Nontrivial TopologyByExample.FourPointCrown := by
  have h40 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty Unit := by
  have h42 : Nonempty Unit := inferInstance
  exact h42
private theorem fact25 : TopologyByExample.FiniteHomeomorphismGroup (sp8) :=
  have _h41 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h43 : Nonempty Unit := condition24
  propLogic167 _ _ _ _ _ Shared01.fact157 Shared00.fact217 Shared01.fact158 Shared00.fact203 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact26 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h46 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h47 : Nonempty Unit := condition24
  propLogic167 _ _ _ _ _ Shared01.fact157 Shared00.fact217 Shared01.fact159 Shared00.fact200 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact27 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h50 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h51 : Nonempty Unit := condition24
  propLogic106 _ _ _ _ _ Shared01.fact157 Shared00.fact217 Shared01.fact148 Shared00.fact192 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact28 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h54 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h55 : Nonempty Unit := condition24
  propLogic167 _ _ _ _ _ Shared01.fact157 Shared00.fact217 Shared01.fact169 Shared00.fact216 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact29 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h58 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h59 : Nonempty Unit := condition24
  propLogic106 _ _ _ _ _ Shared01.fact157 Shared00.fact217 Shared01.fact151 Shared00.fact196 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h62 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h63 : Nonempty Unit := condition24
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 Shared00.fact217 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact31 : T0Space (sp8) :=
  propLogic87 _ _ _ Shared01.fact152 Shared00.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact32 : ¬(T1Space (sp8)) :=
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact33 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic16 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty TopologyByExample.FourPointCrown := by
  have h73 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h73
private theorem fact35 : ¬(PreconnectedSpace (sp8)) :=
  have _h74 : Nonempty TopologyByExample.FourPointCrown := condition34
  have _h75 : Nonempty Unit := condition24
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact36 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic81 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact37 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic82 _ _ _ fact35 fact36 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact38 : ¬(DiscreteTopology (sp8)) :=
  propLogic81 _ _ _ Shared01.fact162 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic84 _ _ _ fact35 fact38 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic38 _ _ _ Shared01.fact163 Shared00.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact41 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic81 _ _ _ Shared01.fact165 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h89 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h90 : Nonempty Unit := condition24
  propLogic86 _ _ _ _ Shared01.fact157 Shared00.fact217 Shared00.fact205 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact43 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic131 _ _ _ _ _ _ _ Shared01.fact168 Shared00.fact210 Shared01.fact167 Shared01.fact162 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact45 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic81 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact47 : ¬(T2Space (sp8)) :=
  propLogic81 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact48 : CompactSpace (sp8) :=
  propLogic87 _ _ _ Shared01.fact150 Shared00.fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact49 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic81 _ _ _ Shared01.fact161 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact50 : Finite (sp8) :=
  propLogic87 _ _ _ Shared01.fact149 Shared00.fact202 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  have h111 : ∃ g : TopologyByExample.Spaces.Incidence.cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.cyclic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_nontorsion := h111
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := by
  have h112 : (TopologyByExample.FiniteHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp7) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp7))
  have h109 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact51 h112
  exact h109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact53 : ¬(TopologyByExample.RigidSpace (sp7)) := by
  have h113 : (TopologyByExample.RigidSpace (sp7)) → (TopologyByExample.FiniteHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.RigidSpace (sp7) := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup (sp7))
  have h108 : ¬(TopologyByExample.RigidSpace (sp7)) := propLogic4 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.RigidSpace (sp7)) fact52 h113
  exact h108
private theorem fact54 : Countable (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
private theorem fact55 : TopologyByExample.UniquelyHomogeneousSpace (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56 : TopologyByExample.CountableHomeomorphismGroup (sp7) := by
  have h117 : (Countable (sp7)) → (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (TopologyByExample.CountableHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp7))
  have h114 : TopologyByExample.CountableHomeomorphismGroup (sp7) := propLogic11 (Countable (sp7)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact54 fact55 h117
  exact h114
private theorem fact57 : TopologyByExample.AbelianHomeomorphismGroup (sp7) :=
  have h119 : ∀ a b : TopologyByExample.Spaces.Incidence.cyclic.G, a * b = b * a := TopologyByExample.Spaces.Incidence.cyclic_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_abelian := h119
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact58 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : TopologyByExample.HomogeneousSpace (sp7) := by
  have h122 : (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (TopologyByExample.HomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp7))
  have h121 : TopologyByExample.HomogeneousSpace (sp7) := propLogic1 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact55 h122
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := by
  have h124 : (TopologyByExample.BihomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (TopologyByExample.TorsionHomeomorphismGroup (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp7))
  have h123 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact57 fact51 h124
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := by
  have h126 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) → (TopologyByExample.BihomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp7) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp7))
  have h125 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) fact60 h126
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := by
  have h128 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp7))
  have h127 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) fact59 h128
  exact h127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : TopologyByExample.OpenOrbitsSpace (sp7) := by
  have h130 : (TopologyByExample.HomogeneousSpace (sp7)) → (TopologyByExample.OpenOrbitsSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp7) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp7))
  have h129 : TopologyByExample.OpenOrbitsSpace (sp7) := propLogic0 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.OpenOrbitsSpace (sp7)) fact59 h130
  exact h129
private theorem fact64 : ¬(Finite (sp7)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(Subsingleton (sp7)) := by
  have h134 : (Subsingleton (sp7)) → (Finite (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : Subsingleton (sp7) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp7))
  have h132 : ¬(Subsingleton (sp7)) := propLogic4 (Finite (sp7)) (Subsingleton (sp7)) fact64 h134
  exact h132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := by
  have h135 : (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) → (Subsingleton (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp7) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp7))
  have h131 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) (Subsingleton (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact55 fact65 h135
  exact h131
private theorem fact67 : T1Space (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : T0Space (sp7) := by
  have h139 : (T1Space (sp7)) → (T0Space (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : T1Space (sp7) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp7))
  have h137 : T0Space (sp7) := propLogic1 (T0Space (sp7)) (T1Space (sp7)) fact67 h139
  exact h137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(DiscreteTopology (sp7)) := by
  have h141 : (DiscreteTopology (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (Finite (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : DiscreteTopology (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp7))
  have h140 : ¬(DiscreteTopology (sp7)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (Finite (sp7)) fact57 fact64 h141
  exact h140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := by
  have h142 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (T0Space (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h2
    let : T0Space (sp7) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h136 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (T0Space (sp7)) fact57 fact68 fact69 h142
  exact h136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := by
  have h144 : (Countable (sp7)) → (¬(DiscreteTopology (sp7))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : Countable (sp7) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)))
  have h143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := propLogic75 (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) (DiscreteTopology (sp7)) fact54 fact69 h144
  exact h143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact72 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := by
  have h146 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) → (TopologyByExample.BihomogeneousSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp7) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp7))
  have h145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) fact60 h146
  exact h145
private theorem fact73 : TopologicalSpace.NoetherianSpace (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp7)) := by
  have h150 : (TopologicalSpace.NoetherianSpace (sp7)) → (TopologyByExample.KCSpace (sp7)) → (Finite (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp7) := h1
    let : TopologyByExample.KCSpace (sp7) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp7))
  have h148 : ¬(TopologyByExample.KCSpace (sp7)) := propLogic12 (Finite (sp7)) (TopologyByExample.KCSpace (sp7)) (TopologicalSpace.NoetherianSpace (sp7)) fact73 fact64 h150
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(T2Space (sp7)) := by
  have h151 : (T2Space (sp7)) → (TopologyByExample.KCSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : T2Space (sp7) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp7))
  have h147 : ¬(T2Space (sp7)) := propLogic4 (TopologyByExample.KCSpace (sp7)) (T2Space (sp7)) fact74 h151
  exact h147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : CompactSpace (sp7) := by
  have h153 : (TopologicalSpace.NoetherianSpace (sp7)) → (CompactSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp7) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp7))
  have h152 : CompactSpace (sp7) := propLogic1 (CompactSpace (sp7)) (TopologicalSpace.NoetherianSpace (sp7)) fact73 h153
  exact h152
private theorem fact77 : PreirreducibleSpace (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : TopologyByExample.StronglyConnectedSpace (sp7) := by
  have h157 : (PreirreducibleSpace (sp7)) → (TopologyByExample.StronglyConnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : PreirreducibleSpace (sp7) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp7))
  have h155 : TopologyByExample.StronglyConnectedSpace (sp7) := propLogic0 (PreirreducibleSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact77 h157
  exact h155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : PreconnectedSpace (sp7) := by
  have h158 : (TopologyByExample.StronglyConnectedSpace (sp7)) → (PreconnectedSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp7) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp7))
  have h154 : PreconnectedSpace (sp7) := propLogic1 (PreconnectedSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact78 h158
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := by
  have h160 : (CompactSpace (sp7)) → (TopologicalSpace.MetrizableSpace (sp7)) → (TopologyByExample.UniquelyHomogeneousSpace (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : CompactSpace (sp7) := h1
    let : TopologicalSpace.MetrizableSpace (sp7) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp7) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h159 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := propLogic57 (CompactSpace (sp7)) (DiscreteTopology (sp7)) (TopologicalSpace.MetrizableSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact76 fact55 fact69 h160
  exact h159
private theorem fact81 : TopologyByExample.UniquelyHomogeneousSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.HomogeneousSpace (sp6) := by
  have h164 : (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (TopologyByExample.HomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp6))
  have h162 : TopologyByExample.HomogeneousSpace (sp6) := propLogic1 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact81 h164
  exact h162
private theorem fact83 : ¬(Finite (sp6)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(Subsingleton (sp6)) := by
  have h167 : (Subsingleton (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : Subsingleton (sp6) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp6))
  have h165 : ¬(Subsingleton (sp6)) := propLogic4 (Finite (sp6)) (Subsingleton (sp6)) fact83 h167
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp6)) := by
  have h168 : (TopologyByExample.HomogeneousSpace (sp6)) → (TopologyByExample.RigidSpace (sp6)) → (Subsingleton (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp6) := h1
    let : TopologyByExample.RigidSpace (sp6) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp6))
  have h161 : ¬(TopologyByExample.RigidSpace (sp6)) := propLogic26 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.RigidSpace (sp6)) (Subsingleton (sp6)) fact82 fact84 h168
  exact h161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := by
  have h170 : (TopologyByExample.HomogeneousSpace (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp6) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp6) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp6))
  have h169 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := propLogic12 (Finite (sp6)) (TopologyByExample.FiniteHomeomorphismGroup (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact82 fact83 h170
  exact h169
private theorem fact87 : Countable (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : TopologyByExample.CountableHomeomorphismGroup (sp6) := by
  have h173 : (Countable (sp6)) → (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (TopologyByExample.CountableHomeomorphismGroup (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : Countable (sp6) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp6))
  have h171 : TopologyByExample.CountableHomeomorphismGroup (sp6) := propLogic11 (Countable (sp6)) (TopologyByExample.CountableHomeomorphismGroup (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact87 fact81 h173
  exact h171
private theorem fact89 : TopologyByExample.AbelianHomeomorphismGroup (sp6) :=
  have h175 : ∀ a b : TopologyByExample.Spaces.Incidence.ternary.G, a * b = b * a := TopologyByExample.Spaces.Incidence.ternary_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_abelian := h175
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact90 : TopologyByExample.TorsionHomeomorphismGroup (sp6) :=
  have h177 : ∀ g : TopologyByExample.Spaces.Incidence.ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.ternary_torsion
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_torsion := h177
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  have h180 : ∃ x : TopologyByExample.Spaces.Incidence.ternary.G, x⁻¹ ≠ x := TopologyByExample.Spaces.Incidence.ternary_nonbool
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_nonboolean := h180
    exact (TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := by
  have h182 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) → (TopologyByExample.BihomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp6))
  have h181 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp6)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) fact92 h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) := by
  have h184 : (TopologyByExample.HomogeneousSpace (sp6)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp6) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp6))
  have h183 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact82 h184
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : TopologyByExample.OpenOrbitsSpace (sp6) := by
  have h186 : (TopologyByExample.HomogeneousSpace (sp6)) → (TopologyByExample.OpenOrbitsSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp6) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp6))
  have h185 : TopologyByExample.OpenOrbitsSpace (sp6) := propLogic0 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.OpenOrbitsSpace (sp6)) fact82 h186
  exact h185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := by
  have h188 : (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) → (Subsingleton (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp6) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp6))
  have h187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) (Subsingleton (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact81 fact84 h188
  exact h187
private theorem fact97 : T1Space (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : T0Space (sp6) := by
  have h192 : (T1Space (sp6)) → (T0Space (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : T1Space (sp6) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp6))
  have h190 : T0Space (sp6) := propLogic1 (T0Space (sp6)) (T1Space (sp6)) fact97 h192
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(DiscreteTopology (sp6)) := by
  have h194 : (DiscreteTopology (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : DiscreteTopology (sp6) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp6))
  have h193 : ¬(DiscreteTopology (sp6)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (DiscreteTopology (sp6)) (Finite (sp6)) fact89 fact83 h194
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := by
  have h195 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (T0Space (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h2
    let : T0Space (sp6) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h189 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (DiscreteTopology (sp6)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) (T0Space (sp6)) fact89 fact98 fact99 h195
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := by
  have h197 : (Countable (sp6)) → (¬(DiscreteTopology (sp6))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : Countable (sp6) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)))
  have h196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := propLogic75 (Countable (sp6)) (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) (DiscreteTopology (sp6)) fact87 fact99 h197
  exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := by
  have h199 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) → (TopologyByExample.BihomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp6))
  have h198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) (TopologyByExample.BihomogeneousSpace (sp6)) fact92 h199
  exact h198
private theorem fact103 : TopologicalSpace.NoetherianSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(TopologyByExample.KCSpace (sp6)) := by
  have h203 : (TopologicalSpace.NoetherianSpace (sp6)) → (TopologyByExample.KCSpace (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp6) := h1
    let : TopologyByExample.KCSpace (sp6) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp6))
  have h201 : ¬(TopologyByExample.KCSpace (sp6)) := propLogic12 (Finite (sp6)) (TopologyByExample.KCSpace (sp6)) (TopologicalSpace.NoetherianSpace (sp6)) fact103 fact83 h203
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(T2Space (sp6)) := by
  have h204 : (T2Space (sp6)) → (TopologyByExample.KCSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : T2Space (sp6) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp6))
  have h200 : ¬(T2Space (sp6)) := propLogic4 (TopologyByExample.KCSpace (sp6)) (T2Space (sp6)) fact104 h204
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : CompactSpace (sp6) := by
  have h206 : (TopologicalSpace.NoetherianSpace (sp6)) → (CompactSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp6) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp6))
  have h205 : CompactSpace (sp6) := propLogic1 (CompactSpace (sp6)) (TopologicalSpace.NoetherianSpace (sp6)) fact103 h206
  exact h205
private theorem fact107 : PreirreducibleSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : TopologyByExample.StronglyConnectedSpace (sp6) := by
  have h210 : (PreirreducibleSpace (sp6)) → (TopologyByExample.StronglyConnectedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : PreirreducibleSpace (sp6) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp6))
  have h208 : TopologyByExample.StronglyConnectedSpace (sp6) := propLogic0 (PreirreducibleSpace (sp6)) (TopologyByExample.StronglyConnectedSpace (sp6)) fact107 h210
  exact h208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : PreconnectedSpace (sp6) := by
  have h211 : (TopologyByExample.StronglyConnectedSpace (sp6)) → (PreconnectedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp6) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp6))
  have h207 : PreconnectedSpace (sp6) := propLogic1 (PreconnectedSpace (sp6)) (TopologyByExample.StronglyConnectedSpace (sp6)) fact108 h211
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := by
  have h213 : (CompactSpace (sp6)) → (TopologicalSpace.MetrizableSpace (sp6)) → (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : CompactSpace (sp6) := h1
    let : TopologicalSpace.MetrizableSpace (sp6) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h212 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := propLogic57 (CompactSpace (sp6)) (DiscreteTopology (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact106 fact81 fact99 h213
  exact h212
private theorem fact111 : TopologyByExample.BihomogeneousSpace (sp5) :=
  have h217 : ∀ x : TopologyByExample.Spaces.Incidence.boolean.G, x⁻¹ = x := TopologyByExample.Spaces.Incidence.boolean_inv
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    let h_boolean := h217
    exact (TopologyByExample.Spaces.Incidence.bihomogeneous h_boolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : TopologyByExample.HomogeneousSpace (sp5) := by
  have h218 : (TopologyByExample.BihomogeneousSpace (sp5)) → (TopologyByExample.HomogeneousSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp5) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp5))
  have h215 : TopologyByExample.HomogeneousSpace (sp5) := propLogic0 (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact111 h218
  exact h215
private theorem fact113 : ¬(Finite (sp5)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(Subsingleton (sp5)) := by
  have h221 : (Subsingleton (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : Subsingleton (sp5) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp5))
  have h219 : ¬(Subsingleton (sp5)) := propLogic4 (Finite (sp5)) (Subsingleton (sp5)) fact113 h221
  exact h219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.RigidSpace (sp5)) := by
  have h222 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.RigidSpace (sp5)) → (Subsingleton (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    let : TopologyByExample.RigidSpace (sp5) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp5))
  have h214 : ¬(TopologyByExample.RigidSpace (sp5)) := propLogic26 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.RigidSpace (sp5)) (Subsingleton (sp5)) fact112 fact114 h222
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) := by
  have h224 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.FiniteHomeomorphismGroup (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp5) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp5))
  have h223 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) := propLogic12 (Finite (sp5)) (TopologyByExample.FiniteHomeomorphismGroup (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact112 fact113 h224
  exact h223
private theorem fact117 : Countable (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
private theorem fact118 : TopologyByExample.UniquelyHomogeneousSpace (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.CountableHomeomorphismGroup (sp5) := by
  have h228 : (Countable (sp5)) → (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (TopologyByExample.CountableHomeomorphismGroup (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : Countable (sp5) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp5))
  have h225 : TopologyByExample.CountableHomeomorphismGroup (sp5) := propLogic11 (Countable (sp5)) (TopologyByExample.CountableHomeomorphismGroup (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact117 fact118 h228
  exact h225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.AbelianHomeomorphismGroup (sp5) := by
  have h230 : (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (TopologyByExample.BihomogeneousSpace (sp5)) → (TopologyByExample.AbelianHomeomorphismGroup (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h1
    let : TopologyByExample.BihomogeneousSpace (sp5) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp5))
  have h229 : TopologyByExample.AbelianHomeomorphismGroup (sp5) := propLogic39 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact118 fact111 h230
  exact h229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologyByExample.TorsionHomeomorphismGroup (sp5) := by
  have h232 : (TopologyByExample.BihomogeneousSpace (sp5)) → (TopologyByExample.AbelianHomeomorphismGroup (sp5)) → (TopologyByExample.TorsionHomeomorphismGroup (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp5) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp5) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp5))
  have h231 : TopologyByExample.TorsionHomeomorphismGroup (sp5) := propLogic34 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.TorsionHomeomorphismGroup (sp5)) fact111 fact120 h232
  exact h231
private theorem fact122 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact123 : T1Space (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : T0Space (sp5) := by
  have h237 : (T1Space (sp5)) → (T0Space (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : T1Space (sp5) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp5))
  have h235 : T0Space (sp5) := propLogic1 (T0Space (sp5)) (T1Space (sp5)) fact123 h237
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(DiscreteTopology (sp5)) := by
  have h239 : (DiscreteTopology (sp5)) → (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : DiscreteTopology (sp5) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := X) : Finite (sp5))
  have h238 : ¬(DiscreteTopology (sp5)) := propLogic3 (DiscreteTopology (sp5)) (Finite (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact118 fact113 h239
  exact h238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) := by
  have h240 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) → (TopologyByExample.AbelianHomeomorphismGroup (sp5)) → (T0Space (sp5)) → (DiscreteTopology (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp5) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp5) := h2
    let : T0Space (sp5) := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp5))
  have h234 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (DiscreteTopology (sp5)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) (T0Space (sp5)) fact120 fact124 fact125 h240
  exact h234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) := by
  have h242 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp5))
  have h241 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact112 h242
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : TopologyByExample.OpenOrbitsSpace (sp5) := by
  have h244 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.OpenOrbitsSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp5))
  have h243 : TopologyByExample.OpenOrbitsSpace (sp5) := propLogic0 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.OpenOrbitsSpace (sp5)) fact112 h244
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) := by
  have h246 : (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp5)) → (Subsingleton (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp5) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp5))
  have h245 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty (sp5)) (Subsingleton (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact118 fact114 h246
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) := by
  have h248 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) → (TopologyByExample.AbelianHomeomorphismGroup (sp5)) → (T0Space (sp5)) → (DiscreteTopology (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp5) := h2
    let : T0Space (sp5) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp5))
  have h247 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (DiscreteTopology (sp5)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) (T0Space (sp5)) fact120 fact124 fact125 h248
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := by
  have h250 : (Countable (sp5)) → (¬(DiscreteTopology (sp5))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5))) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : Countable (sp5) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)))
  have h249 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := propLogic75 (Countable (sp5)) (TopologyByExample.CountableDenseHomogeneousSpace (sp5)) (DiscreteTopology (sp5)) fact117 fact125 h250
  exact h249
private theorem fact132 : TopologicalSpace.NoetherianSpace (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp5)) := by
  have h255 : (TopologicalSpace.NoetherianSpace (sp5)) → (TopologyByExample.KCSpace (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp5) := h1
    let : TopologyByExample.KCSpace (sp5) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp5))
  have h253 : ¬(TopologyByExample.KCSpace (sp5)) := propLogic12 (Finite (sp5)) (TopologyByExample.KCSpace (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) fact132 fact113 h255
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(T2Space (sp5)) := by
  have h256 : (T2Space (sp5)) → (TopologyByExample.KCSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : T2Space (sp5) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp5))
  have h252 : ¬(T2Space (sp5)) := propLogic4 (TopologyByExample.KCSpace (sp5)) (T2Space (sp5)) fact133 h256
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) := by
  have h257 : (T0Space (sp5)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) → (T2Space (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : T0Space (sp5) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp5))
  have h251 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) (T0Space (sp5)) (T2Space (sp5)) fact124 fact134 h257
  exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : CompactSpace (sp5) := by
  have h259 : (TopologicalSpace.NoetherianSpace (sp5)) → (CompactSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp5) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp5))
  have h258 : CompactSpace (sp5) := propLogic1 (CompactSpace (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) fact132 h259
  exact h258
private theorem fact137 : PreirreducibleSpace (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : TopologyByExample.StronglyConnectedSpace (sp5) := by
  have h263 : (PreirreducibleSpace (sp5)) → (TopologyByExample.StronglyConnectedSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : PreirreducibleSpace (sp5) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp5))
  have h261 : TopologyByExample.StronglyConnectedSpace (sp5) := propLogic0 (PreirreducibleSpace (sp5)) (TopologyByExample.StronglyConnectedSpace (sp5)) fact137 h263
  exact h261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : PreconnectedSpace (sp5) := by
  have h264 : (TopologyByExample.StronglyConnectedSpace (sp5)) → (PreconnectedSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp5) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp5))
  have h260 : PreconnectedSpace (sp5) := propLogic1 (PreconnectedSpace (sp5)) (TopologyByExample.StronglyConnectedSpace (sp5)) fact138 h264
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologicalSpace.MetrizableSpace (sp5)) := by
  have h266 : (CompactSpace (sp5)) → (TopologicalSpace.MetrizableSpace (sp5)) → (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (DiscreteTopology (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2 h3
    let : CompactSpace (sp5) := h1
    let : TopologicalSpace.MetrizableSpace (sp5) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp5))
  have h265 : ¬(TopologicalSpace.MetrizableSpace (sp5)) := propLogic57 (CompactSpace (sp5)) (DiscreteTopology (sp5)) (TopologicalSpace.MetrizableSpace (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact136 fact118 fact125 h266
  exact h265
private theorem fact141 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic100 _ _ _ Shared03.fact194 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact142 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact188 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact143 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact185 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact178 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact145 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic100 _ _ _ Shared03.fact195 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact146 : TotallySeparatedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic7 _ _ _ Shared03.fact170 Shared03.fact174 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact147 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := by
  have h283 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (inferInstance))
  exact h283
private theorem fact149 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h282 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h284 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic101 _ _ _ _ _ Shared01.fact157 fact147 Shared01.fact151 Shared03.fact182 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h287 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h288 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 fact147 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact151 : T0Space (sp3) :=
  propLogic97 _ _ _ Shared01.fact152 Shared03.fact174 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact152 : ¬(T1Space (sp3)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact154 : ¬(PreconnectedSpace (sp3)) :=
  have _h298 : Nonempty TopologyByExample.FourPointCrown := condition34
  have _h299 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact155 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact156 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic82 _ _ _ fact154 fact155 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact157 : ¬(DiscreteTopology (sp3)) :=
  propLogic103 _ _ _ Shared03.fact187 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact158 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact154 fact157 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact159 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic39 _ _ _ Shared01.fact163 Shared03.fact184 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact160 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact193 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact161 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h313 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h314 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic86 _ _ _ _ Shared01.fact157 fact147 Shared03.fact189 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact162 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact163 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact191 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact164 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic22 _ _ fact163 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact165 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact167 : ¬(T2Space (sp3)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact168 : ¬(CompactSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact181 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact169 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic103 _ _ _ Shared03.fact192 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact170 : ¬(Finite (sp3)) :=
  propLogic103 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact171 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact172 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact173 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact174 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact175 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition176 : Nontrivial (CofiniteTopology ℕ) := by
  have h346 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h346
  have h345 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h346
    exact (inferInstance))
  exact h345
private theorem fact177 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h347 : Nontrivial (CofiniteTopology ℕ) := condition176
  have _h348 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic106 _ _ _ _ _ Shared02.fact50 fact147 Shared02.fact43 Shared03.fact182 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact178 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h351 : Nontrivial (CofiniteTopology ℕ) := condition176
  have _h352 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact147 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact179 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact178 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition180 : Nonempty (CofiniteTopology ℕ) := by
  have h359 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h359
  have h358 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h359
    exact (inferInstance))
  exact h358
private theorem fact181 : ¬(PreconnectedSpace (sp4)) :=
  have _h360 : Nonempty (CofiniteTopology ℕ) := condition180
  have _h361 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact182 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact183 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact181 fact182 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact184 : ¬(DiscreteTopology (sp4)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact185 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact181 fact184 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact186 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared02.fact55 Shared03.fact184 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact187 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact193 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact188 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h375 : Nontrivial (CofiniteTopology ℕ) := condition176
  have _h376 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition148
  propLogic86 _ _ _ _ Shared02.fact50 fact147 Shared03.fact189 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact189 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact190 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact191 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact191 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic22 _ _ fact190 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact192 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact193 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact194 : T1Space (sp4) :=
  propLogic87 _ _ _ Shared02.fact37 Shared03.fact175 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact195 : ¬(T2Space (sp4)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact196 : ¬(CompactSpace (sp4)) :=
  propLogic83 _ _ _ Shared03.fact181 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact197 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact198 : ¬(Finite (sp4)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact199 : T0Space (sp4) :=
  propLogic87 _ _ _ Shared02.fact38 Shared03.fact174 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h401 : ((TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h400 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic74 (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact188 h401
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h403 : ((TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h402 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact185 h403
  exact h402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : TopologyByExample.CountableHomeomorphismGroup (sp2) := by
  have h405 : ((TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h404 : TopologyByExample.CountableHomeomorphismGroup (sp2) := propLogic60 (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact181 h405
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
  have h407 : ((TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h406 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := propLogic74 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact175 h407
  exact h406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
  have h409 : ((TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h408 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := propLogic74 (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact184 h409
  exact h408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.CompactOpenHomeoGroup (sp2) := by
  have h411 : ((TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h410 : TopologyByExample.CompactOpenHomeoGroup (sp2) := propLogic60 (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact178 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : Countable (sp2) := by
  have h415 : ((Countable (sp2)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp2)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h414 : Countable (sp2) := propLogic60 (Countable (sp2)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact179 h415
  exact h414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : BaireSpace (sp2) := by
  have h417 : (((BaireSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp2))))
  have h416 : BaireSpace (sp2) := propLogic73 (BaireSpace (sp2)) h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : ¬(AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
  have h420 : (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    intro h1 h2
    let : AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))
  have h419 : ¬(AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := propLogic3 (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact189 Shared00.fact182 h420
  exact h419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(AlexandrovDiscrete (sp2)) := by
  have h421 : (((AlexandrovDiscrete (sp2)) → (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp2)) → (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))))
  have h418 : ¬(AlexandrovDiscrete (sp2)) := propLogic72 (AlexandrovDiscrete (sp2)) (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) fact208 h421
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := by
  have h422 : (Countable (sp2)) → (BaireSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) → (AlexandrovDiscrete (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : Countable (sp2) := h1
    let : BaireSpace (sp2) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp2) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp2))
  have h413 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := propLogic168 (AlexandrovDiscrete (sp2)) (BaireSpace (sp2)) (Countable (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact206 fact207 fact209 h422
  exact h413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := by
  have h423 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h412 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact210 h423
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : T0Space (sp2) := by
  have h426 : ((T0Space (sp2)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp2)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h425 : T0Space (sp2) := propLogic60 (T0Space (sp2)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact190 h426
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : TopologicalSpace.NoetherianSpace (sp2) := by
  have h429 : ((TopologicalSpace.NoetherianSpace (sp2)) ↔ (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp2)) ↔ (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h428 : TopologicalSpace.NoetherianSpace (sp2) := propLogic60 (TopologicalSpace.NoetherianSpace (sp2)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact176 h429
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(Finite (sp2)) := by
  have h431 : ((Finite (sp2)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp2)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h430 : ¬(Finite (sp2)) := propLogic74 (Finite (sp2)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact183 h431
  exact h430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(T1Space (sp2)) := by
  have h432 : (Countable (sp2)) → (T1Space (sp2)) → (TopologicalSpace.NoetherianSpace (sp2)) → (BaireSpace (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3 h4
    let : Countable (sp2) := h1
    let : T1Space (sp2) := h2
    let : TopologicalSpace.NoetherianSpace (sp2) := h3
    let : BaireSpace (sp2) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp2))
  have h427 : ¬(T1Space (sp2)) := propLogic169 (BaireSpace (sp2)) (Countable (sp2)) (Finite (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) (T1Space (sp2)) fact206 fact213 fact207 fact214 h432
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h433 : (T0Space (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) → (T1Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.BihomogeneousSpace (sp2) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp2))
  have h424 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic16 (TopologyByExample.BihomogeneousSpace (sp2)) (T0Space (sp2)) (T1Space (sp2)) fact212 fact215 h433
  exact h424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h435 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h434 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact216 h435
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := by
  have h438 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2))))
  have h437 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) h438
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(Subsingleton (sp2)) := by
  have h440 : (Subsingleton (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp2))
  have h439 : ¬(Subsingleton (sp2)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Subsingleton (sp2)) fact203 h440
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := by
  have h441 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h436 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact218 fact219 h441
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h443 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h442 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact187 h443
  exact h442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h445 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h444 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) fact210 h445
  exact h444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
  have h451 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    intro h1 h2 h3 h4
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h3
    let : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))
  have h450 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := propLogic55 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact179 Shared00.fact189 Shared00.fact176 Shared00.fact183 h451
  exact h450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
  have h452 : (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h1
    exact («conditional_rule.scattered-implies-baire» (X := X) : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))
  have h449 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := propLogic4 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) fact223 h452
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h453 : ((TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h448 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic74 (TopologyByExample.ScatteredSpace (sp2)) (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) fact224 h453
  exact h448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(DiscreteTopology (sp2)) := by
  have h454 : (DiscreteTopology (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : DiscreteTopology (sp2) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h447 : ¬(DiscreteTopology (sp2)) := propLogic2 (DiscreteTopology (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact225 h454
  exact h447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h455 : (Countable (sp2)) → (¬(DiscreteTopology (sp2))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)))
  have h446 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic75 (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology (sp2)) fact206 fact226 h455
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : CompactSpace (sp2) := by
  have h459 : ((CompactSpace (sp2)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp2)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h458 : CompactSpace (sp2) := propLogic60 (CompactSpace (sp2)) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared00.fact177 h459
  exact h458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(T2Space (sp2)) := by
  have h460 : (CompactSpace (sp2)) → (T2Space (sp2)) → (Countable (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : CompactSpace (sp2) := h1
    let : T2Space (sp2) := h2
    let : Countable (sp2) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h457 : ¬(T2Space (sp2)) := propLogic143 (CompactSpace (sp2)) (Countable (sp2)) (TopologyByExample.ScatteredSpace (sp2)) (T2Space (sp2)) fact228 fact206 fact225 h460
  exact h457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h461 : (T0Space (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp2))
  have h456 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (T0Space (sp2)) (T2Space (sp2)) fact212 fact229 h461
  exact h456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : TopologyByExample.PathPreconnectedSpace (sp2) := by
  have h464 : (((TopologyByExample.PathPreconnectedSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp2))))
  have h463 : TopologyByExample.PathPreconnectedSpace (sp2) := propLogic73 (TopologyByExample.PathPreconnectedSpace (sp2)) h464
  exact h463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : PreconnectedSpace (sp2) := by
  have h465 : (TopologyByExample.PathPreconnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h462 : PreconnectedSpace (sp2) := propLogic1 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) fact231 h465
  exact h462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h467 : (TopologicalSpace.MetrizableSpace (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp2) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp2))
  have h466 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp2)) (T2Space (sp2)) fact229 h467
  exact h466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h469 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp7)))
  have h468 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic74 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp7)) fact53 h469
  exact h468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h471 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp7)))
  have h470 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) fact52 h471
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h473 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp7)))
  have h472 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic60 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) fact56 h473
  exact h472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact237 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h475 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp7)))
  have h474 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic60 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) fact57 h475
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact238 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h477 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp7)))
  have h476 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic74 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact51 h477
  exact h476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact239 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h479 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp7)))
  have h478 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic60 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact58 h479
  exact h478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact240 : Countable (sp1) := by
  have h483 : ((Countable (sp1)) ↔ (Countable (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable (sp7)))
  have h482 : Countable (sp1) := propLogic60 (Countable (sp1)) (Countable (sp7)) fact54 h483
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact241 : BaireSpace (sp1) := by
  have h485 : (((BaireSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp1))))
  have h484 : BaireSpace (sp1) := propLogic73 (BaireSpace (sp1)) h485
  exact h484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact242 : ¬(AlexandrovDiscrete (sp7)) := by
  have h488 : (AlexandrovDiscrete (sp7)) → (T1Space (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : AlexandrovDiscrete (sp7) := h1
    let : T1Space (sp7) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h487 : ¬(AlexandrovDiscrete (sp7)) := propLogic3 (AlexandrovDiscrete (sp7)) (DiscreteTopology (sp7)) (T1Space (sp7)) fact67 fact69 h488
  exact h487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact243 : ¬(AlexandrovDiscrete (sp1)) := by
  have h489 : (((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp7)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp7))))
  have h486 : ¬(AlexandrovDiscrete (sp1)) := propLogic72 (AlexandrovDiscrete (sp1)) (AlexandrovDiscrete (sp7)) fact242 h489
  exact h486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact244 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h490 : (Countable (sp1)) → (BaireSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (AlexandrovDiscrete (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp1))
  have h481 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic168 (AlexandrovDiscrete (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact240 fact241 fact243 h490
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h491 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h480 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact244 h491
  exact h480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h493 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h492 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic36 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact237 fact238 h493
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact247 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h495 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h494 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact246 h495
  exact h494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact248 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h498 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h497 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h498
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact249 : ¬(Finite (sp1)) := by
  have h501 : ((Finite (sp1)) ↔ (Finite (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite (sp7)))
  have h500 : ¬(Finite (sp1)) := propLogic74 (Finite (sp1)) (Finite (sp7)) fact64 h501
  exact h500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact250 : ¬(Subsingleton (sp1)) := by
  have h502 : (Subsingleton (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp1))
  have h499 : ¬(Subsingleton (sp1)) := propLogic4 (Finite (sp1)) (Subsingleton (sp1)) fact249 h502
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact251 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h503 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h496 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact248 fact250 h503
  exact h496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact252 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h505 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp7)))
  have h504 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) fact62 h505
  exact h504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact253 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h507 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h506 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact244 h507
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact254 : ¬(TopologyByExample.ScatteredSpace (sp7)) := by
  have h512 : (TopologyByExample.ScatteredSpace (sp7)) → (T1Space (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (Finite (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp7) := h1
    let : T1Space (sp7) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp7))
  have h511 : ¬(TopologyByExample.ScatteredSpace (sp7)) := propLogic170 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (Finite (sp7)) (TopologyByExample.ScatteredSpace (sp7)) (T1Space (sp7)) fact67 fact57 fact64 h512
  exact h511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact255 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h513 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp7)))
  have h510 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic74 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace (sp7)) fact254 h513
  exact h510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact256 : ¬(DiscreteTopology (sp1)) := by
  have h514 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h509 : ¬(DiscreteTopology (sp1)) := propLogic2 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact255 h514
  exact h509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact257 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h515 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h508 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic75 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact240 fact256 h515
  exact h508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact258 : T0Space (sp1) := by
  have h518 : ((T0Space (sp1)) ↔ (T0Space (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space (sp7)))
  have h517 : T0Space (sp1) := propLogic60 (T0Space (sp1)) (T0Space (sp7)) fact68 h518
  exact h517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact259 : CompactSpace (sp1) := by
  have h521 : ((CompactSpace (sp1)) ↔ (CompactSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp1)) ↔ (CompactSpace (sp7)))
  have h520 : CompactSpace (sp1) := propLogic60 (CompactSpace (sp1)) (CompactSpace (sp7)) fact76 h521
  exact h520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact260 : ¬(T2Space (sp1)) := by
  have h522 : (CompactSpace (sp1)) → (T2Space (sp1)) → (Countable (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T2Space (sp1) := h2
    let : Countable (sp1) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h519 : ¬(T2Space (sp1)) := propLogic143 (CompactSpace (sp1)) (Countable (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T2Space (sp1)) fact259 fact240 fact255 h522
  exact h519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h523 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h516 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact258 fact260 h523
  exact h516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(T1Space (sp1)) := by
  have h525 : (Countable (sp1)) → (BaireSpace (sp1)) → (T1Space (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3 h4
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : T1Space (sp1) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp1))
  have h524 : ¬(T1Space (sp1)) := propLogic171 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (Finite (sp1)) (T1Space (sp1)) fact240 fact241 fact237 fact249 h525
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : TopologyByExample.PathPreconnectedSpace (sp1) := by
  have h528 : (((TopologyByExample.PathPreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp1))))
  have h527 : TopologyByExample.PathPreconnectedSpace (sp1) := propLogic73 (TopologyByExample.PathPreconnectedSpace (sp1)) h528
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : PreconnectedSpace (sp1) := by
  have h529 : (TopologyByExample.PathPreconnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h526 : PreconnectedSpace (sp1) := propLogic1 (PreconnectedSpace (sp1)) (TopologyByExample.PathPreconnectedSpace (sp1)) fact263 h529
  exact h526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h531 : (TopologicalSpace.MetrizableSpace (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp1))
  have h530 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp1)) (T2Space (sp1)) fact260 h531
  exact h530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h533 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp6)))
  have h532 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic74 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp6)) fact85 h533
  exact h532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h535 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp6)))
  have h534 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp6)) fact86 h535
  exact h534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h537 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp6)))
  have h536 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic60 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp6)) fact88 h537
  exact h536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h539 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp6)))
  have h538 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic60 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp6)) fact89 h539
  exact h538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h541 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp6)))
  have h540 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic60 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) fact90 h541
  exact h540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h543 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp6)))
  have h542 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic60 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp6)) fact91 h543
  exact h542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : Countable (sp0) := by
  have h547 : ((Countable (sp0)) ↔ (Countable (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp6)))
  have h546 : Countable (sp0) := propLogic60 (Countable (sp0)) (Countable (sp6)) fact87 h547
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : BaireSpace (sp0) := by
  have h549 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h548 : BaireSpace (sp0) := propLogic73 (BaireSpace (sp0)) h549
  exact h548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(AlexandrovDiscrete (sp6)) := by
  have h552 : (AlexandrovDiscrete (sp6)) → (T1Space (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : AlexandrovDiscrete (sp6) := h1
    let : T1Space (sp6) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h551 : ¬(AlexandrovDiscrete (sp6)) := propLogic3 (AlexandrovDiscrete (sp6)) (DiscreteTopology (sp6)) (T1Space (sp6)) fact97 fact99 h552
  exact h551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(AlexandrovDiscrete (sp0)) := by
  have h553 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp6)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp6))))
  have h550 : ¬(AlexandrovDiscrete (sp0)) := propLogic72 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp6)) fact274 h553
  exact h550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h554 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h545 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic168 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact272 fact273 fact275 h554
  exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h555 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h544 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact276 h555
  exact h544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : T0Space (sp0) := by
  have h558 : ((T0Space (sp0)) ↔ (T0Space (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp6)))
  have h557 : T0Space (sp0) := propLogic60 (T0Space (sp0)) (T0Space (sp6)) fact98 h558
  exact h557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(Finite (sp0)) := by
  have h561 : ((Finite (sp0)) ↔ (Finite (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp6)))
  have h560 : ¬(Finite (sp0)) := propLogic74 (Finite (sp0)) (Finite (sp6)) fact83 h561
  exact h560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(T1Space (sp0)) := by
  have h562 : (Countable (sp0)) → (BaireSpace (sp0)) → (T1Space (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : T1Space (sp0) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp0))
  have h559 : ¬(T1Space (sp0)) := propLogic171 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (T1Space (sp0)) fact272 fact273 fact269 fact279 h562
  exact h559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h563 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h556 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic16 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact278 fact280 h563
  exact h556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (sp6)) := by
  have h568 : (TopologyByExample.ScatteredSpace (sp6)) → (T1Space (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp6) := h1
    let : T1Space (sp6) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp6))
  have h567 : ¬(TopologyByExample.ScatteredSpace (sp6)) := propLogic170 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (Finite (sp6)) (TopologyByExample.ScatteredSpace (sp6)) (T1Space (sp6)) fact97 fact89 fact83 h568
  exact h567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h569 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp6)))
  have h566 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic74 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp6)) fact282 h569
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(DiscreteTopology (sp0)) := by
  have h570 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h565 : ¬(DiscreteTopology (sp0)) := propLogic2 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact283 h570
  exact h565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h571 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h564 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic146 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (T0Space (sp0)) fact269 fact278 fact284 h571
  exact h564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h574 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h573 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h574
  exact h573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(Subsingleton (sp0)) := by
  have h576 : (Subsingleton (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp0))
  have h575 : ¬(Subsingleton (sp0)) := propLogic4 (Finite (sp0)) (Subsingleton (sp0)) fact279 h576
  exact h575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h577 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h572 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact286 fact287 h577
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h579 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp6)))
  have h578 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) fact94 h579
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h581 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h580 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact276 h581
  exact h580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h583 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h582 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic75 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact272 fact284 h583
  exact h582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : CompactSpace (sp0) := by
  have h587 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp6)))
  have h586 : CompactSpace (sp0) := propLogic60 (CompactSpace (sp0)) (CompactSpace (sp6)) fact106 h587
  exact h586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(T2Space (sp0)) := by
  have h588 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h585 : ¬(T2Space (sp0)) := propLogic143 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact292 fact272 fact283 h588
  exact h585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h589 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h584 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact278 fact293 h589
  exact h584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h592 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h591 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic73 (TopologyByExample.PathPreconnectedSpace (sp0)) h592
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : PreconnectedSpace (sp0) := by
  have h593 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h590 : PreconnectedSpace (sp0) := propLogic1 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact295 h593
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h595 : (CompactSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4 h5
    let : CompactSpace (sp0) := h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h3
    let : TopologyByExample.TorsionHomeomorphismGroup (sp0) := h4
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := h5
    exact («conditional_rule.compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite» (X := X) : Finite (sp0))
  have h594 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic172 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (CompactSpace (sp0)) (Finite (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) fact292 fact269 fact270 fact289 fact279 h595
  exact h594
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared00.fact169, Shared00.fact165, Shared00.fact162, Shared00.fact153, Shared00.fact174, fact0, fact1, fact2, fact3, fact4, Shared00.fact166, fact5, fact6, fact7, fact9, fact10, Shared00.fact172, Shared00.fact171, Shared00.fact155, Shared00.fact161, Shared00.fact156, fact14, Shared00.fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared00.fact169) (dec_false Shared00.fact165) (dec_false Shared00.fact162) (dec_false Shared00.fact153) (dec_false Shared00.fact174) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared00.fact166) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_true Shared00.fact172) (dec_true Shared00.fact171) (dec_false Shared00.fact155) (dec_true Shared00.fact161) (dec_true Shared00.fact156) (dec_false fact14) (dec_false Shared00.fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared00.fact173, realises14⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared01.fact166, Shared01.fact158, Shared01.fact159, Shared01.fact148, Shared01.fact169, Shared01.fact151, fact15, fact16, fact17, fact18, Shared01.fact163, Shared01.fact165, Shared01.fact164, fact19, fact20, fact21, Shared01.fact153, Shared01.fact160, Shared01.fact150, Shared01.fact157, Shared01.fact161, Shared01.fact162, Shared01.fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared01.fact166) (dec_true Shared01.fact158) (dec_true Shared01.fact159) (dec_true Shared01.fact148) (dec_true Shared01.fact169) (dec_true Shared01.fact151) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true Shared01.fact163) (dec_false Shared01.fact165) (dec_false Shared01.fact164) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false Shared01.fact153) (dec_false Shared01.fact160) (dec_true Shared01.fact150) (dec_true Shared01.fact157) (dec_false Shared01.fact161) (dec_false Shared01.fact162) (dec_true Shared01.fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared01.fact152, realises45⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact22, fact25, fact26, fact27, fact28, fact29, fact30, fact33, fact37, fact39, fact40, fact41, fact42, fact43, fact44, fact46, fact32, fact47, fact48, fact35, fact49, fact38, fact50⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact22) (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact33) (dec_false fact37) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact46) (dec_false fact32) (dec_false fact47) (dec_true fact48) (dec_false fact35) (dec_false fact49) (dec_false fact38) (dec_true fact50)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact31, realises68⟩
-- 00110110011100001011000: incidence-abelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) := ⟨fact53, fact52, fact56, fact57, fact51, fact58, fact59, fact60, fact61, fact55, fact62, fact63, fact66, fact70, fact71, fact72, fact67, fact75, fact76, fact79, fact80, fact69, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) = (fun i ↦ (855660 : Nat).testBit i.val) :=
  Core.mk_realises 855660 (dec_false fact53) (dec_false fact52) (dec_true fact56) (dec_true fact57) (dec_false fact51) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_true fact55) (dec_true fact62) (dec_true fact63) (dec_false fact66) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact67) (dec_false fact75) (dec_true fact76) (dec_true fact79) (dec_false fact80) (dec_false fact69) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic), inferInstance, fact68, realises79⟩
-- 00111110011100001011000: incidence-abelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) := ⟨fact85, fact86, fact88, fact89, fact90, fact91, fact82, fact92, fact93, fact81, fact94, fact95, fact96, fact100, fact101, fact102, fact97, fact105, fact106, fact109, fact110, fact99, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) = (fun i ↦ (855676 : Nat).testBit i.val) :=
  Core.mk_realises 855676 (dec_false fact85) (dec_false fact86) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact82) (dec_false fact92) (dec_false fact93) (dec_true fact81) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact97) (dec_false fact105) (dec_true fact106) (dec_true fact109) (dec_false fact110) (dec_false fact99) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855676 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary), inferInstance, fact98, realises80⟩
-- 00111111011100001011000: incidence-boolean
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) := ⟨fact115, fact116, fact119, fact120, fact121, fact122, fact112, fact111, fact126, fact118, fact127, fact128, fact129, fact130, fact131, fact135, fact123, fact134, fact136, fact139, fact140, fact125, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean) = (fun i ↦ (855804 : Nat).testBit i.val) :=
  Core.mk_realises 855804 (dec_false fact115) (dec_false fact116) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_true fact122) (dec_true fact112) (dec_true fact111) (dec_false fact126) (dec_true fact118) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact135) (dec_true fact123) (dec_false fact134) (dec_true fact136) (dec_true fact139) (dec_false fact140) (dec_false fact125) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean), inferInstance, fact124, realises81⟩
-- 00000100001010100000000: sum(four-point-crown, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact141, fact142, fact143, fact144, fact145, fact149, fact150, fact153, fact156, fact158, fact159, fact160, fact161, fact162, fact164, fact166, fact152, fact167, fact168, fact154, fact169, fact157, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (21536 : Nat).testBit i.val) :=
  Core.mk_realises 21536 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact149) (dec_false fact150) (dec_false fact153) (dec_false fact156) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_true fact164) (dec_false fact166) (dec_false fact152) (dec_false fact167) (dec_false fact168) (dec_false fact154) (dec_false fact169) (dec_false fact157) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, fact151, realises148⟩
-- 00000100001010101000000: sum(cofinite-naturals, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact171, fact172, fact173, fact174, fact175, fact177, fact178, fact179, fact183, fact185, fact186, fact187, fact188, fact189, fact191, fact193, fact194, fact195, fact196, fact181, fact197, fact184, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (87072 : Nat).testBit i.val) :=
  Core.mk_realises 87072 (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact183) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_true fact191) (dec_false fact193) (dec_true fact194) (dec_false fact195) (dec_false fact196) (dec_false fact181) (dec_false fact197) (dec_false fact184) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, fact199, realises150⟩
-- 00100100001010000011000: closed-extension(incidence-nonabelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := ⟨fact200, fact201, fact202, fact203, fact204, fact205, fact211, fact216, fact217, fact220, fact221, fact210, fact218, fact222, fact227, fact230, fact215, fact229, fact228, fact232, fact233, fact226, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) = (fun i ↦ (791588 : Nat).testBit i.val) :=
  Core.mk_realises 791588 (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact211) (dec_false fact216) (dec_false fact217) (dec_false fact220) (dec_true fact221) (dec_false fact210) (dec_true fact218) (dec_false fact222) (dec_false fact227) (dec_false fact230) (dec_false fact215) (dec_false fact229) (dec_true fact228) (dec_true fact232) (dec_false fact233) (dec_false fact226) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791588 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)), inferInstance, fact212, realises168⟩
-- 00110100001010000011000: closed-extension(incidence-abelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) := ⟨fact234, fact235, fact236, fact237, fact238, fact239, fact245, fact246, fact247, fact251, fact252, fact244, fact248, fact253, fact257, fact261, fact262, fact260, fact259, fact264, fact265, fact256, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) = (fun i ↦ (791596 : Nat).testBit i.val) :=
  Core.mk_realises 791596 (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_true fact239) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact251) (dec_true fact252) (dec_false fact244) (dec_true fact248) (dec_false fact253) (dec_false fact257) (dec_false fact261) (dec_false fact262) (dec_false fact260) (dec_true fact259) (dec_true fact264) (dec_false fact265) (dec_false fact256) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791596 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)), inferInstance, fact258, realises175⟩
-- 00111100001010000011000: closed-extension(incidence-abelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) := ⟨fact266, fact267, fact268, fact269, fact270, fact271, fact277, fact281, fact285, fact288, fact289, fact276, fact286, fact290, fact291, fact294, fact280, fact293, fact292, fact296, fact297, fact284, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) = (fun i ↦ (791612 : Nat).testBit i.val) :=
  Core.mk_realises 791612 (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_false fact277) (dec_false fact281) (dec_false fact285) (dec_false fact288) (dec_true fact289) (dec_false fact276) (dec_true fact286) (dec_false fact290) (dec_false fact291) (dec_false fact294) (dec_false fact280) (dec_false fact293) (dec_true fact292) (dec_true fact296) (dec_false fact297) (dec_false fact284) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)), inferInstance, fact278, realises176⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
