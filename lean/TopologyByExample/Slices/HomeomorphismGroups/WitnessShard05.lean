/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne
private noncomputable abbrev sp1 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (Unit)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic26 _ _ _ Shared03.fact60 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
private theorem fact9 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic90 _ _ _ _ _ _ Shared03.fact58 fact10 Shared03.fact60 Shared03.fact66 fact2 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h21 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h21
private theorem fact15 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty (Set.Ico (0 : ℝ) 1) := condition14
  propLogic11 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic16 _ _ _ fact6 fact15 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact17 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem fact18 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic2 _ _ Shared00.fact75 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact19 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic20 _ _ _ Shared00.fact62 Shared00.fact63 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact20 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact19 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact18 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ Shared00.fact75 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic29 _ _ _ Shared00.fact78 Shared00.fact75 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic20 _ _ _ Shared00.fact62 Shared00.fact70 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact25 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic64 _ _ _ Shared03.fact49 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition26 : Nontrivial TopologyByExample.FourPointCrown := by
  have h42 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty Bool := by
  have h45 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h45
  have h44 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h45
    exact (inferInstance))
  exact h44
private theorem fact28 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h43 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h46 : Nonempty Bool := condition27
  propLogic122 _ _ _ _ _ Shared00.fact67 Shared03.fact39 Shared00.fact68 Shared03.fact44 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact29 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h49 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h50 : Nonempty Bool := condition27
  propLogic122 _ _ _ _ _ Shared00.fact67 Shared03.fact39 Shared00.fact69 Shared03.fact45 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact30 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h53 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h54 : Nonempty Bool := condition27
  propLogic123 _ _ _ _ _ Shared00.fact67 Shared03.fact39 fact17 Shared03.fact41 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact31 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h57 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h58 : Nonempty Bool := condition27
  propLogic122 _ _ _ _ _ Shared00.fact67 Shared03.fact39 Shared00.fact79 Shared03.fact51 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h61 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h62 : Nonempty Bool := condition27
  propLogic123 _ _ _ _ _ Shared00.fact67 Shared03.fact39 Shared00.fact61 Shared03.fact42 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h65 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h66 : Nonempty Bool := condition27
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact67 Shared03.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact34 : T0Space (sp1) :=
  propLogic65 _ _ _ Shared00.fact62 Shared03.fact3 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact35 : ¬(T1Space (sp1)) :=
  propLogic68 _ _ _ Shared00.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic20 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty TopologyByExample.FourPointCrown := by
  have h76 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h76
private theorem fact38 : ¬(PreconnectedSpace (sp1)) :=
  have _h77 : Nonempty TopologyByExample.FourPointCrown := condition37
  have _h78 : Nonempty Bool := condition27
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact39 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact80 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic57 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology (sp1)) :=
  propLogic68 _ _ _ Shared00.fact72 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic48 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic44 _ _ _ Shared00.fact73 Shared03.fact46 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact44 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact75 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact45 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic69 _ _ _ Shared00.fact74 Shared03.fact27 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact46 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact44 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact47 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic125 _ _ _ _ _ _ _ Shared00.fact78 Shared03.fact33 Shared00.fact77 Shared00.fact72 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact48 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact66 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact50 : ¬(T2Space (sp1)) :=
  propLogic68 _ _ _ Shared00.fact70 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact51 : CompactSpace (sp1) :=
  propLogic65 _ _ _ Shared00.fact60 Shared03.fact9 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact52 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic68 _ _ _ Shared00.fact71 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact53 : Finite (sp1) :=
  propLogic65 _ _ _ Shared00.fact59 Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic49 _ _ _ Shared00.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty Unit := by
  have h113 : Nonempty Unit := inferInstance
  exact h113
private theorem fact56 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h112 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h114 : Nonempty Unit := condition55
  propLogic126 _ _ _ _ _ Shared00.fact67 Shared03.fact97 Shared00.fact68 Shared03.fact84 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact57 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h117 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h118 : Nonempty Unit := condition55
  propLogic126 _ _ _ _ _ Shared00.fact67 Shared03.fact97 Shared00.fact69 Shared03.fact81 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact58 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h121 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h122 : Nonempty Unit := condition55
  propLogic92 _ _ _ _ _ Shared00.fact67 Shared03.fact97 fact17 Shared03.fact73 («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact59 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h125 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h126 : Nonempty Unit := condition55
  propLogic126 _ _ _ _ _ Shared00.fact67 Shared03.fact97 Shared00.fact79 Shared03.fact96 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact60 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h129 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h130 : Nonempty Unit := condition55
  propLogic92 _ _ _ _ _ Shared00.fact67 Shared03.fact97 Shared00.fact61 Shared03.fact77 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h133 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h134 : Nonempty Unit := condition55
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact67 Shared03.fact97 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact62 : T0Space (sp2) :=
  propLogic52 _ _ _ Shared00.fact62 Shared03.fact93 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact63 : ¬(T1Space (sp2)) :=
  propLogic60 _ _ _ Shared00.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact64 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic20 _ _ _ fact62 fact63 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact65 : ¬(PreconnectedSpace (sp2)) :=
  have _h144 : Nonempty TopologyByExample.FourPointCrown := condition37
  have _h145 : Nonempty Unit := condition55
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact66 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic60 _ _ _ Shared00.fact80 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic57 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact68 : ¬(DiscreteTopology (sp2)) :=
  propLogic60 _ _ _ Shared00.fact72 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic48 _ _ _ fact65 fact68 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact70 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic43 _ _ _ Shared00.fact73 Shared03.fact85 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact71 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic60 _ _ _ Shared00.fact75 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact72 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h159 : Nontrivial TopologyByExample.FourPointCrown := condition26
  have _h160 : Nonempty Unit := condition55
  propLogic59 _ _ _ _ Shared00.fact67 Shared03.fact97 Shared03.fact86 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact71 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic127 _ _ _ _ _ _ _ Shared00.fact78 Shared03.fact90 Shared00.fact77 Shared00.fact72 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact75 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic60 _ _ _ Shared00.fact66 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact77 : ¬(T2Space (sp2)) :=
  propLogic60 _ _ _ Shared00.fact70 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact78 : CompactSpace (sp2) :=
  propLogic52 _ _ _ Shared00.fact60 Shared03.fact76 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact79 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic60 _ _ _ Shared00.fact71 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact80 : Finite (sp2) :=
  propLogic52 _ _ _ Shared00.fact59 Shared03.fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Unit)))
private theorem fact81 : TopologyByExample.AlmostDiscreteSpace (sp0) :=
  have h181 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h181
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h181
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
private theorem fact82 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (sp0)))
private theorem fact83 : ¬(Countable (sp0)) :=
  have h185 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h185
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h185
    exact (TopologyByExample.Fortissimo.not_countable))
private theorem fact84 : ¬(Finite (sp0)) :=
  propLogic11 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (sp0)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic9 _ _ _ fact82 fact84 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (sp0)))
private theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic75 _ _ _ fact82 fact84 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp0)))
private theorem fact87 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic75 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp0)))
private theorem fact88 : TopologyByExample.ScatteredSpace (sp0) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (sp0)))
private theorem fact89 : ZeroDimensionalSpace (sp0) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
private theorem fact90 : CompletelyRegularSpace (sp0) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp0)))
private theorem fact91 : RegularSpace (sp0) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (sp0)))
private theorem fact92 : R0Space (sp0) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (sp0)))
private theorem fact93 : T0Space (sp0) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp0)))
private theorem fact94 : T1Space (sp0) :=
  propLogic30 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (sp0)))
private theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic73 _ _ _ _ fact88 fact94 fact84 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (sp0)))
private theorem fact96 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic74 _ _ _ _ fact91 fact88 fact84 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (sp0)))
private theorem fact97 : TopologyByExample.AnticompactSpace (sp0) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.anticompactSpace))
private theorem fact98 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic12 _ _ _ fact88 fact97 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact99 : ¬(ExtremallyDisconnected (sp0)) :=
  have h215 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h215
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h215
    exact (TopologyByExample.Fortissimo.not_extremallyDisconnected))
private theorem fact100 : ¬(DiscreteTopology (sp0)) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (sp0)))
private theorem fact101 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  propLogic75 _ _ _ fact88 fact100 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp0)))
private theorem fact102 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact103 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact102 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact104 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact101 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact105 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic76 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (sp0)))
private theorem fact106 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (sp0)))
private theorem fact107 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact105 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact108 : ¬(∀ S : Set (Set (sp0)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic27 _ _ _ fact81 fact83 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (sp0)) (h2 := h2))
private theorem fact109 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic11 _ _ fact108 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (sp0)))
private theorem fact110 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic7 _ _ fact109 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact111 : ¬(Subsingleton (sp0)) :=
  propLogic11 _ _ fact100 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp0)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact106 fact111 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (sp0)))
private theorem fact113 : T25Space (sp0) :=
  propLogic15 _ _ _ fact93 fact91 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (sp0)))
private theorem fact114 : T2Space (sp0) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (sp0)))
private theorem fact115 : ¬(SigmaCompactSpace (sp0)) :=
  propLogic27 _ _ _ fact97 fact83 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (sp0)))
private theorem fact116 : ¬(CompactSpace (sp0)) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp0)))
private theorem fact117 : ¬(PreirreducibleSpace (sp0)) :=
  propLogic11 _ _ fact99 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (sp0)))
private theorem fact118 : ¬(IndiscreteTopology (sp0)) :=
  propLogic11 _ _ fact117 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (sp0)))
private theorem fact119 : ¬(PreconnectedSpace (sp0)) :=
  propLogic5 _ _ _ fact89 fact118 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact120 : LindelofSpace (sp0) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.lindelofSpace))
private theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic6 _ _ _ fact120 fact109 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (sp0)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared03.fact67, Shared03.fact63, Shared03.fact61, Shared03.fact52, Shared03.fact71, fact0, fact1, fact2, fact3, fact4, Shared03.fact64, fact5, fact6, fact7, fact11, fact12, Shared03.fact69, Shared03.fact68, Shared03.fact54, Shared03.fact60, Shared03.fact55, fact16, Shared03.fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared03.fact67) (dec_false Shared03.fact63) (dec_false Shared03.fact61) (dec_false Shared03.fact52) (dec_false Shared03.fact71) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared03.fact64) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_true Shared03.fact69) (dec_true Shared03.fact68) (dec_false Shared03.fact54) (dec_true Shared03.fact60) (dec_true Shared03.fact55) (dec_false fact16) (dec_false Shared03.fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared03.fact70, realises14⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨Shared00.fact76, Shared00.fact68, Shared00.fact69, fact17, Shared00.fact79, Shared00.fact61, fact18, fact19, fact20, fact21, Shared00.fact73, Shared00.fact75, Shared00.fact74, fact22, fact23, fact24, Shared00.fact63, Shared00.fact70, Shared00.fact60, Shared00.fact67, Shared00.fact71, Shared00.fact72, Shared00.fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false Shared00.fact76) (dec_true Shared00.fact68) (dec_true Shared00.fact69) (dec_true fact17) (dec_true Shared00.fact79) (dec_true Shared00.fact61) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true Shared00.fact73) (dec_false Shared00.fact75) (dec_false Shared00.fact74) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false Shared00.fact63) (dec_false Shared00.fact70) (dec_true Shared00.fact60) (dec_true Shared00.fact67) (dec_false Shared00.fact71) (dec_false Shared00.fact72) (dec_true Shared00.fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, Shared00.fact62, realises45⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨fact25, fact28, fact29, fact30, fact31, fact32, fact33, fact36, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact49, fact35, fact50, fact51, fact38, fact52, fact41, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false fact25) (dec_true fact28) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_false fact33) (dec_false fact36) (dec_false fact40) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact49) (dec_false fact35) (dec_false fact50) (dec_true fact51) (dec_false fact38) (dec_false fact52) (dec_false fact41) (dec_true fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, fact34, realises67⟩
-- 01111100001010000010001: sum(four-point-crown, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Unit)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Unit))) := ⟨fact54, fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact67, fact69, fact70, fact71, fact72, fact73, fact74, fact76, fact63, fact77, fact78, fact65, fact79, fact68, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Unit)) = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  Core.mk_realises 4461630 (dec_false fact54) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_false fact61) (dec_false fact64) (dec_false fact67) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact63) (dec_false fact77) (dec_true fact78) (dec_false fact65) (dec_false fact79) (dec_false fact68) (dec_true fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461630 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Unit)), inferInstance, fact62, realises68⟩
-- 00000100001010101100000: fortissimo-aleph-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (T2Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) ∧ (¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(PreconnectedSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) ∧ (¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne))) := ⟨fact85, fact86, fact87, fact95, fact96, fact98, fact101, fact102, fact103, fact104, fact82, fact105, fact106, fact107, fact110, fact112, fact94, fact114, fact116, fact119, fact121, fact100, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) = (fun i ↦ (218144 : Nat).testBit i.val) :=
  Core.mk_realises 218144 (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact95) (dec_false fact96) (dec_true fact98) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact82) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_true fact110) (dec_false fact112) (dec_true fact94) (dec_true fact114) (dec_false fact116) (dec_false fact119) (dec_false fact121) (dec_false fact100) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (218144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne), inferInstance, fact93, realises87⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
