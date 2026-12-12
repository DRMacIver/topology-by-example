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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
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
private noncomputable abbrev sp8 := (ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)
private noncomputable abbrev sp9 := (ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)
private noncomputable abbrev sp10 := (TopologyByExample.Appert) × (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic34 _ _ _ Shared01.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared01.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared01.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared01.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared01.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic34 _ _ _ Shared01.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h14 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h16 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h16
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h15 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h17 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact193 Shared01.fact50 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h23 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h23
private theorem fact11 : ¬(PreconnectedSpace (sp4)) :=
  have _h24 : Nonempty TopologyByExample.OpenRigidDendrite := condition10
  have _h25 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp4)) :=
  propLogic37 _ _ _ Shared01.fact28 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h35 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h36 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  propLogic38 _ _ _ _ Shared03.fact193 Shared01.fact50 Shared03.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h41 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h42 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  propLogic94 _ _ _ _ Shared03.fact193 Shared01.fact50 Shared03.fact210 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact213 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact20 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic37 _ _ _ Shared01.fact25 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic45 _ _ fact20 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact23 : T1Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact194 Shared01.fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact24 : T2Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact189 Shared01.fact11 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact25 : ¬(CompactSpace (sp4)) :=
  propLogic37 _ _ _ Shared01.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic39 _ _ _ Shared03.fact211 Shared01.fact39 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact27 : ¬(Finite (sp4)) :=
  propLogic37 _ _ _ Shared01.fact32 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact28 : T0Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact214 Shared01.fact44 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic80 _ _ Shared02.fact146 («conditional_rule.alexandroff-duplicate-rigid» (X := (ℕ → Bool)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic95 _ _ _ fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact31 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic80 _ _ Shared02.fact130 («conditional_rule.alexandroff-duplicate-finite-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ _ fact31 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic80 _ _ Shared02.fact127 («conditional_rule.alexandroff-duplicate-countable-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ _ fact33 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic80 _ _ Shared02.fact111 («conditional_rule.alexandroff-duplicate-abelian-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ _ fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic80 _ _ Shared02.fact129 («conditional_rule.alexandroff-duplicate-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ _ fact37 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact39 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic34 _ _ _ Shared01.fact215 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact40 : TotallySeparatedSpace Bool :=
  propLogic96 _ _ _ Shared03.fact151 Shared03.fact135 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
private theorem fact41 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic42 _ _ fact40 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact42 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic73 _ _ fact41 («conditional_rule.alexandroff-duplicate-totally-separated» (X := (ℕ → Bool)))
private theorem fact43 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h95 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h97 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h97
private theorem fact46 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h96 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  have _h98 : Nontrivial TopologyByExample.RightOrderIntegers := condition45
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ fact43 Shared01.fact220 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact47 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic73 _ _ Shared02.fact108 («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → Bool)))
private theorem fact48 : T0Space (sp1) :=
  propLogic39 _ _ _ fact47 Shared01.fact226 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact49 : ¬(T1Space (sp1)) :=
  propLogic37 _ _ _ Shared01.fact227 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h111 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h111
private theorem fact52 : ¬(PreconnectedSpace (sp1)) :=
  have _h110 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  have _h112 : Nonempty TopologyByExample.RightOrderIntegers := condition51
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact53 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic37 _ _ _ Shared01.fact229 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact54 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact52 fact53 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact55 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic82 _ _ Shared02.fact110 («conditional_rule.alexandroff-duplicate-discrete» (X := (ℕ → Bool)))
private theorem fact56 : ¬(DiscreteTopology (sp1)) :=
  propLogic91 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact57 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic93 _ _ _ fact52 fact56 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact58 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 _ _ Shared02.fact131 (fun _ ↦ «conditional_rule.alexandroff-duplicate-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem fact59 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic2 _ _ _ fact58 Shared01.fact223 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact60 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic98 _ _ _ Shared02.fact150 Shared02.fact110 («conditional_rule.alexandroff-duplicate-open-orbits» (X := (ℕ → Bool)))
private theorem fact61 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic91 _ _ _ fact60 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic80 _ _ Shared02.fact133 («conditional_rule.alexandroff-duplicate-homeomorphism-fixed-point-property» (X := (ℕ → Bool)))
private theorem fact63 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic99 _ _ _ fact62 Shared01.fact225 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact64 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact65 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic91 _ _ _ fact64 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact66 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
private theorem fact67 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic9 _ _ fact66 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact68 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic91 _ _ _ fact67 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact69 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic45 _ _ fact68 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact70 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic37 _ _ _ Shared01.fact219 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact72 : ¬(T2Space (sp1)) :=
  propLogic37 _ _ _ Shared01.fact228 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact73 : ¬(CompactSpace (sp1)) :=
  propLogic37 _ _ _ Shared01.fact214 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : LindelofSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared02.fact145 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
private theorem fact75 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic73 _ _ fact74 («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
private theorem fact76 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic21 _ _ _ fact75 fact67 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact77 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic91 _ _ _ fact76 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact78 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic82 _ _ Shared02.fact128 («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
private theorem fact79 : ¬(Finite (sp1)) :=
  propLogic91 _ _ _ fact78 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact80 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic95 _ _ _ fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact81 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ fact31 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact82 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ fact33 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact83 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact84 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ _ fact37 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact85 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic34 _ _ _ Shared02.fact163 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact86 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
private theorem fact87 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic9 _ _ fact66 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact88 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic28 _ _ _ fact75 fact87 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact89 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic29 _ _ _ fact86 fact88 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h186 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h186
  have h185 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h186
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h185
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h184 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  have _h187 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition90
  propLogic100 _ _ _ fact89 Shared02.fact174 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact93 : ¬(PreconnectedSpace (sp0)) :=
  have _h193 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  have _h194 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition90
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic37 _ _ _ Shared02.fact175 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact93 fact94 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact96 : ¬(DiscreteTopology (sp0)) :=
  propLogic91 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic93 _ _ _ fact93 fact96 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact98 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic2 _ _ _ fact58 Shared02.fact172 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact99 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic91 _ _ _ fact60 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact100 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic99 _ _ _ fact62 Shared02.fact173 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact101 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ fact64 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact102 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic45 _ _ fact67 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h1 := h1))
private theorem fact103 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic2 _ _ _ fact102 Shared02.fact170 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact104 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic37 _ _ _ Shared02.fact169 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact106 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic73 _ _ Shared02.fact150 («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → Bool)))
private theorem fact107 : T1Space (sp0) :=
  propLogic39 _ _ _ fact106 Shared02.fact158 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact108 : ¬(T2Space (sp0)) :=
  propLogic37 _ _ _ Shared02.fact161 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact109 : ¬(CompactSpace (sp0)) :=
  propLogic37 _ _ _ Shared02.fact162 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic91 _ _ _ fact76 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact111 : ¬(Finite (sp0)) :=
  propLogic91 _ _ _ fact78 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact112 : T0Space (sp0) :=
  propLogic39 _ _ _ fact47 Shared02.fact164 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact113 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic101 _ _ _ Shared01.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact114 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic101 _ _ _ Shared01.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact115 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic101 _ _ _ Shared01.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact116 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic101 _ _ _ Shared01.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact117 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic101 _ _ _ Shared01.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact118 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic101 _ _ _ Shared01.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty (ℕ → Bool) := by
  have h247 : Nonempty (ℕ → Bool) := inferInstance
  exact h247
private theorem fact120 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h246 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  have _h248 : Nonempty (ℕ → Bool) := condition119
  propLogic102 _ _ _ _ _ Shared01.fact37 Shared02.fact136 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact122 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact121 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact123 : ¬(PreconnectedSpace (sp8)) :=
  have _h256 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  have _h257 : Nonempty (ℕ → Bool) := condition119
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact124 : ¬(DiscreteTopology (sp8)) :=
  propLogic103 _ _ _ Shared01.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact125 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic93 _ _ _ fact123 fact124 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact126 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic24 _ _ _ Shared01.fact34 Shared02.fact131 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact127 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic104 _ _ _ Shared01.fact40 Shared02.fact140 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact128 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  propLogic105 _ _ _ Shared01.fact36 Shared02.fact133 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact129 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic104 _ _ _ Shared01.fact42 Shared02.fact104 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact130 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic24 _ _ _ Shared01.fact26 Shared02.fact122 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact132 : T1Space (sp8) :=
  propLogic104 _ _ _ Shared01.fact46 Shared02.fact150 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact133 : T2Space (sp8) :=
  propLogic104 _ _ _ Shared01.fact11 Shared02.fact117 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact134 : ¬(CompactSpace (sp8)) :=
  propLogic103 _ _ _ Shared01.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact135 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic104 _ _ _ Shared01.fact39 Shared02.fact139 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(Finite (sp8)) :=
  propLogic103 _ _ _ Shared01.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact137 : T0Space (sp8) :=
  propLogic104 _ _ _ Shared01.fact44 Shared02.fact108 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic101 _ _ _ Shared01.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact139 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic101 _ _ _ Shared01.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact140 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic101 _ _ _ Shared01.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact141 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic101 _ _ _ Shared01.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact142 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic101 _ _ _ Shared01.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact143 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  propLogic101 _ _ _ Shared01.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nonempty Unit := by
  have h300 : Nonempty Unit := inferInstance
  exact h300
private theorem fact145 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h299 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  have _h301 : Nonempty Unit := condition144
  propLogic106 _ _ _ Shared01.fact38 Shared00.fact169 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact146 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact147 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic9 _ _ fact146 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp9)))
private theorem fact148 : ¬(PreconnectedSpace (sp9)) :=
  have _h309 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  have _h310 : Nonempty Unit := condition144
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact149 : ¬(DiscreteTopology (sp9)) :=
  propLogic103 _ _ _ Shared01.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact150 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic93 _ _ _ fact148 fact149 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact151 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic24 _ _ _ Shared01.fact34 Shared00.fact167 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact152 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic104 _ _ _ Shared01.fact40 Shared00.fact171 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition153 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h321 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h321
private theorem fact154 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → WithDiscreteTopology ℝ)) :=
  have _h322 : Nontrivial (WithDiscreteTopology ℝ) := condition153
  propLogic107 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
private theorem fact155 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h324 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition7
  have _h325 : Nonempty Unit := condition144
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 fact154 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact156 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) :=
  propLogic104 _ _ _ Shared01.fact42 Shared00.fact175 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic24 _ _ _ Shared01.fact26 Shared00.fact162 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact158 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact146 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact159 : T1Space (sp9) :=
  propLogic104 _ _ _ Shared01.fact46 Shared00.fact178 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact160 : T2Space (sp9) :=
  propLogic104 _ _ _ Shared01.fact11 Shared00.fact177 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact161 : ¬(CompactSpace (sp9)) :=
  propLogic103 _ _ _ Shared01.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact162 : TopologicalSpace.MetrizableSpace (sp9) :=
  propLogic104 _ _ _ Shared01.fact39 Shared00.fact170 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact163 : ¬(Finite (sp9)) :=
  propLogic103 _ _ _ Shared01.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact164 : T0Space (sp9) :=
  propLogic104 _ _ _ Shared01.fact44 Shared00.fact176 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact165 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic109 _ _ _ Shared02.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact166 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic109 _ _ _ Shared02.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact167 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic109 _ _ _ Shared02.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact168 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic109 _ _ _ Shared02.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact169 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic109 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition170 : Nonempty TopologyByExample.Appert := by
  have h357 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h357
private theorem fact171 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h356 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h358 : Nonempty TopologyByExample.Appert := condition170
  propLogic110 _ _ _ _ _ Shared03.fact193 Shared02.fact18 Shared03.fact190 Shared02.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact172 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h361 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h362 : Nonempty TopologyByExample.Appert := condition170
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact193 Shared02.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact174 : ¬(PreconnectedSpace (sp5)) :=
  have _h368 : Nonempty TopologyByExample.OpenRigidDendrite := condition10
  have _h369 : Nonempty TopologyByExample.Appert := condition170
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact175 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic103 _ _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact176 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact174 fact175 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact177 : ¬(DiscreteTopology (sp5)) :=
  propLogic112 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact178 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic93 _ _ _ fact174 fact177 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact179 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h379 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h380 : Nonempty TopologyByExample.Appert := condition170
  propLogic38 _ _ _ _ Shared03.fact193 Shared02.fact18 Shared03.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact180 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact181 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h385 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h386 : Nonempty TopologyByExample.Appert := condition170
  propLogic94 _ _ _ _ Shared03.fact193 Shared02.fact18 Shared03.fact210 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact182 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact32 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact183 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic0 _ _ Shared02.fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
private theorem fact184 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert) :=
  propLogic32 _ _ _ Shared02.fact16 Shared02.fact6 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h395 : Nontrivial TopologyByExample.OpenRigidDendrite := condition6
  have _h396 : Nonempty TopologyByExample.Appert := condition170
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact198 fact183 Shared03.fact193 Shared02.fact18 fact184 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact186 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact187 : T1Space (sp5) :=
  propLogic104 _ _ _ Shared03.fact194 Shared02.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact188 : T2Space (sp5) :=
  propLogic104 _ _ _ Shared03.fact189 Shared02.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact189 : ¬(CompactSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact190 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic112 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact191 : ¬(Finite (sp5)) :=
  propLogic112 _ _ _ Shared02.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact192 : T0Space (sp5) :=
  propLogic104 _ _ _ Shared03.fact214 Shared02.fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic109 _ _ _ fact29 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact194 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact31 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact195 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact33 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact196 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact197 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact37 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact198 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic73 _ _ Shared02.fact114 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
private theorem fact199 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic73 _ _ Shared02.fact117 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
private theorem fact200 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic12 _ _ _ fact198 fact199 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nontrivial TopologyByExample.FourPointCrown := by
  have h429 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h429
private theorem fact202 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h430 : Nontrivial TopologyByExample.FourPointCrown := condition201
  have _h431 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  propLogic110 _ _ _ _ _ Shared03.fact167 fact43 Shared03.fact161 fact200 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h434 : Nontrivial TopologyByExample.FourPointCrown := condition201
  have _h435 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact167 fact43 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact204 : T0Space (sp2) :=
  propLogic104 _ _ _ Shared03.fact162 fact47 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact205 : ¬(T1Space (sp2)) :=
  propLogic103 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic1 _ _ _ fact204 fact205 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty TopologyByExample.FourPointCrown := by
  have h445 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h445
private theorem fact208 : ¬(PreconnectedSpace (sp2)) :=
  have _h446 : Nonempty TopologyByExample.FourPointCrown := condition207
  have _h447 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact209 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic103 _ _ _ Shared03.fact181 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact210 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact208 fact209 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact211 : ¬(DiscreteTopology (sp2)) :=
  propLogic112 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact212 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact208 fact211 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact213 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic24 _ _ _ Shared03.fact173 fact58 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact214 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic112 _ _ _ fact60 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact215 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic105 _ _ _ Shared03.fact174 fact62 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact216 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic112 _ _ _ fact64 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact217 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic112 _ _ _ fact67 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact218 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic45 _ _ fact217 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact219 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic103 _ _ _ Shared03.fact166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact220 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact221 : ¬(T2Space (sp2)) :=
  propLogic103 _ _ _ Shared03.fact170 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact222 : CompactSpace (sp2) :=
  propLogic104 _ _ _ Shared03.fact160 fact198 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic112 _ _ _ fact76 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact224 : ¬(Finite (sp2)) :=
  propLogic112 _ _ _ fact78 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact225 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic34 _ _ _ fact29 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact226 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic34 _ _ _ fact31 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact227 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic34 _ _ _ fact33 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact228 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic34 _ _ _ fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact229 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic34 _ _ _ fact37 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nontrivial (CofiniteTopology ℕ) := by
  have h492 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h492
  have h491 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h492
    exact (inferInstance))
  exact h491
private theorem fact231 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h493 : Nontrivial (CofiniteTopology ℕ) := condition230
  have _h494 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  propLogic36 _ _ _ _ _ Shared03.fact41 fact43 Shared03.fact34 fact200 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact232 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h497 : Nontrivial (CofiniteTopology ℕ) := condition230
  have _h498 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 fact43 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact233 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition234 : Nonempty (CofiniteTopology ℕ) := by
  have h505 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h505
  have h504 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h505
    exact (inferInstance))
  exact h504
private theorem fact235 : ¬(PreconnectedSpace (sp3)) :=
  have _h506 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h507 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition44
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact236 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact53 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact237 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact235 fact236 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact238 : ¬(DiscreteTopology (sp3)) :=
  propLogic37 _ _ _ fact55 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact239 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic93 _ _ _ fact235 fact238 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact240 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic2 _ _ _ Shared03.fact46 fact58 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact241 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic37 _ _ _ fact60 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact242 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic99 _ _ _ Shared03.fact47 fact62 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact243 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic37 _ _ _ fact64 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact244 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic37 _ _ _ fact67 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact245 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic45 _ _ fact244 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact246 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact247 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact246 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact248 : T1Space (sp3) :=
  propLogic39 _ _ _ Shared03.fact28 fact106 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact249 : ¬(T2Space (sp3)) :=
  propLogic91 _ _ _ Shared03.fact48 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact250 : CompactSpace (sp3) :=
  propLogic39 _ _ _ Shared03.fact33 fact198 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact251 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic37 _ _ _ fact76 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact252 : ¬(Finite (sp3)) :=
  propLogic37 _ _ _ fact78 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact253 : T0Space (sp3) :=
  propLogic39 _ _ _ Shared03.fact29 fact47 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact254 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic109 _ _ _ Shared02.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact255 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared02.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact256 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared02.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact257 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared02.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact258 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact259 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h555 : Nontrivial TopologyByExample.FourPointCrown := condition201
  have _h556 : Nonempty TopologyByExample.Appert := condition170
  propLogic110 _ _ _ _ _ Shared03.fact167 Shared02.fact18 Shared03.fact161 Shared02.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact260 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h559 : Nontrivial TopologyByExample.FourPointCrown := condition201
  have _h560 : Nonempty TopologyByExample.Appert := condition170
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact167 Shared02.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact261 : T0Space (sp6) :=
  propLogic104 _ _ _ Shared03.fact162 Shared02.fact33 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact262 : ¬(T1Space (sp6)) :=
  propLogic103 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic1 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact264 : ¬(PreconnectedSpace (sp6)) :=
  have _h570 : Nonempty TopologyByExample.FourPointCrown := condition207
  have _h571 : Nonempty TopologyByExample.Appert := condition170
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact181 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact266 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact264 fact265 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact267 : ¬(DiscreteTopology (sp6)) :=
  propLogic112 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact268 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic93 _ _ _ fact264 fact267 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact269 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic24 _ _ _ Shared03.fact173 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact270 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic112 _ _ _ Shared02.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact271 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert :=
  propLogic0 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Appert)))
private theorem fact272 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h587 : Nontrivial TopologyByExample.FourPointCrown := condition201
  have _h588 : Nonempty TopologyByExample.Appert := condition170
  propLogic94 _ _ _ _ Shared03.fact167 Shared02.fact18 fact271 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact273 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic112 _ _ _ Shared02.fact32 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact274 : TopologicalSpace.SeparableSpace TopologyByExample.FourPointCrown :=
  propLogic0 _ _ Shared03.fact178 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact275 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h595 : Nontrivial TopologyByExample.FourPointCrown := condition201
  have _h596 : Nonempty TopologyByExample.Appert := condition170
  propLogic113 _ _ _ _ _ _ _ _ _ _ _ fact274 fact183 Shared03.fact167 Shared02.fact18 fact184 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact276 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact277 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact278 : ¬(T2Space (sp6)) :=
  propLogic103 _ _ _ Shared03.fact170 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact279 : ¬(CompactSpace (sp6)) :=
  propLogic112 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact280 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic112 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact281 : ¬(Finite (sp6)) :=
  propLogic112 _ _ _ Shared02.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact282 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact283 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic34 _ _ _ Shared02.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact284 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic34 _ _ _ Shared02.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact285 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic34 _ _ _ Shared02.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact286 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic34 _ _ _ Shared02.fact34 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact287 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h621 : Nontrivial (CofiniteTopology ℕ) := condition230
  have _h622 : Nonempty TopologyByExample.Appert := condition170
  propLogic36 _ _ _ _ _ Shared03.fact41 Shared02.fact18 Shared03.fact34 Shared02.fact13 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact288 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h625 : Nontrivial (CofiniteTopology ℕ) := condition230
  have _h626 : Nonempty TopologyByExample.Appert := condition170
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared02.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact289 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact290 : ¬(PreconnectedSpace (sp7)) :=
  have _h632 : Nonempty (CofiniteTopology ℕ) := condition234
  have _h633 : Nonempty TopologyByExample.Appert := condition170
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact291 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact53 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact292 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact290 fact291 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact293 : ¬(DiscreteTopology (sp7)) :=
  propLogic37 _ _ _ Shared02.fact6 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact294 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ fact290 fact293 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact295 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic2 _ _ _ Shared03.fact46 Shared02.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact296 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact29 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact297 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h647 : Nontrivial (CofiniteTopology ℕ) := condition230
  have _h648 : Nonempty TopologyByExample.Appert := condition170
  propLogic94 _ _ _ _ Shared03.fact41 Shared02.fact18 fact271 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact298 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact32 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact299 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h653 : Nontrivial (CofiniteTopology ℕ) := condition230
  have _h654 : Nonempty TopologyByExample.Appert := condition170
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact51 fact183 Shared03.fact41 Shared02.fact18 fact184 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact300 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact301 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact302 : T1Space (sp7) :=
  propLogic39 _ _ _ Shared03.fact28 Shared02.fact4 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact303 : ¬(T2Space (sp7)) :=
  propLogic91 _ _ _ Shared03.fact48 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact304 : ¬(CompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact305 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic37 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact306 : ¬(Finite (sp7)) :=
  propLogic37 _ _ _ Shared02.fact8 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact307 : T0Space (sp7) :=
  propLogic39 _ _ _ Shared03.fact29 Shared02.fact33 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact308 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert) :=
  propLogic7 _ _ _ Shared02.fact1 Shared02.fact6 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact309 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Appert)))
private theorem fact310 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert) :=
  propLogic9 _ _ fact309 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.Appert)))
private theorem fact311 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic93 _ _ _ Shared02.fact21 Shared02.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact312 : ¬(Subsingleton TopologyByExample.Appert) :=
  propLogic9 _ _ Shared02.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact313 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert) :=
  propLogic31 _ _ _ fact271 fact312 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition314 : Nonempty ℕ := by
  have h687 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h687
  have h686 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h687
    exact (inferInstance))
  exact h686
private theorem fact315 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  have _h685 : Nonempty TopologyByExample.Appert := condition170
  have _h688 : Nonempty ℕ := condition314
  propLogic95 _ _ _ Shared02.fact31 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact316 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  have _h691 : Nonempty TopologyByExample.Appert := condition170
  have _h692 : Nonempty ℕ := condition314
  propLogic95 _ _ _ Shared02.fact24 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact317 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  have _h695 : Nonempty TopologyByExample.Appert := condition170
  have _h696 : Nonempty ℕ := condition314
  propLogic95 _ _ _ Shared02.fact23 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact318 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  have _h699 : Nonempty TopologyByExample.Appert := condition170
  have _h700 : Nonempty ℕ := condition314
  propLogic95 _ _ _ Shared02.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact319 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  have _h703 : Nonempty TopologyByExample.Appert := condition170
  have _h704 : Nonempty ℕ := condition314
  propLogic95 _ _ _ Shared02.fact34 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact320 : TopologyByExample.ScatteredSpace (sp10) :=
  propLogic2 _ _ _ Shared02.fact1 Shared03.fact113 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact321 : TopologyByExample.PSpace ℕ :=
  propLogic0 _ _ Shared03.fact90 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
private theorem fact322 : TopologyByExample.AnticompactSpace ℕ :=
  propLogic2 _ _ _ fact321 Shared03.fact118 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (ℕ)))
private theorem fact323 : TopologyByExample.AnticompactSpace (sp10) :=
  propLogic2 _ _ _ Shared02.fact10 fact322 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact324 : TopologyByExample.CompactOpenHomeoGroup (sp10) :=
  propLogic18 _ _ _ fact320 fact323 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp10)))
private theorem fact325 : ¬(DiscreteTopology (sp10)) :=
  have _h718 : Nonempty ℕ := condition314
  propLogic80 _ _ Shared02.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact326 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  propLogic7 _ _ _ fact320 fact325 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp10)))
private theorem fact327 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic4 _ _ fact326 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
private theorem fact328 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic9 _ _ fact327 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp10)))
private theorem fact329 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  have _h726 : Nonempty TopologyByExample.Appert := condition170
  have _h727 : Nonempty ℕ := condition314
  propLogic115 _ _ _ _ _ Shared03.fact105 Shared03.fact123 («conditional_rule.product-not-uniquely-homogeneous» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact330 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic2 _ _ _ Shared02.fact22 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact331 : ¬(TopologyByExample.OpenOrbitsSpace (sp10)) :=
  propLogic8 _ _ _ fact320 fact325 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp10)))
private theorem fact332 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  have _h734 : Nonempty TopologyByExample.Appert := condition170
  have _h735 : Nonempty ℕ := condition314
  propLogic34 _ _ _ Shared03.fact107 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact333 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp10)) :=
  propLogic9 _ _ fact331 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp10)))
private theorem fact334 : Countable (sp10) :=
  propLogic2 _ _ _ Shared02.fact16 Shared03.fact100 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic32 _ _ _ fact334 fact325 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp10)) (h2 := h2))
private theorem fact336 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp10)))
private theorem fact337 : T1Space (sp10) :=
  propLogic2 _ _ _ Shared02.fact4 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact338 : T2Space (sp10) :=
  propLogic2 _ _ _ Shared02.fact3 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact339 : ¬(CompactSpace (sp10)) :=
  have _h750 : Nonempty TopologyByExample.Appert := condition170
  have _h751 : Nonempty ℕ := condition314
  propLogic91 _ _ _ Shared02.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact340 : ¬(PreconnectedSpace (sp10)) :=
  have _h754 : Nonempty TopologyByExample.Appert := condition170
  have _h755 : Nonempty ℕ := condition314
  propLogic91 _ _ _ Shared02.fact21 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact341 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  have _h758 : Nonempty TopologyByExample.Appert := condition170
  have _h759 : Nonempty ℕ := condition314
  propLogic91 _ _ _ Shared02.fact28 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact342 : ¬(Finite (sp10)) :=
  have _h762 : Nonempty TopologyByExample.Appert := condition170
  have _h763 : Nonempty ℕ := condition314
  propLogic91 _ _ _ Shared02.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
private theorem fact343 : T0Space (sp10) :=
  propLogic2 _ _ _ Shared02.fact33 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ)))
-- 00000000000010101100100: sum(open-rigid-dendrite, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact8, fact9, fact13, fact15, fact16, fact17, fact18, fact19, fact21, fact22, fact23, fact24, fact25, fact11, fact26, fact14, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  Core.mk_realises 1265664 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact8) (dec_false fact9) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_false fact25) (dec_false fact11) (dec_true fact26) (dec_false fact14) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact28, realises91⟩
-- 00000000001000100000000: sum(alexandroff-duplicate-cantor, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact30, fact32, fact34, fact36, fact38, fact39, fact46, fact50, fact54, fact57, fact59, fact61, fact63, fact65, fact69, fact71, fact49, fact72, fact73, fact52, fact77, fact56, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact39) (dec_false fact46) (dec_false fact50) (dec_false fact54) (dec_false fact57) (dec_true fact59) (dec_false fact61) (dec_false fact63) (dec_false fact65) (dec_true fact69) (dec_false fact71) (dec_false fact49) (dec_false fact72) (dec_false fact73) (dec_false fact52) (dec_false fact77) (dec_false fact56) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact48, realises95⟩
-- 00000000001000101000000: sum(alexandroff-duplicate-cantor, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact91, fact92, fact95, fact97, fact98, fact99, fact100, fact101, fact103, fact105, fact107, fact108, fact109, fact93, fact110, fact96, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (82944 : Nat).testBit i.val) :=
  Core.mk_realises 82944 (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact91) (dec_false fact92) (dec_false fact95) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact103) (dec_false fact105) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact93) (dec_false fact110) (dec_false fact96) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (82944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact112, realises96⟩
-- 00000000001101101100100: sum(baire-metric-c, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) := ⟨fact113, fact114, fact115, fact116, fact117, fact118, fact120, fact121, fact122, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact123, fact135, fact124, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1272832 : Nat).testBit i.val) :=
  Core.mk_realises 1272832 (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact125) (dec_true fact126) (dec_true fact127) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_false fact131) (dec_true fact132) (dec_true fact133) (dec_false fact134) (dec_false fact123) (dec_true fact135) (dec_false fact124) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272832 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)), inferInstance, fact137, realises114⟩
-- 00000000001111101100100: sum(baire-metric-c, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) := ⟨fact138, fact139, fact140, fact141, fact142, fact143, fact145, fact146, fact147, fact150, fact151, fact152, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact148, fact162, fact149, fact163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)) = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  Core.mk_realises 1276928 (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact150) (dec_true fact151) (dec_true fact152) (dec_true fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact148) (dec_true fact162) (dec_false fact149) (dec_false fact163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)), inferInstance, fact164, realises119⟩
-- 00000100000010001100000: sum(open-rigid-dendrite, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) := ⟨fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact173, fact176, fact178, fact179, fact180, fact181, fact182, fact185, fact186, fact187, fact188, fact189, fact174, fact190, fact177, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (200736 : Nat).testBit i.val) :=
  Core.mk_realises 200736 (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact176) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact174) (dec_false fact190) (dec_false fact177) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)), inferInstance, fact192, realises128⟩
-- 00000100001000100010000: sum(four-point-crown, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact193, fact194, fact195, fact196, fact197, fact202, fact203, fact206, fact210, fact212, fact213, fact214, fact215, fact216, fact218, fact220, fact205, fact221, fact222, fact208, fact223, fact211, fact224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (279584 : Nat).testBit i.val) :=
  Core.mk_realises 279584 (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact202) (dec_false fact203) (dec_false fact206) (dec_false fact210) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true fact218) (dec_false fact220) (dec_false fact205) (dec_false fact221) (dec_true fact222) (dec_false fact208) (dec_false fact223) (dec_false fact211) (dec_false fact224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (279584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, fact204, realises140⟩
-- 00000100001000101010000: sum(cofinite-naturals, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness141 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact225, fact226, fact227, fact228, fact229, fact231, fact232, fact233, fact237, fact239, fact240, fact241, fact242, fact243, fact245, fact247, fact248, fact249, fact250, fact235, fact251, fact238, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises141 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (345120 : Nat).testBit i.val) :=
  Core.mk_realises 345120 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact245) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_true fact250) (dec_false fact235) (dec_false fact251) (dec_false fact238) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow141 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (345120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, fact253, realises141⟩
-- 00000100001010000000000: sum(four-point-crown, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness143 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact263, fact266, fact268, fact269, fact270, fact272, fact273, fact275, fact277, fact262, fact278, fact279, fact264, fact280, fact267, fact281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises143 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (5152 : Nat).testBit i.val) :=
  Core.mk_realises 5152 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact263) (dec_false fact266) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_true fact272) (dec_false fact273) (dec_false fact275) (dec_false fact277) (dec_false fact262) (dec_false fact278) (dec_false fact279) (dec_false fact264) (dec_false fact280) (dec_false fact267) (dec_false fact281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)), inferInstance, fact261, realises143⟩
-- 00000100001010001000000: sum(cofinite-naturals, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) := ⟨fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact292, fact294, fact295, fact296, fact297, fact298, fact299, fact301, fact302, fact303, fact304, fact290, fact305, fact293, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (70688 : Nat).testBit i.val) :=
  Core.mk_realises 70688 (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact292) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact290) (dec_false fact305) (dec_false fact293) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70688 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)), inferInstance, fact307, realises145⟩
-- 00000100001010001100000: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (¬(TopologyByExample.RigidSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert)) ∧ (T1Space TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(PreconnectedSpace TopologyByExample.Appert)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert)) ∧ (¬(DiscreteTopology TopologyByExample.Appert)) ∧ (¬(Finite TopologyByExample.Appert)) := ⟨Shared02.fact31, Shared02.fact24, Shared02.fact23, Shared02.fact9, Shared02.fact34, Shared02.fact13, fact308, fact309, fact310, fact311, Shared02.fact22, Shared02.fact29, fact271, Shared02.fact32, fact184, fact313, Shared02.fact4, Shared02.fact3, Shared02.fact12, Shared02.fact21, Shared02.fact28, Shared02.fact6, Shared02.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (201760 : Nat).testBit i.val) :=
  Core.mk_realises 201760 (dec_false Shared02.fact31) (dec_false Shared02.fact24) (dec_false Shared02.fact23) (dec_false Shared02.fact9) (dec_false Shared02.fact34) (dec_true Shared02.fact13) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true Shared02.fact22) (dec_false Shared02.fact29) (dec_true fact271) (dec_false Shared02.fact32) (dec_false fact184) (dec_false fact313) (dec_true Shared02.fact4) (dec_true Shared02.fact3) (dec_false Shared02.fact12) (dec_false Shared02.fact21) (dec_false Shared02.fact28) (dec_false Shared02.fact6) (dec_false Shared02.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Appert), inferInstance, Shared02.fact33, realises147⟩
-- 00000100001000001100000: product(appert-space, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ)))) := ⟨fact315, fact316, fact317, fact318, fact319, fact324, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact325, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow ((TopologyByExample.Appert) × (ℕ)) = (fun i ↦ (197664 : Nat).testBit i.val) :=
  Core.mk_realises 197664 (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact324) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact325) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ)), inferInstance, fact343, realises187⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
