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
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.MiscMoreOrder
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
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)
private noncomputable abbrev sp3 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)
private noncomputable abbrev sp4 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean
private noncomputable abbrev sp5 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary
private noncomputable abbrev sp6 := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic
private noncomputable abbrev sp7 := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
private noncomputable abbrev sp8 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp9 := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private noncomputable abbrev sp10 := (TopologyByExample.FourPointCrown) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic72 _ _ _ Shared01.fact177 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ Shared01.fact186 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact9 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic133 _ _ _ _ _ _ Shared01.fact175 fact8 Shared01.fact177 Shared01.fact184 fact2 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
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
  propLogic28 _ _ _ fact6 fact13 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic17 _ _ _ Shared03.fact147 Shared03.fact139 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact16 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ _ Shared03.fact129 Shared03.fact130 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact17 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic4 _ _ fact16 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact19 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic30 _ _ _ Shared03.fact135 Shared03.fact139 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ _ Shared03.fact129 Shared03.fact143 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact21 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic93 _ _ _ Shared03.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition22 : Nontrivial TopologyByExample.FourPointCrown := by
  have h38 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition23 : Nonempty Unit := by
  have h40 : Nonempty Unit := inferInstance
  exact h40
private theorem fact24 : TopologyByExample.FiniteHomeomorphismGroup (sp9) :=
  have _h39 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h41 : Nonempty Unit := condition23
  propLogic178 _ _ _ _ _ Shared03.fact134 Shared01.fact217 Shared03.fact140 Shared01.fact203 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact25 : TopologyByExample.CountableHomeomorphismGroup (sp9) :=
  have _h44 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h45 : Nonempty Unit := condition23
  propLogic178 _ _ _ _ _ Shared03.fact134 Shared01.fact217 Shared03.fact137 Shared01.fact200 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact26 : TopologyByExample.AbelianHomeomorphismGroup (sp9) :=
  have _h48 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h49 : Nonempty Unit := condition23
  propLogic82 _ _ _ _ _ Shared03.fact134 Shared01.fact217 Shared03.fact125 Shared01.fact192 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact27 : TopologyByExample.TorsionHomeomorphismGroup (sp9) :=
  have _h52 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h53 : Nonempty Unit := condition23
  propLogic178 _ _ _ _ _ Shared03.fact134 Shared01.fact217 Shared03.fact150 Shared01.fact216 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact28 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h56 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h57 : Nonempty Unit := condition23
  propLogic82 _ _ _ _ _ Shared03.fact134 Shared01.fact217 Shared03.fact128 Shared01.fact196 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact29 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h60 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h61 : Nonempty Unit := condition23
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 Shared01.fact217 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact30 : T0Space (sp9) :=
  propLogic85 _ _ _ Shared03.fact129 Shared01.fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact31 : ¬(T1Space (sp9)) :=
  propLogic89 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact32 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic13 _ _ _ fact30 fact31 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.FourPointCrown := by
  have h71 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h71
private theorem fact34 : ¬(PreconnectedSpace (sp9)) :=
  have _h72 : Nonempty TopologyByExample.FourPointCrown := condition33
  have _h73 : Nonempty Unit := condition23
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact35 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact36 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact34 fact35 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact37 : ¬(DiscreteTopology (sp9)) :=
  propLogic89 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact38 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic91 _ _ _ fact34 fact37 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact39 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact141 Shared01.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact40 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact145 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact41 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h87 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h88 : Nonempty Unit := condition23
  propLogic92 _ _ _ _ Shared03.fact134 Shared01.fact217 Shared01.fact205 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact42 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact149 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact43 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic143 _ _ _ _ _ _ _ Shared03.fact148 Shared01.fact210 Shared03.fact147 Shared03.fact139 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact44 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact45 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact46 : ¬(T2Space (sp9)) :=
  propLogic89 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact47 : CompactSpace (sp9) :=
  propLogic85 _ _ _ Shared03.fact127 Shared01.fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact48 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic89 _ _ _ Shared03.fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact49 : Finite (sp9) :=
  propLogic85 _ _ _ Shared03.fact126 Shared01.fact202 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact50 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  have h109 : ∃ g : TopologyByExample.Spaces.Incidence.cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := TopologyByExample.Spaces.Incidence.cyclic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_nontorsion := h109
    exact (TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact51 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := by
  have h110 : (TopologyByExample.FiniteHomeomorphismGroup (sp6)) → (TopologyByExample.TorsionHomeomorphismGroup (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp6) := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp6))
  have h107 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) := propLogic2 (TopologyByExample.FiniteHomeomorphismGroup (sp6)) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) fact50 h110
  exact h107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact52 : ¬(TopologyByExample.RigidSpace (sp6)) := by
  have h111 : (TopologyByExample.RigidSpace (sp6)) → (TopologyByExample.FiniteHomeomorphismGroup (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.RigidSpace (sp6) := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup (sp6))
  have h106 : ¬(TopologyByExample.RigidSpace (sp6)) := propLogic4 (TopologyByExample.FiniteHomeomorphismGroup (sp6)) (TopologyByExample.RigidSpace (sp6)) fact51 h111
  exact h106
private theorem fact53 : Countable (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
private theorem fact54 : TopologyByExample.UniquelyHomogeneousSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55 : TopologyByExample.CountableHomeomorphismGroup (sp6) := by
  have h115 : (Countable (sp6)) → (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (TopologyByExample.CountableHomeomorphismGroup (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : Countable (sp6) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp6))
  have h112 : TopologyByExample.CountableHomeomorphismGroup (sp6) := propLogic9 (Countable (sp6)) (TopologyByExample.CountableHomeomorphismGroup (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact53 fact54 h115
  exact h112
private theorem fact56 : TopologyByExample.AbelianHomeomorphismGroup (sp6) :=
  have h117 : ∀ a b : TopologyByExample.Spaces.Incidence.cyclic.G, a * b = b * a := TopologyByExample.Spaces.Incidence.cyclic_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    let h_abelian := h117
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact57 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : TopologyByExample.HomogeneousSpace (sp6) := by
  have h120 : (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (TopologyByExample.HomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp6))
  have h119 : TopologyByExample.HomogeneousSpace (sp6) := propLogic1 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact54 h120
  exact h119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) := by
  have h122 : (TopologyByExample.BihomogeneousSpace (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (TopologyByExample.TorsionHomeomorphismGroup (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp6) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp6))
  have h121 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (TopologyByExample.BihomogeneousSpace (sp6)) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) fact56 fact50 h122
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := by
  have h124 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) → (TopologyByExample.BihomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp6) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp6))
  have h123 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp6)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) fact59 h124
  exact h123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) := by
  have h126 : (TopologyByExample.HomogeneousSpace (sp6)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp6) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp6))
  have h125 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) (TopologyByExample.HomogeneousSpace (sp6)) fact58 h126
  exact h125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : TopologyByExample.OpenOrbitsSpace (sp6) := by
  have h128 : (TopologyByExample.HomogeneousSpace (sp6)) → (TopologyByExample.OpenOrbitsSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp6) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp6))
  have h127 : TopologyByExample.OpenOrbitsSpace (sp6) := propLogic0 (TopologyByExample.HomogeneousSpace (sp6)) (TopologyByExample.OpenOrbitsSpace (sp6)) fact58 h128
  exact h127
private theorem fact63 : ¬(Finite (sp6)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(Subsingleton (sp6)) := by
  have h132 : (Subsingleton (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : Subsingleton (sp6) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp6))
  have h130 : ¬(Subsingleton (sp6)) := propLogic4 (Finite (sp6)) (Subsingleton (sp6)) fact63 h132
  exact h130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact65 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := by
  have h133 : (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) → (Subsingleton (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp6) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp6))
  have h129 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty (sp6)) (Subsingleton (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact54 fact64 h133
  exact h129
private theorem fact66 : T1Space (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : T0Space (sp6) := by
  have h137 : (T1Space (sp6)) → (T0Space (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : T1Space (sp6) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp6))
  have h135 : T0Space (sp6) := propLogic1 (T0Space (sp6)) (T1Space (sp6)) fact66 h137
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact68 : ¬(DiscreteTopology (sp6)) := by
  have h139 : (DiscreteTopology (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : DiscreteTopology (sp6) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp6))
  have h138 : ¬(DiscreteTopology (sp6)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (DiscreteTopology (sp6)) (Finite (sp6)) fact56 fact63 h139
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := by
  have h140 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) → (TopologyByExample.AbelianHomeomorphismGroup (sp6)) → (T0Space (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp6) := h2
    let : T0Space (sp6) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h134 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp6)) (DiscreteTopology (sp6)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) (T0Space (sp6)) fact56 fact67 fact68 h140
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := by
  have h142 : (Countable (sp6)) → (¬(DiscreteTopology (sp6))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : Countable (sp6) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)))
  have h141 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) := propLogic30 (Countable (sp6)) (TopologyByExample.CountableDenseHomogeneousSpace (sp6)) (DiscreteTopology (sp6)) fact53 fact68 h142
  exact h141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := by
  have h144 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) → (TopologyByExample.BihomogeneousSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp6) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp6))
  have h143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) (TopologyByExample.BihomogeneousSpace (sp6)) fact59 h144
  exact h143
private theorem fact72 : TopologicalSpace.NoetherianSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact73 : ¬(TopologyByExample.KCSpace (sp6)) := by
  have h148 : (TopologicalSpace.NoetherianSpace (sp6)) → (TopologyByExample.KCSpace (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp6) := h1
    let : TopologyByExample.KCSpace (sp6) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp6))
  have h146 : ¬(TopologyByExample.KCSpace (sp6)) := propLogic10 (Finite (sp6)) (TopologyByExample.KCSpace (sp6)) (TopologicalSpace.NoetherianSpace (sp6)) fact72 fact63 h148
  exact h146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(T2Space (sp6)) := by
  have h149 : (T2Space (sp6)) → (TopologyByExample.KCSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : T2Space (sp6) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp6))
  have h145 : ¬(T2Space (sp6)) := propLogic4 (TopologyByExample.KCSpace (sp6)) (T2Space (sp6)) fact73 h149
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : CompactSpace (sp6) := by
  have h151 : (TopologicalSpace.NoetherianSpace (sp6)) → (CompactSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp6) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp6))
  have h150 : CompactSpace (sp6) := propLogic1 (CompactSpace (sp6)) (TopologicalSpace.NoetherianSpace (sp6)) fact72 h151
  exact h150
private theorem fact76 : PreirreducibleSpace (sp6) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.cyclic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact77 : TopologyByExample.StronglyConnectedSpace (sp6) := by
  have h155 : (PreirreducibleSpace (sp6)) → (TopologyByExample.StronglyConnectedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : PreirreducibleSpace (sp6) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp6))
  have h153 : TopologyByExample.StronglyConnectedSpace (sp6) := propLogic0 (PreirreducibleSpace (sp6)) (TopologyByExample.StronglyConnectedSpace (sp6)) fact76 h155
  exact h153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : PreconnectedSpace (sp6) := by
  have h156 : (TopologyByExample.StronglyConnectedSpace (sp6)) → (PreconnectedSpace (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp6) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp6))
  have h152 : PreconnectedSpace (sp6) := propLogic1 (PreconnectedSpace (sp6)) (TopologyByExample.StronglyConnectedSpace (sp6)) fact77 h156
  exact h152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := by
  have h158 : (CompactSpace (sp6)) → (TopologicalSpace.MetrizableSpace (sp6)) → (TopologyByExample.UniquelyHomogeneousSpace (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2 h3
    let : CompactSpace (sp6) := h1
    let : TopologicalSpace.MetrizableSpace (sp6) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h157 : ¬(TopologicalSpace.MetrizableSpace (sp6)) := propLogic62 (CompactSpace (sp6)) (DiscreteTopology (sp6)) (TopologicalSpace.MetrizableSpace (sp6)) (TopologyByExample.UniquelyHomogeneousSpace (sp6)) fact75 fact54 fact68 h158
  exact h157
private theorem fact80 : TopologyByExample.UniquelyHomogeneousSpace (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.HomogeneousSpace (sp5) := by
  have h162 : (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (TopologyByExample.HomogeneousSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp5))
  have h160 : TopologyByExample.HomogeneousSpace (sp5) := propLogic1 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact80 h162
  exact h160
private theorem fact82 : ¬(Finite (sp5)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(Subsingleton (sp5)) := by
  have h165 : (Subsingleton (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : Subsingleton (sp5) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp5))
  have h163 : ¬(Subsingleton (sp5)) := propLogic4 (Finite (sp5)) (Subsingleton (sp5)) fact82 h165
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp5)) := by
  have h166 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.RigidSpace (sp5)) → (Subsingleton (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    let : TopologyByExample.RigidSpace (sp5) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp5))
  have h159 : ¬(TopologyByExample.RigidSpace (sp5)) := propLogic18 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.RigidSpace (sp5)) (Subsingleton (sp5)) fact81 fact83 h166
  exact h159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) := by
  have h168 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.FiniteHomeomorphismGroup (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp5) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp5))
  have h167 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) := propLogic10 (Finite (sp5)) (TopologyByExample.FiniteHomeomorphismGroup (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact81 fact82 h168
  exact h167
private theorem fact86 : Countable (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : TopologyByExample.CountableHomeomorphismGroup (sp5) := by
  have h171 : (Countable (sp5)) → (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (TopologyByExample.CountableHomeomorphismGroup (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : Countable (sp5) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp5))
  have h169 : TopologyByExample.CountableHomeomorphismGroup (sp5) := propLogic9 (Countable (sp5)) (TopologyByExample.CountableHomeomorphismGroup (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact86 fact80 h171
  exact h169
private theorem fact88 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have h173 : ∀ a b : TopologyByExample.Spaces.Incidence.ternary.G, a * b = b * a := TopologyByExample.Spaces.Incidence.ternary_comm
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_abelian := h173
    exact (TopologyByExample.Spaces.Incidence.Model.comm M h_abelian))
private theorem fact89 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have h175 : ∀ g : TopologyByExample.Spaces.Incidence.ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.ternary_torsion
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_torsion := h175
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem fact90 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  have h178 : ∃ x : TopologyByExample.Spaces.Incidence.ternary.G, x⁻¹ ≠ x := TopologyByExample.Spaces.Incidence.ternary_nonbool
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    let h_nonboolean := h178
    exact (TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) := by
  have h180 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) → (TopologyByExample.BihomogeneousSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp5) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp5))
  have h179 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp5)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) fact91 h180
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) := by
  have h182 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp5))
  have h181 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp5)) (TopologyByExample.HomogeneousSpace (sp5)) fact81 h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : TopologyByExample.OpenOrbitsSpace (sp5) := by
  have h184 : (TopologyByExample.HomogeneousSpace (sp5)) → (TopologyByExample.OpenOrbitsSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp5) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp5))
  have h183 : TopologyByExample.OpenOrbitsSpace (sp5) := propLogic0 (TopologyByExample.HomogeneousSpace (sp5)) (TopologyByExample.OpenOrbitsSpace (sp5)) fact81 h184
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) := by
  have h186 : (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp5)) → (Subsingleton (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp5) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp5))
  have h185 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty (sp5)) (Subsingleton (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact80 fact83 h186
  exact h185
private theorem fact96 : T1Space (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : T0Space (sp5) := by
  have h190 : (T1Space (sp5)) → (T0Space (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : T1Space (sp5) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp5))
  have h188 : T0Space (sp5) := propLogic1 (T0Space (sp5)) (T1Space (sp5)) fact96 h190
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : ¬(DiscreteTopology (sp5)) := by
  have h192 : (DiscreteTopology (sp5)) → (TopologyByExample.AbelianHomeomorphismGroup (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : DiscreteTopology (sp5) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp5) := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite (sp5))
  have h191 : ¬(DiscreteTopology (sp5)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (DiscreteTopology (sp5)) (Finite (sp5)) fact88 fact82 h192
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) := by
  have h193 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) → (TopologyByExample.AbelianHomeomorphismGroup (sp5)) → (T0Space (sp5)) → (DiscreteTopology (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp5) := h2
    let : T0Space (sp5) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp5))
  have h187 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp5)) (DiscreteTopology (sp5)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) (T0Space (sp5)) fact88 fact97 fact98 h193
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := by
  have h195 : (Countable (sp5)) → (¬(DiscreteTopology (sp5))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5))) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : Countable (sp5) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)))
  have h194 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) := propLogic30 (Countable (sp5)) (TopologyByExample.CountableDenseHomogeneousSpace (sp5)) (DiscreteTopology (sp5)) fact86 fact98 h195
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) := by
  have h197 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) → (TopologyByExample.BihomogeneousSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp5))
  have h196 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) (TopologyByExample.BihomogeneousSpace (sp5)) fact91 h197
  exact h196
private theorem fact102 : TopologicalSpace.NoetherianSpace (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp5)) := by
  have h201 : (TopologicalSpace.NoetherianSpace (sp5)) → (TopologyByExample.KCSpace (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp5) := h1
    let : TopologyByExample.KCSpace (sp5) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp5))
  have h199 : ¬(TopologyByExample.KCSpace (sp5)) := propLogic10 (Finite (sp5)) (TopologyByExample.KCSpace (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) fact102 fact82 h201
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact104 : ¬(T2Space (sp5)) := by
  have h202 : (T2Space (sp5)) → (TopologyByExample.KCSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : T2Space (sp5) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp5))
  have h198 : ¬(T2Space (sp5)) := propLogic4 (TopologyByExample.KCSpace (sp5)) (T2Space (sp5)) fact103 h202
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact105 : CompactSpace (sp5) := by
  have h204 : (TopologicalSpace.NoetherianSpace (sp5)) → (CompactSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp5) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp5))
  have h203 : CompactSpace (sp5) := propLogic1 (CompactSpace (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) fact102 h204
  exact h203
private theorem fact106 : PreirreducibleSpace (sp5) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.ternary
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : TopologyByExample.StronglyConnectedSpace (sp5) := by
  have h208 : (PreirreducibleSpace (sp5)) → (TopologyByExample.StronglyConnectedSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : PreirreducibleSpace (sp5) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp5))
  have h206 : TopologyByExample.StronglyConnectedSpace (sp5) := propLogic0 (PreirreducibleSpace (sp5)) (TopologyByExample.StronglyConnectedSpace (sp5)) fact106 h208
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : PreconnectedSpace (sp5) := by
  have h209 : (TopologyByExample.StronglyConnectedSpace (sp5)) → (PreconnectedSpace (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp5) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp5))
  have h205 : PreconnectedSpace (sp5) := propLogic1 (PreconnectedSpace (sp5)) (TopologyByExample.StronglyConnectedSpace (sp5)) fact107 h209
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologicalSpace.MetrizableSpace (sp5)) := by
  have h211 : (CompactSpace (sp5)) → (TopologicalSpace.MetrizableSpace (sp5)) → (TopologyByExample.UniquelyHomogeneousSpace (sp5)) → (DiscreteTopology (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2 h3
    let : CompactSpace (sp5) := h1
    let : TopologicalSpace.MetrizableSpace (sp5) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp5) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp5))
  have h210 : ¬(TopologicalSpace.MetrizableSpace (sp5)) := propLogic62 (CompactSpace (sp5)) (DiscreteTopology (sp5)) (TopologicalSpace.MetrizableSpace (sp5)) (TopologyByExample.UniquelyHomogeneousSpace (sp5)) fact105 fact80 fact98 h211
  exact h210
private theorem fact110 : TopologyByExample.BihomogeneousSpace (sp4) :=
  have h215 : ∀ x : TopologyByExample.Spaces.Incidence.boolean.G, x⁻¹ = x := TopologyByExample.Spaces.Incidence.boolean_inv
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    let h_boolean := h215
    exact (TopologyByExample.Spaces.Incidence.bihomogeneous h_boolean))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : TopologyByExample.HomogeneousSpace (sp4) := by
  have h216 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.HomogeneousSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp4))
  have h213 : TopologyByExample.HomogeneousSpace (sp4) := propLogic0 (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact110 h216
  exact h213
private theorem fact112 : ¬(Finite (sp4)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(Subsingleton (sp4)) := by
  have h219 : (Subsingleton (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : Subsingleton (sp4) := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite (sp4))
  have h217 : ¬(Subsingleton (sp4)) := propLogic4 (Finite (sp4)) (Subsingleton (sp4)) fact112 h219
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(TopologyByExample.RigidSpace (sp4)) := by
  have h220 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.RigidSpace (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    let : TopologyByExample.RigidSpace (sp4) := h2
    exact («conditional_rule.homogeneous-rigid-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h212 : ¬(TopologyByExample.RigidSpace (sp4)) := propLogic18 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.RigidSpace (sp4)) (Subsingleton (sp4)) fact111 fact113 h220
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := by
  have h222 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.FiniteHomeomorphismGroup (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (sp4) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (sp4))
  have h221 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) := propLogic10 (Finite (sp4)) (TopologyByExample.FiniteHomeomorphismGroup (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact111 fact112 h222
  exact h221
private theorem fact116 : Countable (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
private theorem fact117 : TopologyByExample.UniquelyHomogeneousSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : TopologyByExample.CountableHomeomorphismGroup (sp4) := by
  have h226 : (Countable (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.CountableHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp4))
  have h223 : TopologyByExample.CountableHomeomorphismGroup (sp4) := propLogic9 (Countable (sp4)) (TopologyByExample.CountableHomeomorphismGroup (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact116 fact117 h226
  exact h223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := by
  have h228 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.BihomogeneousSpace (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (sp4))
  have h227 : TopologyByExample.AbelianHomeomorphismGroup (sp4) := propLogic47 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact117 fact110 h228
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.TorsionHomeomorphismGroup (sp4) := by
  have h230 : (TopologyByExample.BihomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (TopologyByExample.TorsionHomeomorphismGroup (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp4))
  have h229 : TopologyByExample.TorsionHomeomorphismGroup (sp4) := propLogic19 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (TopologyByExample.BihomogeneousSpace (sp4)) (TopologyByExample.TorsionHomeomorphismGroup (sp4)) fact110 fact119 h230
  exact h229
private theorem fact121 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
private theorem fact122 : T1Space (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : T0Space (sp4) := by
  have h235 : (T1Space (sp4)) → (T0Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T1Space (sp4) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp4))
  have h233 : T0Space (sp4) := propLogic1 (T0Space (sp4)) (T1Space (sp4)) fact122 h235
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(DiscreteTopology (sp4)) := by
  have h237 : (DiscreteTopology (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : DiscreteTopology (sp4) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h2
    exact («conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := X) : Finite (sp4))
  have h236 : ¬(DiscreteTopology (sp4)) := propLogic3 (DiscreteTopology (sp4)) (Finite (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact117 fact112 h237
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact125 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := by
  have h238 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h232 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) (T0Space (sp4)) fact119 fact123 fact124 h238
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := by
  have h240 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp4))
  have h239 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace (sp4)) (TopologyByExample.HomogeneousSpace (sp4)) fact111 h240
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : TopologyByExample.OpenOrbitsSpace (sp4) := by
  have h242 : (TopologyByExample.HomogeneousSpace (sp4)) → (TopologyByExample.OpenOrbitsSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp4) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp4))
  have h241 : TopologyByExample.OpenOrbitsSpace (sp4) := propLogic0 (TopologyByExample.HomogeneousSpace (sp4)) (TopologyByExample.OpenOrbitsSpace (sp4)) fact111 h242
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := by
  have h244 : (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) → (Subsingleton (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp4) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp4))
  have h243 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty (sp4)) (Subsingleton (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact117 fact113 h244
  exact h243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := by
  have h246 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) → (TopologyByExample.AbelianHomeomorphismGroup (sp4)) → (T0Space (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp4) := h2
    let : T0Space (sp4) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h245 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp4)) (DiscreteTopology (sp4)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) (T0Space (sp4)) fact119 fact123 fact124 h246
  exact h245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := by
  have h248 : (Countable (sp4)) → (¬(DiscreteTopology (sp4))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4))) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : Countable (sp4) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)))
  have h247 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) := propLogic30 (Countable (sp4)) (TopologyByExample.CountableDenseHomogeneousSpace (sp4)) (DiscreteTopology (sp4)) fact116 fact124 h248
  exact h247
private theorem fact131 : TopologicalSpace.NoetherianSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(TopologyByExample.KCSpace (sp4)) := by
  have h253 : (TopologicalSpace.NoetherianSpace (sp4)) → (TopologyByExample.KCSpace (sp4)) → (Finite (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    let : TopologyByExample.KCSpace (sp4) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (sp4))
  have h251 : ¬(TopologyByExample.KCSpace (sp4)) := propLogic10 (Finite (sp4)) (TopologyByExample.KCSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact131 fact112 h253
  exact h251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(T2Space (sp4)) := by
  have h254 : (T2Space (sp4)) → (TopologyByExample.KCSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : T2Space (sp4) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (sp4))
  have h250 : ¬(T2Space (sp4)) := propLogic4 (TopologyByExample.KCSpace (sp4)) (T2Space (sp4)) fact132 h254
  exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := by
  have h255 : (T0Space (sp4)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) → (T2Space (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2
    let : T0Space (sp4) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp4) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp4))
  have h249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) (T0Space (sp4)) (T2Space (sp4)) fact123 fact133 h255
  exact h249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : CompactSpace (sp4) := by
  have h257 : (TopologicalSpace.NoetherianSpace (sp4)) → (CompactSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologicalSpace.NoetherianSpace (sp4) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (sp4))
  have h256 : CompactSpace (sp4) := propLogic1 (CompactSpace (sp4)) (TopologicalSpace.NoetherianSpace (sp4)) fact131 h257
  exact h256
private theorem fact136 : PreirreducibleSpace (sp4) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.boolean
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : TopologyByExample.StronglyConnectedSpace (sp4) := by
  have h261 : (PreirreducibleSpace (sp4)) → (TopologyByExample.StronglyConnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : PreirreducibleSpace (sp4) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp4))
  have h259 : TopologyByExample.StronglyConnectedSpace (sp4) := propLogic0 (PreirreducibleSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact136 h261
  exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : PreconnectedSpace (sp4) := by
  have h262 : (TopologyByExample.StronglyConnectedSpace (sp4)) → (PreconnectedSpace (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp4) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp4))
  have h258 : PreconnectedSpace (sp4) := propLogic1 (PreconnectedSpace (sp4)) (TopologyByExample.StronglyConnectedSpace (sp4)) fact137 h262
  exact h258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := by
  have h264 : (CompactSpace (sp4)) → (TopologicalSpace.MetrizableSpace (sp4)) → (TopologyByExample.UniquelyHomogeneousSpace (sp4)) → (DiscreteTopology (sp4)) := by
    clear * -
    let X : Type _ := sp4
    intro h1 h2 h3
    let : CompactSpace (sp4) := h1
    let : TopologicalSpace.MetrizableSpace (sp4) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp4) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (sp4))
  have h263 : ¬(TopologicalSpace.MetrizableSpace (sp4)) := propLogic62 (CompactSpace (sp4)) (DiscreteTopology (sp4)) (TopologicalSpace.MetrizableSpace (sp4)) (TopologyByExample.UniquelyHomogeneousSpace (sp4)) fact135 fact117 fact124 h264
  exact h263
private theorem fact140 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic81 _ _ _ Shared03.fact292 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact141 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic81 _ _ _ Shared03.fact289 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact142 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic81 _ _ _ Shared03.fact286 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact143 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic81 _ _ _ Shared03.fact275 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact144 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic81 _ _ _ Shared03.fact295 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nonempty ℕ := by
  have h278 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h278
  have h277 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h278
    exact (inferInstance))
  exact h277
private theorem fact146 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  have _h276 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h279 : Nonempty ℕ := condition145
  propLogic82 _ _ _ _ _ Shared03.fact134 Shared03.fact281 Shared03.fact128 Shared03.fact282 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h282 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h283 : Nonempty ℕ := condition145
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 Shared03.fact281 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact148 : T0Space (sp10) :=
  propLogic85 _ _ _ Shared03.fact129 Shared03.fact279 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact149 : ¬(T1Space (sp10)) :=
  propLogic89 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic13 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp10)))
private theorem fact151 : ¬(PreconnectedSpace (sp10)) :=
  have _h293 : Nonempty TopologyByExample.FourPointCrown := condition33
  have _h294 : Nonempty ℕ := condition145
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic89 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact153 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic90 _ _ _ fact151 fact152 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact154 : ¬(DiscreteTopology (sp10)) :=
  propLogic89 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact155 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic91 _ _ _ fact151 fact154 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact156 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact141 Shared02.fact138 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact157 : ¬(TopologyByExample.OpenOrbitsSpace (sp10)) :=
  propLogic89 _ _ _ Shared03.fact145 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact158 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  propLogic97 _ _ _ Shared03.fact142 Shared02.fact139 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact159 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp10)) :=
  propLogic89 _ _ _ Shared03.fact149 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact160 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic143 _ _ _ _ _ _ _ Shared03.fact148 Shared02.fact146 Shared03.fact147 Shared03.fact139 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact161 : ¬(CompletelyRegularSpace (sp10)) :=
  propLogic89 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact162 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp10)))
private theorem fact163 : ¬(T2Space (sp10)) :=
  propLogic89 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact164 : ¬(CompactSpace (sp10)) :=
  propLogic83 _ _ _ Shared02.fact127 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact165 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic89 _ _ _ Shared03.fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact166 : ¬(Finite (sp10)) :=
  propLogic83 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact167 : TopologyByExample.AlmostDiscreteSpace (sp7) :=
  have h329 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h329
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h329
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
private theorem fact168 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (sp7)))
private theorem fact169 : ¬(Countable (sp7)) :=
  have h333 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h333
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h333
    exact (TopologyByExample.Fortissimo.not_countable))
private theorem fact170 : ¬(Finite (sp7)) :=
  propLogic4 _ _ fact169 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (sp7)))
private theorem fact171 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic46 _ _ _ fact168 fact170 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (sp7)))
private theorem fact172 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic107 _ _ _ fact171 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact173 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic17 _ _ _ fact168 fact170 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp7)))
private theorem fact174 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact173 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact175 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic17 _ _ _ fact168 fact169 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp7)))
private theorem fact176 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact175 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact177 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (sp7)))
private theorem fact178 : ∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder := TopologyByExample.BlockOrders.fortissimo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : T2Space (sp7) := by
  first
  | infer_instance
  |
    have h351 : (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) → (T2Space (sp7)) := by
      clear * -
      let X : Type _ := sp7
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (sp7))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (sp7))
    have h350 : T2Space (sp7) := propLogic0 (∃ o : LinearOrder (sp7), @OrderTopology (sp7) _ o.toPreorder) (T2Space (sp7)) fact178 h351
    exact h350
private theorem fact180 : T1Space (sp7) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp7)))
private theorem fact181 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic5 _ _ _ _ fact177 fact180 fact170 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (sp7)))
private theorem fact182 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact181 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact183 : ZeroDimensionalSpace (sp7) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
private theorem fact184 : CompletelyRegularSpace (sp7) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp7)))
private theorem fact185 : RegularSpace (sp7) :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (sp7)))
private theorem fact186 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic12 _ _ _ _ fact185 fact177 fact170 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (sp7)))
private theorem fact187 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic107 _ _ _ fact186 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact188 : TotallyDisconnectedSpace (sp7) :=
  propLogic44 _ _ _ fact177 fact180 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (sp7)))
private theorem fact189 : TopologyByExample.AnticompactSpace (sp7) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.anticompactSpace))
private theorem fact190 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic7 _ _ _ fact177 fact189 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition191 : Nonempty (sp7) := by
  have h371 : Nonempty (sp7) := (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (inferInstance))
  exact h371
private theorem fact192 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h370 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h372 : Nonempty (sp7) := condition191
  propLogic108 _ _ _ _ _ Shared03.fact134 fact188 Shared03.fact128 fact190 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h375 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h376 : Nonempty (sp7) := condition191
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 fact188 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact194 : T0Space (sp7) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp7)))
private theorem fact195 : T0Space (sp2) :=
  propLogic102 _ _ _ Shared03.fact129 fact194 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact196 : ¬(T1Space (sp2)) :=
  propLogic101 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ _ fact195 fact196 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact198 : ¬(PreconnectedSpace (sp2)) :=
  have _h388 : Nonempty TopologyByExample.FourPointCrown := condition33
  have _h389 : Nonempty (sp7) := condition191
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact199 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic101 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact200 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact198 fact199 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact201 : ¬(ExtremallyDisconnected (sp7)) :=
  have h398 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h398
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h398
    exact (TopologyByExample.Fortissimo.not_extremallyDisconnected))
private theorem fact202 : ¬(DiscreteTopology (sp7)) :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (sp7)))
private theorem fact203 : ¬(DiscreteTopology (sp2)) :=
  propLogic110 _ _ _ fact202 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact204 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact198 fact203 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact205 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic47 _ _ _ Shared03.fact141 fact168 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact206 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic11 _ _ fact167 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (sp7)))
private theorem fact207 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic110 _ _ _ fact206 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact208 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (sp7)))
private theorem fact209 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h411 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h412 : Nonempty (sp7) := condition191
  propLogic92 _ _ _ _ Shared03.fact134 fact188 fact208 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact210 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact206 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact211 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic110 _ _ _ fact210 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact212 : ¬(∀ S : Set (Set (sp7)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact167 fact169 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (sp7)) (h2 := h2))
private theorem fact213 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp7)))
private theorem fact214 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic110 _ _ _ fact213 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact215 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic53 _ _ fact214 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact216 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic101 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact217 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact218 : ¬(T2Space (sp2)) :=
  propLogic101 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact219 : ¬(SigmaCompactSpace (sp7)) :=
  propLogic22 _ _ _ fact189 fact169 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (sp7)))
private theorem fact220 : ¬(CompactSpace (sp7)) :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp7)))
private theorem fact221 : ¬(CompactSpace (sp2)) :=
  propLogic110 _ _ _ fact220 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact222 : LindelofSpace (sp7) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.lindelofSpace))
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic29 _ _ _ fact222 fact213 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp7)))
private theorem fact224 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic110 _ _ _ fact223 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact225 : ¬(Finite (sp2)) :=
  propLogic110 _ _ _ fact170 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (sp7)))
private theorem fact226 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic107 _ _ _ Shared01.fact163 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact227 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ Shared01.fact158 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact228 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ Shared01.fact155 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact229 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ Shared01.fact146 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact230 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic107 _ _ _ Shared01.fact167 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition231 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h457 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h457
private theorem fact232 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  have _h456 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h458 : Nonempty TopologyByExample.FortTwoToC.Space := condition231
  propLogic108 _ _ _ _ _ Shared03.fact134 Shared01.fact168 Shared03.fact128 Shared01.fact149 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact233 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h461 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h462 : Nonempty TopologyByExample.FortTwoToC.Space := condition231
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 Shared01.fact168 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact234 : T0Space (sp8) :=
  propLogic102 _ _ _ Shared03.fact129 Shared01.fact166 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact235 : ¬(T1Space (sp8)) :=
  propLogic101 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact236 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic13 _ _ _ fact234 fact235 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp8)))
private theorem fact237 : ¬(PreconnectedSpace (sp8)) :=
  have _h472 : Nonempty TopologyByExample.FourPointCrown := condition33
  have _h473 : Nonempty TopologyByExample.FortTwoToC.Space := condition231
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact238 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact239 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact237 fact238 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact240 : ¬(DiscreteTopology (sp8)) :=
  propLogic110 _ _ _ Shared01.fact156 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact241 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact237 fact240 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact242 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic47 _ _ _ Shared03.fact141 Shared01.fact154 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact243 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic110 _ _ _ Shared01.fact161 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact244 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h487 : Nontrivial TopologyByExample.FourPointCrown := condition22
  have _h488 : Nonempty TopologyByExample.FortTwoToC.Space := condition231
  propLogic92 _ _ _ _ Shared03.fact134 Shared01.fact168 Shared01.fact159 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact245 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic110 _ _ _ Shared01.fact165 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact246 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  propLogic110 _ _ _ Shared01.fact164 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact247 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic53 _ _ fact246 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp8)) (h1 := h1))
private theorem fact248 : ¬(CompletelyRegularSpace (sp8)) :=
  propLogic101 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp8)))
private theorem fact250 : ¬(T2Space (sp8)) :=
  propLogic101 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact251 : CompactSpace (sp8) :=
  propLogic102 _ _ _ Shared03.fact127 Shared01.fact148 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  propLogic110 _ _ _ Shared01.fact160 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact253 : ¬(Finite (sp8)) :=
  propLogic110 _ _ _ Shared01.fact145 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact254 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact255 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact256 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact257 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact258 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition259 : Nontrivial (CofiniteTopology ℕ) := by
  have h520 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h520
  have h519 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h520
    exact (inferInstance))
  exact h519
private theorem fact260 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h521 : Nontrivial (CofiniteTopology ℕ) := condition259
  have _h522 : Nonempty (sp7) := condition191
  propLogic82 _ _ _ _ _ Shared00.fact111 fact188 Shared00.fact104 fact190 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact261 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h525 : Nontrivial (CofiniteTopology ℕ) := condition259
  have _h526 : Nonempty (sp7) := condition191
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 fact188 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact262 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact261 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nonempty (CofiniteTopology ℕ) := by
  have h533 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h533
  have h532 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h533
    exact (inferInstance))
  exact h532
private theorem fact264 : ¬(PreconnectedSpace (sp3)) :=
  have _h534 : Nonempty (CofiniteTopology ℕ) := condition263
  have _h535 : Nonempty (sp7) := condition191
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact266 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic90 _ _ _ fact264 fact265 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact267 : ¬(DiscreteTopology (sp3)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact268 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic91 _ _ _ fact264 fact267 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact269 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic14 _ _ _ Shared00.fact118 fact168 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact270 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic83 _ _ _ fact206 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact271 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h549 : Nontrivial (CofiniteTopology ℕ) := condition259
  have _h550 : Nonempty (sp7) := condition191
  propLogic92 _ _ _ _ Shared00.fact111 fact188 fact208 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact272 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic83 _ _ _ fact210 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact273 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic83 _ _ _ fact213 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact274 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic53 _ _ fact273 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact275 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact276 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact275 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact277 : T1Space (sp3) :=
  propLogic85 _ _ _ Shared00.fact98 fact180 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact278 : ¬(T2Space (sp3)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact279 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ _ fact220 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact280 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact281 : ¬(Finite (sp3)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact282 : T0Space (sp3) :=
  propLogic85 _ _ _ Shared00.fact99 fact194 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp7)))
private theorem fact283 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic17 _ _ _ fact177 fact202 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp7)))
private theorem fact284 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact285 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact286 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact287 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic53 _ _ fact213 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7)) (h1 := h1))
private theorem fact288 : ¬(Subsingleton (sp7)) :=
  propLogic4 _ _ fact202 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp7)))
private theorem fact289 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic28 _ _ _ fact208 fact288 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (sp7)))
private theorem fact290 : ¬(PreirreducibleSpace (sp7)) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (sp7)))
private theorem fact291 : ¬(IndiscreteTopology (sp7)) :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (sp7)))
private theorem fact292 : ¬(PreconnectedSpace (sp7)) :=
  propLogic3 _ _ _ fact183 fact291 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h595 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace (sp6)))
  have h594 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic43 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp6)) fact52 h595
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h597 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp6)))
  have h596 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp6)) fact51 h597
  exact h596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h599 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp6)))
  have h598 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic26 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp6)) fact55 h599
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h601 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp6)))
  have h600 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic26 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp6)) fact56 h601
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h603 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp6)))
  have h602 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic43 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp6)) fact50 h603
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h605 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp6)))
  have h604 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic26 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp6)) fact57 h605
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : Countable (sp1) := by
  have h609 : ((Countable (sp1)) ↔ (Countable (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable (sp6)))
  have h608 : Countable (sp1) := propLogic26 (Countable (sp1)) (Countable (sp6)) fact53 h609
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : BaireSpace (sp1) := by
  have h611 : (((BaireSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp1))))
  have h610 : BaireSpace (sp1) := propLogic42 (BaireSpace (sp1)) h611
  exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(AlexandrovDiscrete (sp6)) := by
  have h614 : (AlexandrovDiscrete (sp6)) → (T1Space (sp6)) → (DiscreteTopology (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : AlexandrovDiscrete (sp6) := h1
    let : T1Space (sp6) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp6))
  have h613 : ¬(AlexandrovDiscrete (sp6)) := propLogic3 (AlexandrovDiscrete (sp6)) (DiscreteTopology (sp6)) (T1Space (sp6)) fact66 fact68 h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(AlexandrovDiscrete (sp1)) := by
  have h615 : (((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp6)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp1)) → (AlexandrovDiscrete (sp6))))
  have h612 : ¬(AlexandrovDiscrete (sp1)) := propLogic41 (AlexandrovDiscrete (sp1)) (AlexandrovDiscrete (sp6)) fact301 h615
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h616 : (Countable (sp1)) → (BaireSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (AlexandrovDiscrete (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp1))
  have h607 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic179 (AlexandrovDiscrete (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact299 fact300 fact302 h616
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h617 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h606 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact303 h617
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h619 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp1))
  have h618 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic29 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) fact296 fact297 h619
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h621 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h620 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact305 h621
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h624 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h623 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h624
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : 3 ≤ Cardinal.mk (sp1) := by
  have h627 : (((Subsingleton (sp6)) ∨ (3 ≤ Cardinal.mk (sp1))) ∧ ((4 ≤ Cardinal.mk (sp1)) → (3 ≤ Cardinal.mk (sp6))) ∧ ((3 ≤ Cardinal.mk (sp6)) → (4 ≤ Cardinal.mk (sp1)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-small-cardinalities» (X := X) : ((Subsingleton (sp6)) ∨ (3 ≤ Cardinal.mk (sp1))) ∧ ((4 ≤ Cardinal.mk (sp1)) → (3 ≤ Cardinal.mk (sp6))) ∧ ((3 ≤ Cardinal.mk (sp6)) → (4 ≤ Cardinal.mk (sp1))))
  have h626 : 3 ≤ Cardinal.mk (sp1) := propLogic180 (4 ≤ Cardinal.mk (sp1)) (3 ≤ Cardinal.mk (sp1)) (3 ≤ Cardinal.mk (sp6)) (Subsingleton (sp6)) fact64 h627
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(Subsingleton (sp1)) := by
  have h628 : (3 ≤ Cardinal.mk (sp1)) → (¬(Subsingleton (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    exact («conditional_rule.at-least-three-points-implies-nontrivial» (X := X) (h1 := h1) : ¬(Subsingleton (sp1)))
  have h625 : ¬(Subsingleton (sp1)) := propLogic11 (3 ≤ Cardinal.mk (sp1)) (Subsingleton (sp1)) fact308 h628
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h629 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h622 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact307 fact309 h629
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h631 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp6)))
  have h630 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp6)) fact61 h631
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h633 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h632 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact303 h633
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.ScatteredSpace (sp6)) := by
  have h638 : (TopologicalSpace.NoetherianSpace (sp6)) → (TopologyByExample.ScatteredSpace (sp6)) → (Finite (sp6)) := by
    clear * -
    let X : Type _ := sp6
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp6) := h1
    let : TopologyByExample.ScatteredSpace (sp6) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (sp6))
  have h637 : ¬(TopologyByExample.ScatteredSpace (sp6)) := propLogic46 (Finite (sp6)) (TopologicalSpace.NoetherianSpace (sp6)) (TopologyByExample.ScatteredSpace (sp6)) fact72 fact63 h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h639 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace (sp6)))
  have h636 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic43 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace (sp6)) fact313 h639
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(DiscreteTopology (sp1)) := by
  have h640 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h635 : ¬(DiscreteTopology (sp1)) := propLogic2 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact314 h640
  exact h635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h641 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h634 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic30 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact299 fact315 h641
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : T0Space (sp1) := by
  have h644 : ((T0Space (sp1)) ↔ (T0Space (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space (sp6)))
  have h643 : T0Space (sp1) := propLogic26 (T0Space (sp1)) (T0Space (sp6)) fact67 h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : CompactSpace (sp1) := by
  have h647 : ((CompactSpace (sp1)) ↔ (CompactSpace (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp1)) ↔ (CompactSpace (sp6)))
  have h646 : CompactSpace (sp1) := propLogic26 (CompactSpace (sp1)) (CompactSpace (sp6)) fact75 h647
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(T2Space (sp1)) := by
  have h648 : (CompactSpace (sp1)) → (T2Space (sp1)) → (Countable (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T2Space (sp1) := h2
    let : Countable (sp1) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h645 : ¬(T2Space (sp1)) := propLogic156 (CompactSpace (sp1)) (Countable (sp1)) (TopologyByExample.ScatteredSpace (sp1)) (T2Space (sp1)) fact318 fact299 fact314 h648
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h649 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h642 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact317 fact319 h649
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(Finite (sp1)) := by
  have h652 : ((Finite (sp1)) ↔ (Finite (sp6))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite (sp6)))
  have h651 : ¬(Finite (sp1)) := propLogic43 (Finite (sp1)) (Finite (sp6)) fact63 h652
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(T1Space (sp1)) := by
  have h653 : (Countable (sp1)) → (BaireSpace (sp1)) → (T1Space (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (Finite (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3 h4
    let : Countable (sp1) := h1
    let : BaireSpace (sp1) := h2
    let : T1Space (sp1) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp1))
  have h650 : ¬(T1Space (sp1)) := propLogic181 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (BaireSpace (sp1)) (Countable (sp1)) (Finite (sp1)) (T1Space (sp1)) fact299 fact300 fact296 fact321 h653
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologyByExample.PathPreconnectedSpace (sp1) := by
  have h656 : (((TopologyByExample.PathPreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := sp6
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp1))))
  have h655 : TopologyByExample.PathPreconnectedSpace (sp1) := propLogic42 (TopologyByExample.PathPreconnectedSpace (sp1)) h656
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : PreconnectedSpace (sp1) := by
  have h657 : (TopologyByExample.PathPreconnectedSpace (sp1)) → (PreconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp1) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp1))
  have h654 : PreconnectedSpace (sp1) := propLogic1 (PreconnectedSpace (sp1)) (TopologyByExample.PathPreconnectedSpace (sp1)) fact323 h657
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h659 : (TopologicalSpace.MetrizableSpace (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp1))
  have h658 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp1)) (T2Space (sp1)) fact319 h659
  exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h661 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace (sp5)))
  have h660 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic43 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp5)) fact84 h661
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h663 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (sp5)))
  have h662 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic43 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp5)) fact85 h663
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h665 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup (sp5)))
  have h664 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic26 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp5)) fact87 h665
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h667 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (sp5)))
  have h666 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic26 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp5)) fact88 h667
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h669 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (sp5)))
  have h668 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic26 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp5)) fact89 h669
  exact h668
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h671 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup (sp5)))
  have h670 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic26 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp5)) fact90 h671
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : Countable (sp0) := by
  have h675 : ((Countable (sp0)) ↔ (Countable (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable (sp5)))
  have h674 : Countable (sp0) := propLogic26 (Countable (sp0)) (Countable (sp5)) fact86 h675
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : BaireSpace (sp0) := by
  have h677 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h676 : BaireSpace (sp0) := propLogic42 (BaireSpace (sp0)) h677
  exact h676
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(AlexandrovDiscrete (sp5)) := by
  have h680 : (AlexandrovDiscrete (sp5)) → (T1Space (sp5)) → (DiscreteTopology (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : AlexandrovDiscrete (sp5) := h1
    let : T1Space (sp5) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (sp5))
  have h679 : ¬(AlexandrovDiscrete (sp5)) := propLogic3 (AlexandrovDiscrete (sp5)) (DiscreteTopology (sp5)) (T1Space (sp5)) fact96 fact98 h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(AlexandrovDiscrete (sp0)) := by
  have h681 : (((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp5)))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (sp0)) → (AlexandrovDiscrete (sp5))))
  have h678 : ¬(AlexandrovDiscrete (sp0)) := propLogic41 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete (sp5)) fact334 h681
  exact h678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h682 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h673 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic179 (AlexandrovDiscrete (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact332 fact333 fact335 h682
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h683 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h672 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) fact336 h683
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : T0Space (sp0) := by
  have h686 : ((T0Space (sp0)) ↔ (T0Space (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space (sp5)))
  have h685 : T0Space (sp0) := propLogic26 (T0Space (sp0)) (T0Space (sp5)) fact97 h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(Finite (sp0)) := by
  have h689 : ((Finite (sp0)) ↔ (Finite (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite (sp5)))
  have h688 : ¬(Finite (sp0)) := propLogic43 (Finite (sp0)) (Finite (sp5)) fact82 h689
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(T1Space (sp0)) := by
  have h690 : (Countable (sp0)) → (BaireSpace (sp0)) → (T1Space (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : T1Space (sp0) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (sp0))
  have h687 : ¬(T1Space (sp0)) := propLogic181 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (BaireSpace (sp0)) (Countable (sp0)) (Finite (sp0)) (T1Space (sp0)) fact332 fact333 fact329 fact339 h690
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h691 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h684 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic13 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact338 fact340 h691
  exact h684
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp5)) := by
  have h696 : (TopologicalSpace.NoetherianSpace (sp5)) → (TopologyByExample.ScatteredSpace (sp5)) → (Finite (sp5)) := by
    clear * -
    let X : Type _ := sp5
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (sp5) := h1
    let : TopologyByExample.ScatteredSpace (sp5) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (sp5))
  have h695 : ¬(TopologyByExample.ScatteredSpace (sp5)) := propLogic46 (Finite (sp5)) (TopologicalSpace.NoetherianSpace (sp5)) (TopologyByExample.ScatteredSpace (sp5)) fact102 fact82 h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h697 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace (sp5)))
  have h694 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic43 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace (sp5)) fact342 h697
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(DiscreteTopology (sp0)) := by
  have h698 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h693 : ¬(DiscreteTopology (sp0)) := propLogic2 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact343 h698
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h699 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h692 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (T0Space (sp0)) fact329 fact338 fact344 h699
  exact h692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h702 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h701 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic42 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : 3 ≤ Cardinal.mk (sp0) := by
  have h705 : (((Subsingleton (sp5)) ∨ (3 ≤ Cardinal.mk (sp0))) ∧ ((4 ≤ Cardinal.mk (sp0)) → (3 ≤ Cardinal.mk (sp5))) ∧ ((3 ≤ Cardinal.mk (sp5)) → (4 ≤ Cardinal.mk (sp0)))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-small-cardinalities» (X := X) : ((Subsingleton (sp5)) ∨ (3 ≤ Cardinal.mk (sp0))) ∧ ((4 ≤ Cardinal.mk (sp0)) → (3 ≤ Cardinal.mk (sp5))) ∧ ((3 ≤ Cardinal.mk (sp5)) → (4 ≤ Cardinal.mk (sp0))))
  have h704 : 3 ≤ Cardinal.mk (sp0) := propLogic180 (4 ≤ Cardinal.mk (sp0)) (3 ≤ Cardinal.mk (sp0)) (3 ≤ Cardinal.mk (sp5)) (Subsingleton (sp5)) fact83 h705
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(Subsingleton (sp0)) := by
  have h706 : (3 ≤ Cardinal.mk (sp0)) → (¬(Subsingleton (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    exact («conditional_rule.at-least-three-points-implies-nontrivial» (X := X) (h1 := h1) : ¬(Subsingleton (sp0)))
  have h703 : ¬(Subsingleton (sp0)) := propLogic11 (3 ≤ Cardinal.mk (sp0)) (Subsingleton (sp0)) fact347 h706
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h707 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h700 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic72 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact346 fact348 h707
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h709 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (sp5)))
  have h708 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic26 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp5)) fact93 h709
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h711 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h710 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact336 h711
  exact h710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h713 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h712 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic30 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact332 fact344 h713
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : CompactSpace (sp0) := by
  have h717 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp5))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace (sp5)))
  have h716 : CompactSpace (sp0) := propLogic26 (CompactSpace (sp0)) (CompactSpace (sp5)) fact105 h717
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(T2Space (sp0)) := by
  have h718 : (CompactSpace (sp0)) → (T2Space (sp0)) → (Countable (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : CompactSpace (sp0) := h1
    let : T2Space (sp0) := h2
    let : Countable (sp0) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h715 : ¬(T2Space (sp0)) := propLogic156 (CompactSpace (sp0)) (Countable (sp0)) (TopologyByExample.ScatteredSpace (sp0)) (T2Space (sp0)) fact353 fact332 fact343 h718
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h719 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h714 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic13 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact338 fact354 h719
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h722 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := sp5
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h721 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic42 (TopologyByExample.PathPreconnectedSpace (sp0)) h722
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : PreconnectedSpace (sp0) := by
  have h723 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h720 : PreconnectedSpace (sp0) := propLogic1 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact356 h723
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h725 : (CompactSpace (sp0)) → (TopologicalSpace.MetrizableSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3 h4 h5
    let : CompactSpace (sp0) := h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h3
    let : TopologyByExample.TorsionHomeomorphismGroup (sp0) := h4
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := h5
    exact («conditional_rule.compact-metrizable-abelian-torsion-finitely-many-orbits-implies-finite» (X := X) : Finite (sp0))
  have h724 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic182 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (CompactSpace (sp0)) (Finite (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) fact353 fact329 fact330 fact350 fact339 h725
  exact h724
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared01.fact185, Shared01.fact181, Shared01.fact178, Shared01.fact169, Shared01.fact190, fact0, fact1, fact2, fact3, fact4, Shared01.fact182, fact5, fact6, fact7, fact9, fact10, Shared01.fact188, Shared01.fact187, Shared01.fact171, Shared01.fact177, Shared01.fact172, fact14, Shared01.fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared01.fact185) (dec_false Shared01.fact181) (dec_false Shared01.fact178) (dec_false Shared01.fact169) (dec_false Shared01.fact190) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared01.fact182) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_true Shared01.fact188) (dec_true Shared01.fact187) (dec_false Shared01.fact171) (dec_true Shared01.fact177) (dec_true Shared01.fact172) (dec_false fact14) (dec_false Shared01.fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared01.fact189, realises14⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared03.fact146, Shared03.fact140, Shared03.fact137, Shared03.fact125, Shared03.fact150, Shared03.fact128, fact15, fact16, fact17, fact18, Shared03.fact141, Shared03.fact145, Shared03.fact142, Shared03.fact149, fact19, fact20, Shared03.fact130, Shared03.fact143, Shared03.fact127, Shared03.fact134, Shared03.fact144, Shared03.fact139, Shared03.fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared03.fact146) (dec_true Shared03.fact140) (dec_true Shared03.fact137) (dec_true Shared03.fact125) (dec_true Shared03.fact150) (dec_true Shared03.fact128) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true Shared03.fact141) (dec_false Shared03.fact145) (dec_false Shared03.fact142) (dec_false Shared03.fact149) (dec_false fact19) (dec_false fact20) (dec_false Shared03.fact130) (dec_false Shared03.fact143) (dec_true Shared03.fact127) (dec_true Shared03.fact134) (dec_false Shared03.fact144) (dec_false Shared03.fact139) (dec_true Shared03.fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared03.fact129, realises45⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact21, fact24, fact25, fact26, fact27, fact28, fact29, fact32, fact36, fact38, fact39, fact40, fact41, fact42, fact43, fact45, fact31, fact46, fact47, fact34, fact48, fact37, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact21) (dec_true fact24) (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_true fact28) (dec_false fact29) (dec_false fact32) (dec_false fact36) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact45) (dec_false fact31) (dec_false fact46) (dec_true fact47) (dec_false fact34) (dec_false fact48) (dec_false fact37) (dec_true fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact30, realises68⟩
-- 00110110011100001011000: incidence-abelian-nontorsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness79 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) := ⟨fact52, fact51, fact55, fact56, fact50, fact57, fact58, fact59, fact60, fact54, fact61, fact62, fact65, fact69, fact70, fact71, fact66, fact74, fact75, fact78, fact79, fact68, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises79 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) = (fun i ↦ (855660 : Nat).testBit i.val) :=
  Core.mk_realises 855660 (dec_false fact52) (dec_false fact51) (dec_true fact55) (dec_true fact56) (dec_false fact50) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_true fact54) (dec_true fact61) (dec_true fact62) (dec_false fact65) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact66) (dec_false fact74) (dec_true fact75) (dec_true fact78) (dec_false fact79) (dec_false fact68) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow79 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855660 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic), inferInstance, fact67, realises79⟩
-- 00111110011100001011000: incidence-abelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) := ⟨fact84, fact85, fact87, fact88, fact89, fact90, fact81, fact91, fact92, fact80, fact93, fact94, fact95, fact99, fact100, fact101, fact96, fact104, fact105, fact108, fact109, fact98, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) = (fun i ↦ (855676 : Nat).testBit i.val) :=
  Core.mk_realises 855676 (dec_false fact84) (dec_false fact85) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact81) (dec_false fact91) (dec_false fact92) (dec_true fact80) (dec_true fact93) (dec_true fact94) (dec_false fact95) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact96) (dec_false fact104) (dec_true fact105) (dec_true fact108) (dec_false fact109) (dec_false fact98) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855676 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary), inferInstance, fact97, realises80⟩
-- 00111111011100001011000: incidence-boolean
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean))) := ⟨fact114, fact115, fact118, fact119, fact120, fact121, fact111, fact110, fact125, fact117, fact126, fact127, fact128, fact129, fact130, fact134, fact122, fact133, fact135, fact138, fact139, fact124, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean) = (fun i ↦ (855804 : Nat).testBit i.val) :=
  Core.mk_realises 855804 (dec_false fact114) (dec_false fact115) (dec_true fact118) (dec_true fact119) (dec_true fact120) (dec_true fact121) (dec_true fact111) (dec_true fact110) (dec_false fact125) (dec_true fact117) (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact134) (dec_true fact122) (dec_false fact133) (dec_true fact135) (dec_true fact138) (dec_false fact139) (dec_false fact124) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855804 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean), inferInstance, fact123, realises81⟩
-- 00000100001000000000000: sum(four-point-crown, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) := ⟨fact140, fact141, fact142, fact143, fact144, fact146, fact147, fact150, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact162, fact149, fact163, fact164, fact151, fact165, fact154, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ)) = (fun i ↦ (1056 : Nat).testBit i.val) :=
  Core.mk_realises 1056 (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact146) (dec_false fact147) (dec_false fact150) (dec_false fact153) (dec_false fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact149) (dec_false fact163) (dec_false fact164) (dec_false fact151) (dec_false fact165) (dec_false fact154) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ)), inferInstance, fact148, realises136⟩
-- 00000100001010100000000: sum(four-point-crown, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact172, fact174, fact176, fact182, fact187, fact192, fact193, fact197, fact200, fact204, fact205, fact207, fact209, fact211, fact215, fact217, fact196, fact218, fact221, fact198, fact224, fact203, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (21536 : Nat).testBit i.val) :=
  Core.mk_realises 21536 (dec_false fact172) (dec_false fact174) (dec_false fact176) (dec_false fact182) (dec_false fact187) (dec_true fact192) (dec_false fact193) (dec_false fact197) (dec_false fact200) (dec_false fact204) (dec_true fact205) (dec_false fact207) (dec_true fact209) (dec_false fact211) (dec_true fact215) (dec_false fact217) (dec_false fact196) (dec_false fact218) (dec_false fact221) (dec_false fact198) (dec_false fact224) (dec_false fact203) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (21536 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, fact195, realises148⟩
-- 00000100001010100010000: sum(four-point-crown, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨fact226, fact227, fact228, fact229, fact230, fact232, fact233, fact236, fact239, fact241, fact242, fact243, fact244, fact245, fact247, fact249, fact235, fact250, fact251, fact237, fact252, fact240, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (283680 : Nat).testBit i.val) :=
  Core.mk_realises 283680 (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact232) (dec_false fact233) (dec_false fact236) (dec_false fact239) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_true fact247) (dec_false fact249) (dec_false fact235) (dec_false fact250) (dec_true fact251) (dec_false fact237) (dec_false fact252) (dec_false fact240) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (283680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, fact234, realises149⟩
-- 00000100001010101000000: sum(cofinite-naturals, fortissimo-aleph-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))) := ⟨fact254, fact255, fact256, fact257, fact258, fact260, fact261, fact262, fact266, fact268, fact269, fact270, fact271, fact272, fact274, fact276, fact277, fact278, fact279, fact264, fact280, fact267, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) = (fun i ↦ (87072 : Nat).testBit i.val) :=
  Core.mk_realises 87072 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact266) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_true fact274) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact264) (dec_false fact280) (dec_false fact267) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (87072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), inferInstance, fact282, realises150⟩
-- 00000100001010101100000: fortissimo-aleph-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness152 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (T2Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(PreconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) := ⟨fact171, fact173, fact175, fact181, fact186, fact190, fact283, fact284, fact285, fact286, fact168, fact206, fact208, fact210, fact287, fact289, fact180, fact179, fact220, fact292, fact223, fact202, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises152 : Core.studyRow (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = (fun i ↦ (218144 : Nat).testBit i.val) :=
  Core.mk_realises 218144 (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact181) (dec_false fact186) (dec_true fact190) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact168) (dec_false fact206) (dec_true fact208) (dec_false fact210) (dec_true fact287) (dec_false fact289) (dec_true fact180) (dec_true fact179) (dec_false fact220) (dec_false fact292) (dec_false fact223) (dec_false fact202) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, fact194, realises152⟩
-- 00110100001010000011000: closed-extension(incidence-abelian-nontorsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)))) := ⟨fact293, fact294, fact295, fact296, fact297, fact298, fact304, fact305, fact306, fact310, fact311, fact303, fact307, fact312, fact316, fact320, fact322, fact319, fact318, fact324, fact325, fact315, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)) = (fun i ↦ (791596 : Nat).testBit i.val) :=
  Core.mk_realises 791596 (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_true fact298) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact310) (dec_true fact311) (dec_false fact303) (dec_true fact307) (dec_false fact312) (dec_false fact316) (dec_false fact320) (dec_false fact322) (dec_false fact319) (dec_true fact318) (dec_true fact324) (dec_false fact325) (dec_false fact315) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791596 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic)), inferInstance, fact317, realises175⟩
-- 00111100001010000011000: closed-extension(incidence-abelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)))) := ⟨fact326, fact327, fact328, fact329, fact330, fact331, fact337, fact341, fact345, fact349, fact350, fact336, fact346, fact351, fact352, fact355, fact340, fact354, fact353, fact357, fact358, fact344, fact339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)) = (fun i ↦ (791612 : Nat).testBit i.val) :=
  Core.mk_realises 791612 (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_false fact337) (dec_false fact341) (dec_false fact345) (dec_false fact349) (dec_true fact350) (dec_false fact336) (dec_true fact346) (dec_false fact351) (dec_false fact352) (dec_false fact355) (dec_false fact340) (dec_false fact354) (dec_true fact353) (dec_true fact357) (dec_false fact358) (dec_false fact344) (dec_false fact339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791612 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary)), inferInstance, fact338, realises176⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
