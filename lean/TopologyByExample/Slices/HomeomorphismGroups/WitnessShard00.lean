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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp1 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev sp3 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev sp4 := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp5 := (TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp6 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp8 := (ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)
private theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact1 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact2 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic65 _ _ _ fact0 Shared01.fact11 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact4 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic11 _ _ _ Shared01.fact13 Shared01.fact0 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact5 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic17 _ _ Shared03.fact142 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact6 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic78 _ _ _ Shared00.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact7 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ Shared00.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ Shared00.fact61 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ Shared00.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact10 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic78 _ _ _ Shared00.fact81 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact11 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic78 _ _ _ Shared00.fact52 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition12 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h22 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition13 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h24 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h24
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h23 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h25 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact121 Shared00.fact84 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition16 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h31 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h31
private theorem fact17 : ¬(PreconnectedSpace (sp4)) :=
  have _h32 : Nonempty TopologyByExample.OpenRigidDendrite := condition16
  have _h33 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact19 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact17 fact18 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact20 : ¬(DiscreteTopology (sp4)) :=
  propLogic83 _ _ _ Shared00.fact62 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact17 fact20 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact22 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h43 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h44 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  propLogic85 _ _ _ _ Shared02.fact121 Shared00.fact84 Shared02.fact136 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact23 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic81 _ _ _ Shared02.fact140 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact24 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h49 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h50 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  propLogic86 _ _ _ _ Shared02.fact121 Shared00.fact84 Shared02.fact138 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact26 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic83 _ _ _ Shared00.fact59 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact27 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic22 _ _ fact26 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact28 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact29 : T1Space (sp4) :=
  propLogic87 _ _ _ Shared03.fact281 Shared00.fact80 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact30 : T2Space (sp4) :=
  propLogic87 _ _ _ Shared03.fact280 Shared00.fact45 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact31 : ¬(CompactSpace (sp4)) :=
  propLogic83 _ _ _ Shared00.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact32 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic87 _ _ _ Shared03.fact273 Shared00.fact73 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact33 : ¬(Finite (sp4)) :=
  propLogic83 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact34 : T0Space (sp4) :=
  propLogic87 _ _ _ Shared03.fact278 Shared00.fact78 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic72 _ _ Shared01.fact74 («conditional_rule.alexandroff-duplicate-rigid» (X := (ℕ → Bool)))
private theorem fact36 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic88 _ _ _ fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact37 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic72 _ _ Shared01.fact59 («conditional_rule.alexandroff-duplicate-finite-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact38 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact37 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact39 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic72 _ _ Shared01.fact56 («conditional_rule.alexandroff-duplicate-countable-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact40 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact39 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic72 _ _ Shared01.fact45 («conditional_rule.alexandroff-duplicate-abelian-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact42 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic72 _ _ Shared01.fact58 («conditional_rule.alexandroff-duplicate-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact44 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact43 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact45 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic78 _ _ _ Shared03.fact230 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact46 : TotallySeparatedSpace Bool :=
  propLogic89 _ _ _ Shared01.fact131 Shared01.fact123 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
private theorem fact47 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic18 _ _ fact46 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact48 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic60 _ _ fact47 («conditional_rule.alexandroff-duplicate-totally-separated» (X := (ℕ → Bool)))
private theorem fact49 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h103 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h105 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h105
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h104 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  have _h106 : Nontrivial TopologyByExample.RightOrderIntegers := condition51
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ fact49 Shared03.fact236 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic60 _ _ Shared01.fact42 («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → Bool)))
private theorem fact54 : T0Space (sp1) :=
  propLogic87 _ _ _ fact53 Shared03.fact231 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact55 : ¬(T1Space (sp1)) :=
  propLogic83 _ _ _ Shared03.fact232 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact56 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h119 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h119
private theorem fact58 : ¬(PreconnectedSpace (sp1)) :=
  have _h118 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  have _h120 : Nonempty TopologyByExample.RightOrderIntegers := condition57
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact59 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact60 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact58 fact59 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact61 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic74 _ _ Shared01.fact44 («conditional_rule.alexandroff-duplicate-discrete» (X := (ℕ → Bool)))
private theorem fact62 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ fact61 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact63 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact58 fact62 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact64 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic1 _ _ Shared01.fact60 (fun _ ↦ «conditional_rule.alexandroff-duplicate-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem fact65 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ fact64 Shared03.fact245 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic91 _ _ _ Shared01.fact77 Shared01.fact44 («conditional_rule.alexandroff-duplicate-open-orbits» (X := (ℕ → Bool)))
private theorem fact67 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic81 _ _ _ fact66 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact68 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic72 _ _ Shared01.fact62 («conditional_rule.alexandroff-duplicate-homeomorphism-fixed-point-property» (X := (ℕ → Bool)))
private theorem fact69 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic92 _ _ _ fact68 Shared03.fact247 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact70 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact71 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
private theorem fact72 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact73 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic81 _ _ _ fact72 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact73 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact75 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact235 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact77 : ¬(T2Space (sp1)) :=
  propLogic83 _ _ _ Shared03.fact248 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact78 : ¬(CompactSpace (sp1)) :=
  propLogic83 _ _ _ Shared03.fact229 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact79 : LindelofSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared01.fact73 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
private theorem fact80 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic60 _ _ fact79 («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
private theorem fact81 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic36 _ _ _ fact80 fact72 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact82 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic81 _ _ _ fact81 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact83 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic74 _ _ Shared01.fact57 («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
private theorem fact84 : ¬(Finite (sp1)) :=
  propLogic81 _ _ _ fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic88 _ _ _ fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ fact37 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact87 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ fact39 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact88 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact89 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic88 _ _ _ fact43 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact90 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic78 _ _ _ Shared03.fact65 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact91 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
private theorem fact92 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic4 _ _ fact71 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact93 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic53 _ _ _ fact80 fact92 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact94 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic3 _ _ _ fact91 fact93 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition95 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h192 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h192
  have h191 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h192
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h191
private theorem fact96 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h190 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  have _h193 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition95
  propLogic93 _ _ _ fact94 Shared03.fact92 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact96 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact98 : ¬(PreconnectedSpace (sp0)) :=
  have _h199 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  have _h200 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition95
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact99 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact96 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact98 fact99 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact101 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ fact61 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact102 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact98 fact101 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact103 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic38 _ _ _ fact64 Shared03.fact89 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact104 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic81 _ _ _ fact66 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact105 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic92 _ _ _ fact68 Shared03.fact90 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact107 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact72 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h1 := h1))
private theorem fact108 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic38 _ _ _ fact107 Shared03.fact83 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact109 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact80 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact110 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact111 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic60 _ _ Shared01.fact77 («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → Bool)))
private theorem fact112 : T1Space (sp0) :=
  propLogic87 _ _ _ fact111 Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact113 : ¬(T2Space (sp0)) :=
  propLogic83 _ _ _ Shared03.fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact114 : ¬(CompactSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact75 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact115 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic81 _ _ _ fact81 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact116 : ¬(Finite (sp0)) :=
  propLogic81 _ _ _ fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact117 : T0Space (sp0) :=
  propLogic87 _ _ _ fact53 Shared03.fact64 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact118 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact119 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared00.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact120 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared00.fact61 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact121 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared00.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact122 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic94 _ _ _ Shared00.fact81 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact123 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic94 _ _ _ Shared00.fact52 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nonempty Unit := by
  have h253 : Nonempty Unit := inferInstance
  exact h253
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h252 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  have _h254 : Nonempty Unit := condition124
  propLogic95 _ _ _ Shared00.fact72 Shared00.fact206 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact127 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact128 : ¬(PreconnectedSpace (sp8)) :=
  have _h262 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  have _h263 : Nonempty Unit := condition124
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact129 : ¬(DiscreteTopology (sp8)) :=
  propLogic96 _ _ _ Shared00.fact62 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact130 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic84 _ _ _ fact128 fact129 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact131 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact68 Shared00.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact132 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic97 _ _ _ Shared00.fact74 Shared00.fact208 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h274 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h274
private theorem fact134 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → WithDiscreteTopology ℝ)) :=
  have _h275 : Nontrivial (WithDiscreteTopology ℝ) := condition133
  propLogic98 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
private theorem fact135 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h277 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition13
  have _h278 : Nonempty Unit := condition124
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 fact134 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact136 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact76 Shared00.fact212 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact137 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic39 _ _ _ Shared00.fact60 Shared00.fact199 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact138 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact126 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact139 : T1Space (sp8) :=
  propLogic97 _ _ _ Shared00.fact80 Shared00.fact215 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact140 : T2Space (sp8) :=
  propLogic97 _ _ _ Shared00.fact45 Shared00.fact214 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact141 : ¬(CompactSpace (sp8)) :=
  propLogic96 _ _ _ Shared00.fact42 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact142 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic97 _ _ _ Shared00.fact73 Shared00.fact207 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact143 : ¬(Finite (sp8)) :=
  propLogic96 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact144 : T0Space (sp8) :=
  propLogic97 _ _ _ Shared00.fact78 Shared00.fact213 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact145 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic100 _ _ _ Shared00.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact146 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic100 _ _ _ Shared00.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact147 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic100 _ _ _ Shared00.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact148 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic100 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact149 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic100 _ _ _ Shared00.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty TopologyByExample.Appert := by
  have h310 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h310
private theorem fact151 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h309 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h311 : Nonempty TopologyByExample.Appert := condition150
  propLogic101 _ _ _ _ _ Shared02.fact121 Shared00.fact18 Shared02.fact118 Shared00.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact152 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h314 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h315 : Nonempty TopologyByExample.Appert := condition150
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact121 Shared00.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact153 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact154 : ¬(PreconnectedSpace (sp5)) :=
  have _h321 : Nonempty TopologyByExample.OpenRigidDendrite := condition16
  have _h322 : Nonempty TopologyByExample.Appert := condition150
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact155 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic96 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact156 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact154 fact155 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact157 : ¬(DiscreteTopology (sp5)) :=
  propLogic103 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact158 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact154 fact157 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact159 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h332 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h333 : Nonempty TopologyByExample.Appert := condition150
  propLogic85 _ _ _ _ Shared02.fact121 Shared00.fact18 Shared02.fact136 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact160 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic103 _ _ _ Shared00.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact161 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h338 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h339 : Nonempty TopologyByExample.Appert := condition150
  propLogic86 _ _ _ _ Shared02.fact121 Shared00.fact18 Shared02.fact138 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact162 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact163 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic0 _ _ Shared00.fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
private theorem fact164 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert) :=
  propLogic75 _ _ _ Shared00.fact16 Shared00.fact6 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact165 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h348 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h349 : Nonempty TopologyByExample.Appert := condition150
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact126 fact163 Shared02.fact121 Shared00.fact18 fact164 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact167 : T1Space (sp5) :=
  propLogic97 _ _ _ Shared03.fact281 Shared00.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact168 : T2Space (sp5) :=
  propLogic97 _ _ _ Shared03.fact280 Shared00.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact169 : ¬(CompactSpace (sp5)) :=
  propLogic103 _ _ _ Shared00.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact170 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic103 _ _ _ Shared00.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact171 : ¬(Finite (sp5)) :=
  propLogic103 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact172 : T0Space (sp5) :=
  propLogic97 _ _ _ Shared03.fact278 Shared00.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact173 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic100 _ _ _ fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact174 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ fact37 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact175 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ fact39 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact176 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact177 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic100 _ _ _ fact43 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact178 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic60 _ _ Shared01.fact48 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
private theorem fact179 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic60 _ _ Shared01.fact78 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
private theorem fact180 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic11 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition181 : Nontrivial TopologyByExample.FourPointCrown := by
  have h382 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h382
private theorem fact182 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h383 : Nontrivial TopologyByExample.FourPointCrown := condition181
  have _h384 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  propLogic101 _ _ _ _ _ Shared01.fact157 fact49 Shared01.fact151 fact180 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact183 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h387 : Nontrivial TopologyByExample.FourPointCrown := condition181
  have _h388 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 fact49 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact184 : T0Space (sp2) :=
  propLogic97 _ _ _ Shared01.fact152 fact53 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact185 : ¬(T1Space (sp2)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact186 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty TopologyByExample.FourPointCrown := by
  have h398 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h398
private theorem fact188 : ¬(PreconnectedSpace (sp2)) :=
  have _h399 : Nonempty TopologyByExample.FourPointCrown := condition187
  have _h400 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact189 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact190 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic82 _ _ _ fact188 fact189 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact191 : ¬(DiscreteTopology (sp2)) :=
  propLogic103 _ _ _ fact61 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact192 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ fact188 fact191 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact193 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic39 _ _ _ Shared01.fact163 fact64 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact194 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic103 _ _ _ fact66 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact195 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic105 _ _ _ Shared01.fact164 fact68 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact196 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact194 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact197 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic103 _ _ _ fact72 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact198 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic22 _ _ fact197 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact199 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact200 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact201 : ¬(T2Space (sp2)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact202 : CompactSpace (sp2) :=
  propLogic97 _ _ _ Shared01.fact150 fact178 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact203 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic103 _ _ _ fact81 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact204 : ¬(Finite (sp2)) :=
  propLogic103 _ _ _ fact83 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact205 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic78 _ _ _ fact35 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact206 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ fact37 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact207 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ fact39 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact208 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact209 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ fact43 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition210 : Nontrivial (CofiniteTopology ℕ) := by
  have h445 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h445
  have h444 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h445
    exact (inferInstance))
  exact h444
private theorem fact211 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h446 : Nontrivial (CofiniteTopology ℕ) := condition210
  have _h447 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  propLogic106 _ _ _ _ _ Shared02.fact50 fact49 Shared02.fact43 fact180 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h450 : Nontrivial (CofiniteTopology ℕ) := condition210
  have _h451 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact49 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nonempty (CofiniteTopology ℕ) := by
  have h458 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h458
  have h457 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h458
    exact (inferInstance))
  exact h457
private theorem fact215 : ¬(PreconnectedSpace (sp3)) :=
  have _h459 : Nonempty (CofiniteTopology ℕ) := condition214
  have _h460 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition50
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact216 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact217 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic82 _ _ _ fact215 fact216 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact218 : ¬(DiscreteTopology (sp3)) :=
  propLogic83 _ _ _ fact61 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact219 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact215 fact218 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact220 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic38 _ _ _ Shared02.fact55 fact64 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact221 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic83 _ _ _ fact66 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact222 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic92 _ _ _ Shared02.fact56 fact68 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact223 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact224 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic83 _ _ _ fact72 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact225 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic22 _ _ fact224 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact226 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact228 : T1Space (sp3) :=
  propLogic87 _ _ _ Shared02.fact37 fact111 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact229 : ¬(T2Space (sp3)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact230 : CompactSpace (sp3) :=
  propLogic87 _ _ _ Shared02.fact42 fact178 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact231 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic83 _ _ _ fact81 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact232 : ¬(Finite (sp3)) :=
  propLogic83 _ _ _ fact83 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact233 : T0Space (sp3) :=
  propLogic87 _ _ _ Shared02.fact38 fact53 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact234 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic100 _ _ _ Shared00.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact235 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ Shared00.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact236 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ Shared00.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact237 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact238 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ Shared00.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact239 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h508 : Nontrivial TopologyByExample.FourPointCrown := condition181
  have _h509 : Nonempty TopologyByExample.Appert := condition150
  propLogic101 _ _ _ _ _ Shared01.fact157 Shared00.fact18 Shared01.fact151 Shared00.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact240 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h512 : Nontrivial TopologyByExample.FourPointCrown := condition181
  have _h513 : Nonempty TopologyByExample.Appert := condition150
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 Shared00.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact241 : T0Space (sp6) :=
  propLogic97 _ _ _ Shared01.fact152 Shared00.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact242 : ¬(T1Space (sp6)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact243 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic16 _ _ _ fact241 fact242 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact244 : ¬(PreconnectedSpace (sp6)) :=
  have _h523 : Nonempty TopologyByExample.FourPointCrown := condition187
  have _h524 : Nonempty TopologyByExample.Appert := condition150
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact245 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact246 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact244 fact245 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact247 : ¬(DiscreteTopology (sp6)) :=
  propLogic103 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact248 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact244 fact247 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact249 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic39 _ _ _ Shared01.fact163 Shared00.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact250 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic103 _ _ _ Shared00.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact251 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert :=
  propLogic0 _ _ Shared00.fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Appert)))
private theorem fact252 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h540 : Nontrivial TopologyByExample.FourPointCrown := condition181
  have _h541 : Nonempty TopologyByExample.Appert := condition150
  propLogic86 _ _ _ _ Shared01.fact157 Shared00.fact18 fact251 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact253 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact254 : TopologicalSpace.SeparableSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ Shared01.fact168 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h548 : Nontrivial TopologyByExample.FourPointCrown := condition181
  have _h549 : Nonempty TopologyByExample.Appert := condition150
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ fact254 fact163 Shared01.fact157 Shared00.fact18 fact164 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact256 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact256 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact258 : ¬(T2Space (sp6)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact259 : ¬(CompactSpace (sp6)) :=
  propLogic103 _ _ _ Shared00.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact260 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic103 _ _ _ Shared00.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact261 : ¬(Finite (sp6)) :=
  propLogic103 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact262 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic78 _ _ _ Shared00.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact263 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic78 _ _ _ Shared00.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact264 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic78 _ _ _ Shared00.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact265 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic78 _ _ _ Shared00.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact266 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic78 _ _ _ Shared00.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact267 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h574 : Nontrivial (CofiniteTopology ℕ) := condition210
  have _h575 : Nonempty TopologyByExample.Appert := condition150
  propLogic106 _ _ _ _ _ Shared02.fact50 Shared00.fact18 Shared02.fact43 Shared00.fact13 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact268 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h578 : Nontrivial (CofiniteTopology ℕ) := condition210
  have _h579 : Nonempty TopologyByExample.Appert := condition150
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 Shared00.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact269 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact270 : ¬(PreconnectedSpace (sp7)) :=
  have _h585 : Nonempty (CofiniteTopology ℕ) := condition214
  have _h586 : Nonempty TopologyByExample.Appert := condition150
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact271 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact272 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic82 _ _ _ fact270 fact271 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact273 : ¬(DiscreteTopology (sp7)) :=
  propLogic83 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact274 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact270 fact273 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact275 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic38 _ _ _ Shared02.fact55 Shared00.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact276 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic83 _ _ _ Shared00.fact29 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact277 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h600 : Nontrivial (CofiniteTopology ℕ) := condition210
  have _h601 : Nonempty TopologyByExample.Appert := condition150
  propLogic86 _ _ _ _ Shared02.fact50 Shared00.fact18 fact251 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact278 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact279 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h606 : Nontrivial (CofiniteTopology ℕ) := condition210
  have _h607 : Nonempty TopologyByExample.Appert := condition150
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact60 fact163 Shared02.fact50 Shared00.fact18 fact164 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact280 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact281 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact282 : T1Space (sp7) :=
  propLogic87 _ _ _ Shared02.fact37 Shared00.fact4 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact283 : ¬(T2Space (sp7)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact284 : ¬(CompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared00.fact12 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact285 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic83 _ _ _ Shared00.fact28 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact286 : ¬(Finite (sp7)) :=
  propLogic83 _ _ _ Shared00.fact8 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact287 : T0Space (sp7) :=
  propLogic87 _ _ _ Shared02.fact38 Shared00.fact32 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact288 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert) :=
  propLogic21 _ _ _ Shared00.fact1 Shared00.fact6 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact289 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Appert)))
private theorem fact290 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact289 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.Appert)))
private theorem fact291 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic84 _ _ _ Shared00.fact21 Shared00.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact292 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic4 _ _ Shared00.fact29 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
private theorem fact293 : ¬(Subsingleton TopologyByExample.Appert) :=
  propLogic4 _ _ Shared00.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact294 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert) :=
  propLogic41 _ _ _ fact251 fact293 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Appert)))
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨Shared01.fact33, Shared01.fact22, Shared01.fact20, Shared01.fact8, Shared01.fact21, Shared01.fact11, Shared01.fact26, fact1, fact2, fact3, Shared01.fact27, Shared01.fact32, Shared01.fact29, Shared01.fact0, fact4, fact0, Shared01.fact36, Shared01.fact37, Shared01.fact10, fact5, Shared01.fact31, Shared01.fact7, Shared01.fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false Shared01.fact33) (dec_false Shared01.fact22) (dec_false Shared01.fact20) (dec_false Shared01.fact8) (dec_false Shared01.fact21) (dec_false Shared01.fact11) (dec_true Shared01.fact26) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_true Shared01.fact27) (dec_true Shared01.fact32) (dec_false Shared01.fact29) (dec_true Shared01.fact0) (dec_true fact4) (dec_true fact0) (dec_true Shared01.fact36) (dec_true Shared01.fact37) (dec_false Shared01.fact10) (dec_false fact5) (dec_true Shared01.fact31) (dec_false Shared01.fact7) (dec_false Shared01.fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, Shared01.fact4, realises5⟩
-- 00000000000010101100100: sum(open-rigid-dendrite, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact6, fact7, fact8, fact9, fact10, fact11, fact14, fact15, fact19, fact21, fact22, fact23, fact24, fact25, fact27, fact28, fact29, fact30, fact31, fact17, fact32, fact20, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  Core.mk_realises 1265664 (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact14) (dec_false fact15) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_true fact27) (dec_false fact28) (dec_true fact29) (dec_true fact30) (dec_false fact31) (dec_false fact17) (dec_true fact32) (dec_false fact20) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact34, realises91⟩
-- 00000000001000100000000: sum(alexandroff-duplicate-cantor, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact36, fact38, fact40, fact42, fact44, fact45, fact52, fact56, fact60, fact63, fact65, fact67, fact69, fact70, fact74, fact76, fact55, fact77, fact78, fact58, fact82, fact62, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact45) (dec_false fact52) (dec_false fact56) (dec_false fact60) (dec_false fact63) (dec_true fact65) (dec_false fact67) (dec_false fact69) (dec_false fact70) (dec_true fact74) (dec_false fact76) (dec_false fact55) (dec_false fact77) (dec_false fact78) (dec_false fact58) (dec_false fact82) (dec_false fact62) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact54, realises95⟩
-- 00000000001000101000000: sum(alexandroff-duplicate-cantor, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact85, fact86, fact87, fact88, fact89, fact90, fact96, fact97, fact100, fact102, fact103, fact104, fact105, fact106, fact108, fact110, fact112, fact113, fact114, fact98, fact115, fact101, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (82944 : Nat).testBit i.val) :=
  Core.mk_realises 82944 (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact96) (dec_false fact97) (dec_false fact100) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact108) (dec_false fact110) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact98) (dec_false fact115) (dec_false fact101) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (82944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact117, realises96⟩
-- 00000000001111101100100: sum(baire-metric-c, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) := ⟨fact118, fact119, fact120, fact121, fact122, fact123, fact125, fact126, fact127, fact130, fact131, fact132, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact128, fact142, fact129, fact143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)) = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  Core.mk_realises 1276928 (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_true fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_true fact139) (dec_true fact140) (dec_false fact141) (dec_false fact128) (dec_true fact142) (dec_false fact129) (dec_false fact143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)), inferInstance, fact144, realises119⟩
-- 00000100000010001100000: sum(open-rigid-dendrite, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) := ⟨fact145, fact146, fact147, fact148, fact149, fact151, fact152, fact153, fact156, fact158, fact159, fact160, fact161, fact162, fact165, fact166, fact167, fact168, fact169, fact154, fact170, fact157, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (200736 : Nat).testBit i.val) :=
  Core.mk_realises 200736 (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_true fact168) (dec_false fact169) (dec_false fact154) (dec_false fact170) (dec_false fact157) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)), inferInstance, fact172, realises128⟩
-- 00000100001000100010000: sum(four-point-crown, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact173, fact174, fact175, fact176, fact177, fact182, fact183, fact186, fact190, fact192, fact193, fact194, fact195, fact196, fact198, fact200, fact185, fact201, fact202, fact188, fact203, fact191, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (279584 : Nat).testBit i.val) :=
  Core.mk_realises 279584 (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact182) (dec_false fact183) (dec_false fact186) (dec_false fact190) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact198) (dec_false fact200) (dec_false fact185) (dec_false fact201) (dec_true fact202) (dec_false fact188) (dec_false fact203) (dec_false fact191) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (279584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, fact184, realises140⟩
-- 00000100001000101010000: sum(cofinite-naturals, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact205, fact206, fact207, fact208, fact209, fact211, fact212, fact213, fact217, fact219, fact220, fact221, fact222, fact223, fact225, fact227, fact228, fact229, fact230, fact215, fact231, fact218, fact232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (345120 : Nat).testBit i.val) :=
  Core.mk_realises 345120 (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact217) (dec_false fact219) (dec_true fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_true fact225) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_true fact230) (dec_false fact215) (dec_false fact231) (dec_false fact218) (dec_false fact232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (345120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, fact233, realises141⟩
-- 00000100001010000000000: sum(four-point-crown, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) := ⟨fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact243, fact246, fact248, fact249, fact250, fact252, fact253, fact255, fact257, fact242, fact258, fact259, fact244, fact260, fact247, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (5152 : Nat).testBit i.val) :=
  Core.mk_realises 5152 (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact243) (dec_false fact246) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_true fact252) (dec_false fact253) (dec_false fact255) (dec_false fact257) (dec_false fact242) (dec_false fact258) (dec_false fact259) (dec_false fact244) (dec_false fact260) (dec_false fact247) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)), inferInstance, fact241, realises143⟩
-- 00000100001010001000000: sum(cofinite-naturals, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact272, fact274, fact275, fact276, fact277, fact278, fact279, fact281, fact282, fact283, fact284, fact270, fact285, fact273, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (70688 : Nat).testBit i.val) :=
  Core.mk_realises 70688 (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact272) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_false fact279) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact270) (dec_false fact285) (dec_false fact273) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70688 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)), inferInstance, fact287, realises145⟩
-- 00000100001010001100000: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(TopologyByExample.RigidSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert)) ∧ (T1Space TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(PreconnectedSpace TopologyByExample.Appert)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert)) ∧ (¬(DiscreteTopology TopologyByExample.Appert)) ∧ (¬(Finite TopologyByExample.Appert)) := ⟨Shared00.fact31, Shared00.fact24, Shared00.fact23, Shared00.fact9, Shared00.fact33, Shared00.fact13, fact288, fact289, fact290, fact291, Shared00.fact22, Shared00.fact29, fact251, fact292, fact164, fact294, Shared00.fact4, Shared00.fact3, Shared00.fact12, Shared00.fact21, Shared00.fact28, Shared00.fact6, Shared00.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (201760 : Nat).testBit i.val) :=
  Core.mk_realises 201760 (dec_false Shared00.fact31) (dec_false Shared00.fact24) (dec_false Shared00.fact23) (dec_false Shared00.fact9) (dec_false Shared00.fact33) (dec_true Shared00.fact13) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true Shared00.fact22) (dec_false Shared00.fact29) (dec_true fact251) (dec_false fact292) (dec_false fact164) (dec_false fact294) (dec_true Shared00.fact4) (dec_true Shared00.fact3) (dec_false Shared00.fact12) (dec_false Shared00.fact21) (dec_false Shared00.fact28) (dec_false Shared00.fact6) (dec_false Shared00.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Appert), inferInstance, Shared00.fact32, realises147⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
