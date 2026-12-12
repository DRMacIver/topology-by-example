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
  propLogic13 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic46 _ _ _ Shared03.fact187 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic29 _ _ _ Shared03.fact194 Shared03.fact202 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic132 _ _ _ _ _ Shared03.fact187 Shared03.fact196 fact8 fact1 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic13 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition12 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h19 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h19
private theorem fact13 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h20 : Nonempty (Set.Ico (0 : ℝ) 1) := condition12
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact14 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic45 _ _ _ fact6 fact13 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ Shared03.fact177 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact16 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ _ Shared03.fact164 Shared03.fact165 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact17 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact16 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic7 _ _ Shared03.fact177 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic62 _ _ _ Shared03.fact180 Shared03.fact177 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ _ Shared03.fact164 Shared03.fact172 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact22 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic80 _ _ _ Shared03.fact178 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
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
  propLogic170 _ _ _ _ _ Shared03.fact169 Shared00.fact183 Shared03.fact170 Shared00.fact169 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact26 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  have _h46 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h47 : Nonempty Unit := condition24
  propLogic170 _ _ _ _ _ Shared03.fact169 Shared00.fact183 Shared03.fact171 Shared00.fact166 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact27 : TopologyByExample.AbelianHomeomorphismGroup (sp8) :=
  have _h50 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h51 : Nonempty Unit := condition24
  propLogic98 _ _ _ _ _ Shared03.fact169 Shared00.fact183 Shared03.fact160 Shared00.fact158 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact28 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  have _h54 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h55 : Nonempty Unit := condition24
  propLogic170 _ _ _ _ _ Shared03.fact169 Shared00.fact183 Shared03.fact181 Shared00.fact182 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact29 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h58 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h59 : Nonempty Unit := condition24
  propLogic98 _ _ _ _ _ Shared03.fact169 Shared00.fact183 Shared03.fact163 Shared00.fact162 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact30 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h62 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h63 : Nonempty Unit := condition24
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 Shared00.fact183 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact31 : T0Space (sp8) :=
  propLogic89 _ _ _ Shared03.fact164 Shared00.fact179 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact32 : ¬(T1Space (sp8)) :=
  propLogic86 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact33 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ _ fact31 fact32 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty TopologyByExample.FourPointCrown := by
  have h73 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h73
private theorem fact35 : ¬(PreconnectedSpace (sp8)) :=
  have _h74 : Nonempty TopologyByExample.FourPointCrown := condition34
  have _h75 : Nonempty Unit := condition24
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact36 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic86 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact37 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic85 _ _ _ fact35 fact36 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact38 : ¬(DiscreteTopology (sp8)) :=
  propLogic86 _ _ _ Shared03.fact174 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact39 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic79 _ _ _ fact35 fact38 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact40 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic29 _ _ _ Shared03.fact175 Shared00.fact170 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact41 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic86 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact42 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h89 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h90 : Nonempty Unit := condition24
  propLogic100 _ _ _ _ Shared03.fact169 Shared00.fact183 Shared00.fact171 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact43 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact44 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic133 _ _ _ _ _ _ _ Shared03.fact180 Shared00.fact176 Shared03.fact179 Shared03.fact174 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact45 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic86 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact46 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic13 _ _ fact45 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact47 : ¬(T2Space (sp8)) :=
  propLogic86 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact48 : CompactSpace (sp8) :=
  propLogic89 _ _ _ Shared03.fact162 Shared00.fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact49 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic86 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact50 : Finite (sp8) :=
  propLogic89 _ _ _ Shared03.fact161 Shared00.fact168 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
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
  have h109 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) := propLogic13 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact51 h112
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
  have h108 : ¬(TopologyByExample.RigidSpace (sp7)) := propLogic7 (TopologyByExample.FiniteHomeomorphismGroup (sp7)) (TopologyByExample.RigidSpace (sp7)) fact52 h113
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
  have h114 : TopologyByExample.CountableHomeomorphismGroup (sp7) := propLogic28 (Countable (sp7)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact54 fact55 h117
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
  have h121 : TopologyByExample.HomogeneousSpace (sp7) := propLogic14 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact55 h122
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
  have h123 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact57 fact51 h124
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
  have h125 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp7)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) fact60 h126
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
  have h127 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) (TopologyByExample.HomogeneousSpace (sp7)) fact59 h128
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
  have h129 : TopologyByExample.OpenOrbitsSpace (sp7) := propLogic1 (TopologyByExample.HomogeneousSpace (sp7)) (TopologyByExample.OpenOrbitsSpace (sp7)) fact59 h130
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
  have h132 : ¬(Subsingleton (sp7)) := propLogic7 (Finite (sp7)) (Subsingleton (sp7)) fact64 h134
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
  have h131 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty (sp7)) (Subsingleton (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact55 fact65 h135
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
  have h137 : T0Space (sp7) := propLogic14 (T0Space (sp7)) (T1Space (sp7)) fact67 h139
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
  have h140 : ¬(DiscreteTopology (sp7)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (Finite (sp7)) fact57 fact64 h141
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
  have h136 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (DiscreteTopology (sp7)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) (T0Space (sp7)) fact57 fact68 fact69 h142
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
  have h143 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) := propLogic49 (Countable (sp7)) (TopologyByExample.CountableDenseHomogeneousSpace (sp7)) (DiscreteTopology (sp7)) fact54 fact69 h144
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
  have h145 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) (TopologyByExample.BihomogeneousSpace (sp7)) fact60 h146
  exact h145
private theorem fact73 : TopologicalSpace.NoetherianSpace (sp7) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : CompactSpace (sp7) := by
  have h150 : (TopologicalSpace.NoetherianSpace (sp7)) → (CompactSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp7) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp7))
  have h148 : CompactSpace (sp7) := propLogic14 (CompactSpace (sp7)) (TopologicalSpace.NoetherianSpace (sp7)) fact73 h150
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.ScatteredSpace (sp7)) := by
  have h152 : (TopologyByExample.ScatteredSpace (sp7)) → (T1Space (sp7)) → (TopologyByExample.AbelianHomeomorphismGroup (sp7)) → (Finite (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp7) := h1
    let : T1Space (sp7) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp7) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp7))
  have h151 : ¬(TopologyByExample.ScatteredSpace (sp7)) := propLogic171 (TopologyByExample.AbelianHomeomorphismGroup (sp7)) (Finite (sp7)) (TopologyByExample.ScatteredSpace (sp7)) (T1Space (sp7)) fact67 fact57 fact64 h152
  exact h151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(T2Space (sp7)) := by
  have h153 : (CompactSpace (sp7)) → (T2Space (sp7)) → (Countable (sp7)) → (TopologyByExample.ScatteredSpace (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2 h3
    let : CompactSpace (sp7) := h1
    let : T2Space (sp7) := h2
    let : Countable (sp7) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp7))
  have h147 : ¬(T2Space (sp7)) := propLogic147 (CompactSpace (sp7)) (Countable (sp7)) (TopologyByExample.ScatteredSpace (sp7)) (T2Space (sp7)) fact74 fact54 fact75 h153
  exact h147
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
  have h155 : TopologyByExample.StronglyConnectedSpace (sp7) := propLogic1 (PreirreducibleSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact77 h157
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
  have h154 : PreconnectedSpace (sp7) := propLogic14 (PreconnectedSpace (sp7)) (TopologyByExample.StronglyConnectedSpace (sp7)) fact78 h158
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
  have h159 : ¬(TopologicalSpace.MetrizableSpace (sp7)) := propLogic54 (CompactSpace (sp7)) (DiscreteTopology (sp7)) (TopologicalSpace.MetrizableSpace (sp7)) (TopologyByExample.UniquelyHomogeneousSpace (sp7)) fact74 fact55 fact69 h160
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
  have h162 : TopologyByExample.HomogeneousSpace (sp6) := propLogic14 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact81 h164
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
  have h165 : ¬(Subsingleton (sp6)) := propLogic7 (Finite (sp6)) (Subsingleton (sp6)) fact83 h167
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
  have h161 : ¬(TopologyByExample.RigidSpace (sp6)) := propLogic15 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.RigidSpace (sp6)) (Subsingleton (sp6)) fact82 fact84 h168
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
  have h169 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := propLogic34 (Finite (sp6)) (TopologyByExample.FiniteHomeomorphismGroup (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact82 fact83 h170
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
  have h171 : TopologyByExample.CountableHomeomorphismGroup (sp6) := propLogic28 (Countable (sp6)) (TopologyByExample.CountableHomeomorphismGroup (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact87 fact81 h173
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
  have h181 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp6)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) fact92 h182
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
  have h183 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact82 h184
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
  have h185 : TopologyByExample.OpenOrbitsSpace (sp6) := propLogic1 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.OpenOrbitsSpace (sp6)) fact82 h186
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
  have h187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) (Subsingleton (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact81 fact84 h188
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
  have h190 : T0Space (sp6) := propLogic14 (T0Space (sp6)) (T1Space (sp6)) fact97 h192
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
  have h193 : ¬(DiscreteTopology (sp6)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (DiscreteTopology (sp6)) (Finite (sp6)) fact89 fact83 h194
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
  have h189 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (DiscreteTopology (sp6)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) (T0Space (sp6)) fact89 fact98 fact99 h195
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
  have h196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := propLogic49 (Countable (sp6)) (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) (DiscreteTopology (sp6)) fact87 fact99 h197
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
  have h198 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) (TopologyByExample.BihomogeneousSpace (sp6)) fact92 h199
  exact h198
private theorem fact103 : TopologicalSpace.NoetherianSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : CompactSpace (sp6) := by
  have h203 : (TopologicalSpace.NoetherianSpace (sp6)) → (CompactSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp6) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp6))
  have h201 : CompactSpace (sp6) := propLogic14 (CompactSpace (sp6)) (TopologicalSpace.NoetherianSpace (sp6)) fact103 h203
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : ¬(TopologyByExample.ScatteredSpace (sp6)) := by
  have h205 : (TopologyByExample.ScatteredSpace (sp6)) → (T1Space (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace (sp6) := h1
    let : T1Space (sp6) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp6))
  have h204 : ¬(TopologyByExample.ScatteredSpace (sp6)) := propLogic171 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (Finite (sp6)) (TopologyByExample.ScatteredSpace (sp6)) (T1Space (sp6)) fact97 fact89 fact83 h205
  exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : ¬(T2Space (sp6)) := by
  have h206 : (CompactSpace (sp6)) → (T2Space (sp6)) → (Countable (sp6)) → (TopologyByExample.ScatteredSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : CompactSpace (sp6) := h1
    let : T2Space (sp6) := h2
    let : Countable (sp6) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp6))
  have h200 : ¬(T2Space (sp6)) := propLogic147 (CompactSpace (sp6)) (Countable (sp6)) (TopologyByExample.ScatteredSpace (sp6)) (T2Space (sp6)) fact104 fact87 fact105 h206
  exact h200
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
  have h208 : TopologyByExample.StronglyConnectedSpace (sp6) := propLogic1 (PreirreducibleSpace (sp6)) (TopologyByExample.StronglyConnectedSpace (sp6)) fact107 h210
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
  have h207 : PreconnectedSpace (sp6) := propLogic14 (PreconnectedSpace (sp6)) (TopologyByExample.StronglyConnectedSpace (sp6)) fact108 h211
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
  have h212 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := propLogic54 (CompactSpace (sp6)) (DiscreteTopology (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact104 fact81 fact99 h213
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
  have h215 : TopologyByExample.HomogeneousSpace (sp5) := propLogic1 (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact111 h218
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
  have h219 : ¬(Subsingleton (sp5)) := propLogic7 (Finite (sp5)) (Subsingleton (sp5)) fact113 h221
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
  have h214 : ¬(TopologyByExample.RigidSpace (sp5)) := propLogic15 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.RigidSpace (sp5)) (Subsingleton (sp5)) fact112 fact114 h222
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
  have h223 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) := propLogic34 (Finite (sp5)) (TopologyByExample.FiniteHomeomorphismGroup (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact112 fact113 h224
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
  have h225 : TopologyByExample.CountableHomeomorphismGroup (sp5) := propLogic28 (Countable (sp5)) (TopologyByExample.CountableHomeomorphismGroup (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact117 fact118 h228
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
  have h229 : TopologyByExample.AbelianHomeomorphismGroup (sp5) := propLogic38 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact118 fact111 h230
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
  have h231 : TopologyByExample.TorsionHomeomorphismGroup (sp5) := propLogic48 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.TorsionHomeomorphismGroup (sp5)) fact111 fact120 h232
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
  have h235 : T0Space (sp5) := propLogic14 (T0Space (sp5)) (T1Space (sp5)) fact123 h237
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
  have h238 : ¬(DiscreteTopology (sp5)) := propLogic53 (DiscreteTopology (sp5)) (Finite (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact118 fact113 h239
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
  have h234 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (DiscreteTopology (sp5)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) (T0Space (sp5)) fact120 fact124 fact125 h240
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
  have h241 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact112 h242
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
  have h243 : TopologyByExample.OpenOrbitsSpace (sp5) := propLogic1 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.OpenOrbitsSpace (sp5)) fact112 h244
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
  have h245 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty (sp5)) (Subsingleton (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact118 fact114 h246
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
  have h247 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (DiscreteTopology (sp5)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) (T0Space (sp5)) fact120 fact124 fact125 h248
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
  have h249 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := propLogic49 (Countable (sp5)) (TopologyByExample.CountableDenseHomogeneousSpace (sp5)) (DiscreteTopology (sp5)) fact117 fact125 h250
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
  have h253 : ¬(TopologyByExample.KCSpace (sp5)) := propLogic34 (Finite (sp5)) (TopologyByExample.KCSpace (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) fact132 fact113 h255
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
  have h252 : ¬(T2Space (sp5)) := propLogic7 (TopologyByExample.KCSpace (sp5)) (T2Space (sp5)) fact133 h256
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
  have h251 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) (T0Space (sp5)) (T2Space (sp5)) fact124 fact134 h257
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
  have h258 : CompactSpace (sp5) := propLogic14 (CompactSpace (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) fact132 h259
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
  have h261 : TopologyByExample.StronglyConnectedSpace (sp5) := propLogic1 (PreirreducibleSpace (sp5)) (TopologyByExample.StronglyConnectedSpace (sp5)) fact137 h263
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
  have h260 : PreconnectedSpace (sp5) := propLogic14 (PreconnectedSpace (sp5)) (TopologyByExample.StronglyConnectedSpace (sp5)) fact138 h264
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
  have h265 : ¬(TopologicalSpace.MetrizableSpace (sp5)) := propLogic54 (CompactSpace (sp5)) (DiscreteTopology (sp5)) (TopologicalSpace.MetrizableSpace (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact136 fact118 fact125 h266
  exact h265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact141 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h268 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp7)))
  have h267 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic31 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp7)) fact53 h268
  exact h267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h270 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp7)))
  have h269 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp7)) fact52 h270
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h272 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp7)))
  have h271 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic33 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp7)) fact56 h272
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h274 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp7)))
  have h273 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic33 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp7)) fact57 h274
  exact h273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h276 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp7)))
  have h275 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic31 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp7)) fact51 h276
  exact h275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h278 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp7)))
  have h277 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic33 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp7)) fact58 h278
  exact h277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : Countable (sp1) := by
  have h282 : ((Countable (sp1)) ↔ (Countable (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable (sp7)))
  have h281 : Countable (sp1) := propLogic33 (Countable (sp1)) (Countable (sp7)) fact54 h282
  exact h281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : BaireSpace (sp1) := by
  have h284 : (((BaireSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp1))))
  have h283 : BaireSpace (sp1) := propLogic26 (BaireSpace (sp1)) h284
  exact h283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(AlexandrovDiscrete (sp7)) := by
  have h287 : (AlexandrovDiscrete (sp7)) → (T1Space (sp7)) → (DiscreteTopology (sp7)) := by
    clear * -
    let X : Type _ := sp7
    intro h1 h2
    let : AlexandrovDiscrete (sp7) := h1
    let : T1Space (sp7) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp7))
  have h286 : ¬(AlexandrovDiscrete (sp7)) := propLogic53 (AlexandrovDiscrete (sp7)) (DiscreteTopology (sp7)) (T1Space (sp7)) fact67 fact69 h287
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(AlexandrovDiscrete (sp1)) := by
  have h288 : (((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp7)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp7))))
  have h285 : ¬(AlexandrovDiscrete (sp1)) := propLogic25 (AlexandrovDiscrete (sp1)) (AlexandrovDiscrete (sp7)) fact149 h288
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h289 : (Countable (sp1)) → (BaireSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (AlexandrovDiscrete (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp1))
  have h280 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic172 (AlexandrovDiscrete (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact147 fact148 fact150 h289
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h290 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h279 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact151 h290
  exact h279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h292 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h291 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact144 fact145 h292
  exact h291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h294 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h293 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact153 h294
  exact h293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h297 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h296 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h297
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(Finite (sp1)) := by
  have h300 : ((Finite (sp1)) ↔ (Finite (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite (sp7)))
  have h299 : ¬(Finite (sp1)) := propLogic31 (Finite (sp1)) (Finite (sp7)) fact64 h300
  exact h299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(Subsingleton (sp1)) := by
  have h301 : (Subsingleton (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp1))
  have h298 : ¬(Subsingleton (sp1)) := propLogic7 (Finite (sp1)) (Subsingleton (sp1)) fact156 h301
  exact h298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h302 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h295 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact155 fact157 h302
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h304 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp7)))
  have h303 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp7)) fact62 h304
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h306 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h305 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact151 h306
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h310 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp7)))
  have h309 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic31 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace (sp7)) fact75 h310
  exact h309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(DiscreteTopology (sp1)) := by
  have h311 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h308 : ¬(DiscreteTopology (sp1)) := propLogic13 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact161 h311
  exact h308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h312 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h307 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic49 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact147 fact162 h312
  exact h307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : T0Space (sp1) := by
  have h315 : ((T0Space (sp1)) ↔ (T0Space (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space (sp7)))
  have h314 : T0Space (sp1) := propLogic33 (T0Space (sp1)) (T0Space (sp7)) fact68 h315
  exact h314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : CompactSpace (sp1) := by
  have h318 : ((CompactSpace (sp1)) ↔ (CompactSpace (sp7))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp1)) ↔ (CompactSpace (sp7)))
  have h317 : CompactSpace (sp1) := propLogic33 (CompactSpace (sp1)) (CompactSpace (sp7)) fact74 h318
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(T2Space (sp1)) := by
  have h319 : (CompactSpace (sp1)) → (T2Space (sp1)) → (Countable (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T2Space (sp1) := h2
    let : Countable (sp1) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h316 : ¬(T2Space (sp1)) := propLogic147 (CompactSpace (sp1)) (Countable (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T2Space (sp1)) fact165 fact147 fact161 h319
  exact h316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h320 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h313 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact164 fact166 h320
  exact h313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact168 : ¬(T1Space (sp1)) := by
  have h322 : (Countable (sp1)) → (BaireSpace (sp1)) → (T1Space (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3 h4
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : T1Space (sp1) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp1))
  have h321 : ¬(T1Space (sp1)) := propLogic173 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (Finite (sp1)) (T1Space (sp1)) fact147 fact148 fact144 fact156 h322
  exact h321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : TopologyByExample.PathPreconnectedSpace (sp1) := by
  have h325 : (((TopologyByExample.PathPreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp7
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp1))))
  have h324 : TopologyByExample.PathPreconnectedSpace (sp1) := propLogic26 (TopologyByExample.PathPreconnectedSpace (sp1)) h325
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : PreconnectedSpace (sp1) := by
  have h326 : (TopologyByExample.PathPreconnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h323 : PreconnectedSpace (sp1) := propLogic14 (PreconnectedSpace (sp1)) (TopologyByExample.PathPreconnectedSpace (sp1)) fact169 h326
  exact h323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h328 : (TopologicalSpace.MetrizableSpace (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp1))
  have h327 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic13 (TopologicalSpace.MetrizableSpace (sp1)) (T2Space (sp1)) fact166 h328
  exact h327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h330 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp6)))
  have h329 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic31 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp6)) fact85 h330
  exact h329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h332 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp6)))
  have h331 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp6)) fact86 h332
  exact h331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h334 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp6)))
  have h333 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic33 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp6)) fact88 h334
  exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h336 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp6)))
  have h335 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic33 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp6)) fact89 h336
  exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h338 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp6)))
  have h337 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic33 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) fact90 h338
  exact h337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact177 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h340 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp6)))
  have h339 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic33 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp6)) fact91 h340
  exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : Countable (sp0) := by
  have h344 : ((Countable (sp0)) ↔ (Countable (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp6)))
  have h343 : Countable (sp0) := propLogic33 (Countable (sp0)) (Countable (sp6)) fact87 h344
  exact h343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : BaireSpace (sp0) := by
  have h346 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h345 : BaireSpace (sp0) := propLogic26 (BaireSpace (sp0)) h346
  exact h345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(AlexandrovDiscrete (sp6)) := by
  have h349 : (AlexandrovDiscrete (sp6)) → (T1Space (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : AlexandrovDiscrete (sp6) := h1
    let : T1Space (sp6) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h348 : ¬(AlexandrovDiscrete (sp6)) := propLogic53 (AlexandrovDiscrete (sp6)) (DiscreteTopology (sp6)) (T1Space (sp6)) fact97 fact99 h349
  exact h348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact181 : ¬(AlexandrovDiscrete (sp0)) := by
  have h350 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp6)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp6))))
  have h347 : ¬(AlexandrovDiscrete (sp0)) := propLogic25 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp6)) fact180 h350
  exact h347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact182 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h351 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h342 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic172 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact178 fact179 fact181 h351
  exact h342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h352 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h341 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact182 h352
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact184 : T0Space (sp0) := by
  have h355 : ((T0Space (sp0)) ↔ (T0Space (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp6)))
  have h354 : T0Space (sp0) := propLogic33 (T0Space (sp0)) (T0Space (sp6)) fact98 h355
  exact h354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact185 : ¬(Finite (sp0)) := by
  have h358 : ((Finite (sp0)) ↔ (Finite (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp6)))
  have h357 : ¬(Finite (sp0)) := propLogic31 (Finite (sp0)) (Finite (sp6)) fact83 h358
  exact h357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact186 : ¬(T1Space (sp0)) := by
  have h359 : (Countable (sp0)) → (BaireSpace (sp0)) → (T1Space (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : T1Space (sp0) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp0))
  have h356 : ¬(T1Space (sp0)) := propLogic173 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (T1Space (sp0)) fact178 fact179 fact175 fact185 h359
  exact h356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact187 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h360 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h353 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact184 fact186 h360
  exact h353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h364 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp6)))
  have h363 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic31 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp6)) fact105 h364
  exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact189 : ¬(DiscreteTopology (sp0)) := by
  have h365 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h362 : ¬(DiscreteTopology (sp0)) := propLogic13 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact188 h365
  exact h362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact190 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h366 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h361 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic149 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (T0Space (sp0)) fact175 fact184 fact189 h366
  exact h361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h369 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h368 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h369
  exact h368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact192 : ¬(Subsingleton (sp0)) := by
  have h371 : (Subsingleton (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp0))
  have h370 : ¬(Subsingleton (sp0)) := propLogic7 (Finite (sp0)) (Subsingleton (sp0)) fact185 h371
  exact h370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h372 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h367 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact191 fact192 h372
  exact h367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h374 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp6)))
  have h373 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) fact94 h374
  exact h373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact195 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h376 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h375 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact182 h376
  exact h375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h378 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h377 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic49 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact178 fact189 h378
  exact h377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : CompactSpace (sp0) := by
  have h382 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp6)))
  have h381 : CompactSpace (sp0) := propLogic33 (CompactSpace (sp0)) (CompactSpace (sp6)) fact104 h382
  exact h381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : ¬(T2Space (sp0)) := by
  have h383 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h380 : ¬(T2Space (sp0)) := propLogic147 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact197 fact178 fact188 h383
  exact h380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h384 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h379 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact184 fact198 h384
  exact h379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h387 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h386 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic26 (TopologyByExample.PathPreconnectedSpace (sp0)) h387
  exact h386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : PreconnectedSpace (sp0) := by
  have h388 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h385 : PreconnectedSpace (sp0) := propLogic14 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact200 h388
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h390 : (CompactSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4 h5
    let : CompactSpace (sp0) := h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h3
    let : TopologyByExample.TorsionHomeomorphismGroup (sp0) := h4
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := h5
    exact («conditional_rule.compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite» (X := X) : Finite (sp0))
  have h389 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic174 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (CompactSpace (sp0)) (Finite (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) fact197 fact175 fact176 fact194 fact185 h390
  exact h389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h392 : ((TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp2)) ↔ (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h391 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic31 (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact202 h392
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h394 : ((TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp2)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h393 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact199 h394
  exact h393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.CountableHomeomorphismGroup (sp2) := by
  have h396 : ((TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp2)) ↔ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h395 : TopologyByExample.CountableHomeomorphismGroup (sp2) := propLogic33 (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact195 h396
  exact h395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
  have h398 : ((TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp2)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h397 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := propLogic31 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact189 h398
  exact h397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
  have h400 : ((TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp2)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h399 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := propLogic31 (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact198 h400
  exact h399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : TopologyByExample.CompactOpenHomeoGroup (sp2) := by
  have h402 : ((TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp2)) ↔ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h401 : TopologyByExample.CompactOpenHomeoGroup (sp2) := propLogic33 (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact192 h402
  exact h401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : Countable (sp2) := by
  have h406 : ((Countable (sp2)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp2)) ↔ (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h405 : Countable (sp2) := propLogic33 (Countable (sp2)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact193 h406
  exact h405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : BaireSpace (sp2) := by
  have h408 : (((BaireSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp2))))
  have h407 : BaireSpace (sp2) := propLogic26 (BaireSpace (sp2)) h408
  exact h407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
  have h411 : (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    intro h1 h2
    let : AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))
  have h410 : ¬(AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := propLogic53 (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact203 Shared01.fact196 h411
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(AlexandrovDiscrete (sp2)) := by
  have h412 : (((AlexandrovDiscrete (sp2)) → (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp2)) → (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))))
  have h409 : ¬(AlexandrovDiscrete (sp2)) := propLogic25 (AlexandrovDiscrete (sp2)) (AlexandrovDiscrete (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) fact211 h412
  exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := by
  have h413 : (Countable (sp2)) → (BaireSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) → (AlexandrovDiscrete (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : Countable (sp2) := h1
    let : BaireSpace (sp2) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp2) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp2))
  have h404 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) := propLogic172 (AlexandrovDiscrete (sp2)) (BaireSpace (sp2)) (Countable (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact209 fact210 fact212 h413
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := by
  have h414 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h403 : ¬(TopologyByExample.HomogeneousSpace (sp2)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.OpenOrbitsSpace (sp2)) fact213 h414
  exact h403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : T0Space (sp2) := by
  have h417 : ((T0Space (sp2)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp2)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h416 : T0Space (sp2) := propLogic33 (T0Space (sp2)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact204 h417
  exact h416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : TopologicalSpace.NoetherianSpace (sp2) := by
  have h420 : ((TopologicalSpace.NoetherianSpace (sp2)) ↔ (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (sp2)) ↔ (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h419 : TopologicalSpace.NoetherianSpace (sp2) := propLogic33 (TopologicalSpace.NoetherianSpace (sp2)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact190 h420
  exact h419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact217 : ¬(Finite (sp2)) := by
  have h422 : ((Finite (sp2)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp2)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h421 : ¬(Finite (sp2)) := propLogic31 (Finite (sp2)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact197 h422
  exact h421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(T1Space (sp2)) := by
  have h423 : (Countable (sp2)) → (T1Space (sp2)) → (TopologicalSpace.NoetherianSpace (sp2)) → (BaireSpace (sp2)) → (Finite (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3 h4
    let : Countable (sp2) := h1
    let : T1Space (sp2) := h2
    let : TopologicalSpace.NoetherianSpace (sp2) := h3
    let : BaireSpace (sp2) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (sp2))
  have h418 : ¬(T1Space (sp2)) := propLogic175 (BaireSpace (sp2)) (Countable (sp2)) (Finite (sp2)) (TopologicalSpace.NoetherianSpace (sp2)) (T1Space (sp2)) fact209 fact216 fact210 fact217 h423
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h424 : (T0Space (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) → (T1Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.BihomogeneousSpace (sp2) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp2))
  have h415 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp2)) (T0Space (sp2)) (T1Space (sp2)) fact215 fact218 h424
  exact h415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h426 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h425 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact219 h426
  exact h425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := by
  have h429 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2))))
  have h428 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) h429
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : ¬(Subsingleton (sp2)) := by
  have h431 : (Subsingleton (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : Subsingleton (sp2) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp2))
  have h430 : ¬(Subsingleton (sp2)) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (Subsingleton (sp2)) fact206 h431
  exact h430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := by
  have h432 : (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp2) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h427 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (Subsingleton (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact221 fact222 h432
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact224 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h434 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h433 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact201 h434
  exact h433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact225 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h436 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h435 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) fact213 h436
  exact h435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact226 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
  have h442 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    intro h1 h2 h3 h4
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h3
    let : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))
  have h441 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := propLogic51 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact193 Shared01.fact203 Shared01.fact190 Shared01.fact197 h442
  exact h441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact227 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
  have h443 : (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    intro h1
    let : TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := h1
    exact («conditional_rule.scattered-implies-baire» (X := X) : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))
  have h440 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) := propLogic7 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) fact226 h443
  exact h440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact228 : ¬(TopologyByExample.ScatteredSpace (sp2)) := by
  have h444 : ((TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp2)) ↔ (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h439 : ¬(TopologyByExample.ScatteredSpace (sp2)) := propLogic31 (TopologyByExample.ScatteredSpace (sp2)) (TopologyByExample.ScatteredSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) fact227 h444
  exact h439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact229 : ¬(DiscreteTopology (sp2)) := by
  have h445 : (DiscreteTopology (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : DiscreteTopology (sp2) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h438 : ¬(DiscreteTopology (sp2)) := propLogic13 (DiscreteTopology (sp2)) (TopologyByExample.ScatteredSpace (sp2)) fact228 h445
  exact h438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact230 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h446 : (Countable (sp2)) → (¬(DiscreteTopology (sp2))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)))
  have h437 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic49 (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology (sp2)) fact209 fact229 h446
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact231 : CompactSpace (sp2) := by
  have h450 : ((CompactSpace (sp2)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp2)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))
  have h449 : CompactSpace (sp2) := propLogic33 (CompactSpace (sp2)) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) Shared01.fact191 h450
  exact h449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact232 : ¬(T2Space (sp2)) := by
  have h451 : (CompactSpace (sp2)) → (T2Space (sp2)) → (Countable (sp2)) → (TopologyByExample.ScatteredSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : CompactSpace (sp2) := h1
    let : T2Space (sp2) := h2
    let : Countable (sp2) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp2))
  have h448 : ¬(T2Space (sp2)) := propLogic147 (CompactSpace (sp2)) (Countable (sp2)) (TopologyByExample.ScatteredSpace (sp2)) (T2Space (sp2)) fact231 fact209 fact228 h451
  exact h448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact233 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h452 : (T0Space (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp2))
  have h447 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (T0Space (sp2)) (T2Space (sp2)) fact215 fact232 h452
  exact h447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact234 : TopologyByExample.PathPreconnectedSpace (sp2) := by
  have h455 : (((TopologyByExample.PathPreconnectedSpace (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp2))))
  have h454 : TopologyByExample.PathPreconnectedSpace (sp2) := propLogic26 (TopologyByExample.PathPreconnectedSpace (sp2)) h455
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact235 : PreconnectedSpace (sp2) := by
  have h456 : (TopologyByExample.PathPreconnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp2) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h453 : PreconnectedSpace (sp2) := propLogic14 (PreconnectedSpace (sp2)) (TopologyByExample.PathPreconnectedSpace (sp2)) fact234 h456
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact236 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h458 : (TopologicalSpace.MetrizableSpace (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp2) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp2))
  have h457 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic13 (TopologicalSpace.MetrizableSpace (sp2)) (T2Space (sp2)) fact232 h458
  exact h457
private theorem fact237 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact238 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact239 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact240 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact241 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact242 : TotallySeparatedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic19 _ _ _ Shared02.fact99 Shared02.fact103 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact243 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic14 _ _ fact242 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition244 : Nontrivial (CofiniteTopology ℕ) := by
  have h475 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h475
  have h474 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h475
    exact (inferInstance))
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := by
  have h477 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (inferInstance))
  exact h477
private theorem fact246 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h476 : Nontrivial (CofiniteTopology ℕ) := condition244
  have _h478 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic98 _ _ _ _ _ Shared01.fact112 fact243 Shared01.fact105 Shared02.fact111 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact247 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h481 : Nontrivial (CofiniteTopology ℕ) := condition244
  have _h482 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact243 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact248 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact247 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition249 : Nonempty (CofiniteTopology ℕ) := by
  have h489 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h489
  have h488 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h489
    exact (inferInstance))
  exact h488
private theorem fact250 : ¬(PreconnectedSpace (sp4)) :=
  have _h490 : Nonempty (CofiniteTopology ℕ) := condition249
  have _h491 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact251 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact252 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact250 fact251 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact253 : ¬(DiscreteTopology (sp4)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact254 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact250 fact253 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact255 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic29 _ _ _ Shared01.fact117 Shared02.fact113 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact256 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic84 _ _ _ Shared02.fact122 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact257 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h505 : Nontrivial (CofiniteTopology ℕ) := condition244
  have _h506 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic100 _ _ _ _ Shared01.fact112 fact243 Shared02.fact118 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact258 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact259 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic84 _ _ _ Shared02.fact120 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact260 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ fact259 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact261 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact262 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact261 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact263 : T1Space (sp4) :=
  propLogic89 _ _ _ Shared01.fact99 Shared02.fact104 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact264 : ¬(T2Space (sp4)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact265 : ¬(CompactSpace (sp4)) :=
  propLogic84 _ _ _ Shared02.fact110 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact266 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact267 : ¬(Finite (sp4)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact268 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared01.fact100 Shared02.fact103 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact269 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic102 _ _ _ Shared02.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact270 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact117 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact271 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact114 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact272 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact107 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact273 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic102 _ _ _ Shared02.fact124 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact274 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h541 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h542 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic103 _ _ _ _ _ Shared03.fact169 fact243 Shared03.fact163 Shared02.fact111 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact275 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h545 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h546 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 fact243 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact276 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact164 Shared02.fact103 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact277 : ¬(T1Space (sp3)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact278 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ fact276 fact277 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact279 : ¬(PreconnectedSpace (sp3)) :=
  have _h556 : Nonempty TopologyByExample.FourPointCrown := condition34
  have _h557 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact280 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact281 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact279 fact280 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact282 : ¬(DiscreteTopology (sp3)) :=
  propLogic105 _ _ _ Shared02.fact116 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact283 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact279 fact282 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact284 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic38 _ _ _ Shared03.fact175 Shared02.fact113 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact285 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact122 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact286 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h571 : Nontrivial TopologyByExample.FourPointCrown := condition23
  have _h572 : Nonempty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) := condition245
  propLogic100 _ _ _ _ Shared03.fact169 fact243 Shared02.fact118 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact287 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact288 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact120 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact289 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ fact288 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact290 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact291 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact290 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact292 : ¬(T2Space (sp3)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact293 : ¬(CompactSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact110 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact294 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic105 _ _ _ Shared02.fact121 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
private theorem fact295 : ¬(Finite (sp3)) :=
  propLogic105 _ _ _ Shared02.fact106 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared03.fact195, Shared03.fact191, Shared03.fact188, Shared03.fact183, Shared03.fact201, fact0, fact1, fact2, fact3, fact4, Shared03.fact192, fact5, fact6, fact7, fact9, fact10, Shared03.fact199, Shared03.fact198, Shared03.fact185, Shared03.fact187, Shared03.fact193, fact14, Shared03.fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared03.fact195) (dec_false Shared03.fact191) (dec_false Shared03.fact188) (dec_false Shared03.fact183) (dec_false Shared03.fact201) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared03.fact192) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_true Shared03.fact199) (dec_true Shared03.fact198) (dec_false Shared03.fact185) (dec_true Shared03.fact187) (dec_true Shared03.fact193) (dec_false fact14) (dec_false Shared03.fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared03.fact200, realises14⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared03.fact178, Shared03.fact170, Shared03.fact171, Shared03.fact160, Shared03.fact181, Shared03.fact163, fact15, fact16, fact17, fact18, Shared03.fact175, Shared03.fact177, Shared03.fact176, fact19, fact20, fact21, Shared03.fact165, Shared03.fact172, Shared03.fact162, Shared03.fact169, Shared03.fact173, Shared03.fact174, Shared03.fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared03.fact178) (dec_true Shared03.fact170) (dec_true Shared03.fact171) (dec_true Shared03.fact160) (dec_true Shared03.fact181) (dec_true Shared03.fact163) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true Shared03.fact175) (dec_false Shared03.fact177) (dec_false Shared03.fact176) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false Shared03.fact165) (dec_false Shared03.fact172) (dec_true Shared03.fact162) (dec_true Shared03.fact169) (dec_false Shared03.fact173) (dec_false Shared03.fact174) (dec_true Shared03.fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared03.fact164, realises45⟩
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
theorem witness79 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) := ⟨fact53, fact52, fact56, fact57, fact51, fact58, fact59, fact60, fact61, fact55, fact62, fact63, fact66, fact70, fact71, fact72, fact67, fact76, fact74, fact79, fact80, fact69, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) = (fun i ↦ (855660 : Nat).testBit i.val) :=
  Core.mk_realises 855660 (dec_false fact53) (dec_false fact52) (dec_true fact56) (dec_true fact57) (dec_false fact51) (dec_true fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61) (dec_true fact55) (dec_true fact62) (dec_true fact63) (dec_false fact66) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact67) (dec_false fact76) (dec_true fact74) (dec_true fact79) (dec_false fact80) (dec_false fact69) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic), inferInstance, fact68, realises79⟩
-- 00111110011100001011000: incidence-abelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) := ⟨fact85, fact86, fact88, fact89, fact90, fact91, fact82, fact92, fact93, fact81, fact94, fact95, fact96, fact100, fact101, fact102, fact97, fact106, fact104, fact109, fact110, fact99, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) = (fun i ↦ (855676 : Nat).testBit i.val) :=
  Core.mk_realises 855676 (dec_false fact85) (dec_false fact86) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact82) (dec_false fact92) (dec_false fact93) (dec_true fact81) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact97) (dec_false fact106) (dec_true fact104) (dec_true fact109) (dec_false fact110) (dec_false fact99) (dec_false fact83)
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
-- 00110100001010000011000: closed-extension(incidence-abelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) := ⟨fact141, fact142, fact143, fact144, fact145, fact146, fact152, fact153, fact154, fact158, fact159, fact151, fact155, fact160, fact163, fact167, fact168, fact166, fact165, fact170, fact171, fact162, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) = (fun i ↦ (791596 : Nat).testBit i.val) :=
  Core.mk_realises 791596 (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_true fact144) (dec_false fact145) (dec_true fact146) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact158) (dec_true fact159) (dec_false fact151) (dec_true fact155) (dec_false fact160) (dec_false fact163) (dec_false fact167) (dec_false fact168) (dec_false fact166) (dec_true fact165) (dec_true fact170) (dec_false fact171) (dec_false fact162) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791596 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)), inferInstance, fact164, realises93⟩
-- 00111100001010000011000: closed-extension(incidence-abelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) := ⟨fact172, fact173, fact174, fact175, fact176, fact177, fact183, fact187, fact190, fact193, fact194, fact182, fact191, fact195, fact196, fact199, fact186, fact198, fact197, fact201, fact202, fact189, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) = (fun i ↦ (791612 : Nat).testBit i.val) :=
  Core.mk_realises 791612 (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_true fact176) (dec_true fact177) (dec_false fact183) (dec_false fact187) (dec_false fact190) (dec_false fact193) (dec_true fact194) (dec_false fact182) (dec_true fact191) (dec_false fact195) (dec_false fact196) (dec_false fact199) (dec_false fact186) (dec_false fact198) (dec_true fact197) (dec_true fact201) (dec_false fact202) (dec_false fact189) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)), inferInstance, fact184, realises94⟩
-- 00100100001010000011000: closed-extension(incidence-nonabelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact214, fact219, fact220, fact223, fact224, fact213, fact221, fact225, fact230, fact233, fact218, fact232, fact231, fact235, fact236, fact229, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)) = (fun i ↦ (791588 : Nat).testBit i.val) :=
  Core.mk_realises 791588 (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact214) (dec_false fact219) (dec_false fact220) (dec_false fact223) (dec_true fact224) (dec_false fact213) (dec_true fact221) (dec_false fact225) (dec_false fact230) (dec_false fact233) (dec_false fact218) (dec_false fact232) (dec_true fact231) (dec_true fact235) (dec_false fact236) (dec_false fact229) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791588 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed)), inferInstance, fact215, realises95⟩
-- 00000100001010101000000: sum(cofinite-naturals, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact237, fact238, fact239, fact240, fact241, fact246, fact247, fact248, fact252, fact254, fact255, fact256, fact257, fact258, fact260, fact262, fact263, fact264, fact265, fact250, fact266, fact253, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (87072 : Nat).testBit i.val) :=
  Core.mk_realises 87072 (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact252) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_true fact260) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact250) (dec_false fact266) (dec_false fact253) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, fact268, realises142⟩
-- 00000100001010100000000: sum(four-point-crown, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact278, fact281, fact283, fact284, fact285, fact286, fact287, fact289, fact291, fact277, fact292, fact293, fact279, fact294, fact282, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (21536 : Nat).testBit i.val) :=
  Core.mk_realises 21536 (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact278) (dec_false fact281) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_true fact289) (dec_false fact291) (dec_false fact277) (dec_false fact292) (dec_false fact293) (dec_false fact279) (dec_false fact294) (dec_false fact282) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, fact276, realises167⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
