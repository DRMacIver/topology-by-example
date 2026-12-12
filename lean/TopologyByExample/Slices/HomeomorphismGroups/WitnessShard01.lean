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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.BridgeClassical
import TopologyByExample.Theorems.BridgeTreeHomeoFixed
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.PolishSpacesClassic3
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)
private noncomputable abbrev sp1 := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)
private noncomputable abbrev sp2 := (TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev sp3 := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp4 := (TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp5 := (ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)
private noncomputable abbrev sp6 := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)
private noncomputable abbrev sp7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)
private noncomputable abbrev sp8 := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp9 := (ℕ → ℕ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact1 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact2 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic76 _ _ _ fact0 Shared00.fact11 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact4 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogic14 _ _ _ Shared00.fact13 Shared00.fact0 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact5 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic6 _ _ Shared03.fact31 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact6 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic86 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact7 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic86 _ _ _ Shared00.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic86 _ _ _ Shared00.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic86 _ _ _ Shared00.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact10 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic86 _ _ _ Shared00.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact11 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic86 _ _ _ Shared00.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition12 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h22 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h22
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition13 : Nonempty (ℕ → ℕ) := by
  have h24 : Nonempty (ℕ → ℕ) := inferInstance
  exact h24
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h23 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h25 : Nonempty (ℕ → ℕ) := condition13
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact230 Shared00.fact45 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition16 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h31 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h31
private theorem fact17 : ¬(PreconnectedSpace (sp8)) :=
  have _h32 : Nonempty TopologyByExample.OpenRigidDendrite := condition16
  have _h33 : Nonempty (ℕ → ℕ) := condition13
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact18 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact255 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact17 fact18 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact20 : ¬(DiscreteTopology (sp8)) :=
  propLogic91 _ _ _ Shared00.fact7 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact17 fact20 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact22 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h43 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h44 : Nonempty (ℕ → ℕ) := condition13
  propLogic93 _ _ _ _ Shared03.fact230 Shared00.fact45 Shared03.fact245 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact23 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact249 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact24 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h49 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h50 : Nonempty (ℕ → ℕ) := condition13
  propLogic94 _ _ _ _ Shared03.fact230 Shared00.fact45 Shared03.fact247 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic89 _ _ _ Shared03.fact250 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h55 : Nontrivial TopologyByExample.OpenRigidDendrite := condition12
  have _h56 : Nonempty (ℕ → ℕ) := condition13
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact235 Shared00.fact38 Shared03.fact230 Shared00.fact45 Shared03.fact239 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact28 : T1Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact231 Shared00.fact41 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact29 : T2Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact226 Shared00.fact42 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact30 : ¬(CompactSpace (sp8)) :=
  propLogic91 _ _ _ Shared00.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact31 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic95 _ _ _ Shared03.fact248 Shared00.fact33 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact32 : ¬(Finite (sp8)) :=
  propLogic91 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact33 : T0Space (sp8) :=
  propLogic95 _ _ _ Shared03.fact251 Shared00.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic86 _ _ _ Shared02.fact302 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared02.fact299 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact36 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared02.fact295 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact37 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared02.fact284 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared02.fact305 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact39 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic86 _ _ _ Shared02.fact290 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact40 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.biconnectedSpace
private theorem fact41 : PreconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h87 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h89 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h89
private theorem fact44 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h88 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition42
  have _h90 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition43
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact41 Shared02.fact306 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact45 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h96 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h96
private theorem fact47 : ¬(PreconnectedSpace (sp2)) :=
  have _h97 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := condition46
  have _h98 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition43
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact48 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_hasDispersionPoint
private theorem fact49 : ¬(Subsingleton TopologyByExample.BridgeProfiles.BaloghOnly) :=
  have _h104 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := condition46
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact50 : ¬(TotallyDisconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic32 _ _ _ fact41 fact49 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact51 : ¬(TotallySeparatedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact52 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic89 _ _ _ fact51 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact53 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact47 fact52 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact54 : ¬(SequentialSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BiconnectedBridgeTree.not_sequential
private theorem fact55 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic9 _ _ fact54 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact56 : ¬(DiscreteTopology TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact57 : ¬(DiscreteTopology (sp2)) :=
  propLogic89 _ _ _ fact56 («conditional_rule.sum-discrete» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact58 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact47 fact57 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact59 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h119 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition42
  have _h120 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition43
  propLogic93 _ _ _ _ fact41 Shared02.fact306 Shared02.fact300 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact60 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact301 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact61 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
private theorem fact62 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h125 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition42
  have _h126 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition43
  propLogic94 _ _ _ _ fact41 Shared02.fact306 fact61 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact63 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ Shared02.fact303 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact64 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BiconnectedBridgeTree.not_ccc
private theorem fact65 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact66 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic89 _ _ _ fact65 («conditional_rule.sum-separable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact67 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic66 _ _ fact66 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact68 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact69 : T2Space TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.t2Space
private theorem fact70 : T1Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact71 : T1Space (sp2) :=
  propLogic95 _ _ _ fact70 Shared02.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact72 : T2Space (sp2) :=
  propLogic95 _ _ _ fact69 Shared02.fact279 («conditional_rule.sum-t2» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact73 : ¬(CompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic119 _ _ _ _ fact69 fact40 fact49 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact74 : ¬(CompactSpace (sp2)) :=
  propLogic89 _ _ _ fact73 («conditional_rule.sum-compact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact75 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_countablyMetacompactSpace
private theorem fact76 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact77 : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact78 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic9 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact79 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic89 _ _ _ fact78 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact80 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.has_sequence
private theorem fact81 : ¬(Finite TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic71 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact82 : ¬(Finite (sp2)) :=
  propLogic89 _ _ _ fact81 («conditional_rule.sum-finite» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact83 : T0Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact84 : T0Space (sp2) :=
  propLogic95 _ _ _ fact83 Shared02.fact304 («conditional_rule.sum-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic102 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact86 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact87 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact88 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact89 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact90 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  propLogic102 _ _ _ Shared00.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nontrivial (CofiniteTopology ℕ) := by
  have h179 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h179
  have h178 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h179
    exact (inferInstance))
  exact h178
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h177 : Nonempty (ℕ → ℕ) := condition13
  have _h180 : Nontrivial (CofiniteTopology ℕ) := condition91
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact45 Shared01.fact14 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic9 _ _ fact92 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty (CofiniteTopology ℕ) := by
  have h188 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h188
  have h187 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h188
    exact (inferInstance))
  exact h187
private theorem fact95 : ¬(PreconnectedSpace (sp9)) :=
  have _h186 : Nonempty (ℕ → ℕ) := condition13
  have _h189 : Nonempty (CofiniteTopology ℕ) := condition94
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact96 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic113 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact97 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact95 fact96 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact98 : ¬(DiscreteTopology (sp9)) :=
  propLogic104 _ _ _ Shared00.fact7 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact99 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic92 _ _ _ fact95 fact98 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact100 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic80 _ _ _ Shared00.fact27 Shared01.fact19 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact101 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic105 _ _ _ Shared00.fact34 Shared01.fact18 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact102 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic106 _ _ _ Shared00.fact29 Shared01.fact20 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact103 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) :=
  propLogic105 _ _ _ Shared00.fact0 Shared01.fact0 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic121 _ _ _ _ _ _ _ Shared00.fact16 Shared01.fact9 Shared01.fact8 Shared01.fact4 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact105 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic113 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic9 _ _ fact105 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact107 : T1Space (sp9) :=
  propLogic105 _ _ _ Shared00.fact41 Shared01.fact1 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact108 : ¬(T2Space (sp9)) :=
  propLogic113 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact109 : ¬(CompactSpace (sp9)) :=
  propLogic104 _ _ _ Shared00.fact10 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic113 _ _ _ Shared01.fact22 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact111 : ¬(Finite (sp9)) :=
  propLogic104 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact112 : T0Space (sp9) :=
  propLogic105 _ _ _ Shared00.fact4 Shared01.fact2 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact113 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic102 _ _ _ Shared02.fact76 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact114 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact68 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact115 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact62 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact116 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact36 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact117 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact82 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact118 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  propLogic102 _ _ _ Shared02.fact53 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h237 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition120 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h239 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h239
private theorem fact121 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h238 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition119
  have _h240 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  propLogic103 _ _ _ _ _ Shared02.fact72 Shared02.fact111 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact122 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact121 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact123 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact124 : ¬(PreconnectedSpace (sp5)) :=
  have _h248 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition119
  have _h249 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact125 : ¬(DiscreteTopology (sp5)) :=
  propLogic104 _ _ _ Shared02.fact63 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact126 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact124 fact125 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact127 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic80 _ _ _ Shared02.fact69 Shared02.fact107 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact128 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic105 _ _ _ Shared02.fact75 Shared02.fact114 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact129 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic106 _ _ _ Shared02.fact71 Shared02.fact108 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact130 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic105 _ _ _ Shared02.fact77 Shared02.fact118 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact131 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic104 _ _ _ Shared02.fact60 («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact132 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic66 _ _ fact131 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact122 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact134 : T1Space (sp5) :=
  propLogic105 _ _ _ Shared02.fact81 Shared02.fact119 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact135 : T2Space (sp5) :=
  propLogic105 _ _ _ Shared02.fact46 Shared02.fact89 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact136 : ¬(CompactSpace (sp5)) :=
  propLogic104 _ _ _ Shared02.fact43 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic113 _ _ _ Shared02.fact113 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact138 : ¬(Finite (sp5)) :=
  propLogic104 _ _ _ Shared02.fact67 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact139 : T0Space (sp5) :=
  propLogic105 _ _ _ Shared02.fact79 Shared02.fact120 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact140 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact141 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic96 _ _ _ fact140 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact142 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared02.fact264 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact143 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared02.fact255 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared02.fact248 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact145 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared02.fact276 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact146 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact147 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact148 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact149 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact150 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BucketHandle.Space :=
  propLogic14 _ _ _ fact147 fact149 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.BucketHandle.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h295 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition152 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h297 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h297
private theorem fact153 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h296 : Nontrivial TopologyByExample.BucketHandle.Space := condition151
  have _h298 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition152
  propLogic115 _ _ _ _ _ fact146 Shared02.fact277 fact150 Shared02.fact252 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact154 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h301 : Nontrivial TopologyByExample.BucketHandle.Space := condition151
  have _h302 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition152
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ fact146 Shared02.fact277 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact155 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic9 _ _ fact154 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nonempty TopologyByExample.BucketHandle.Space := by
  have h308 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h308
private theorem fact157 : ¬(PreconnectedSpace (sp4)) :=
  have _h309 : Nonempty TopologyByExample.BucketHandle.Space := condition156
  have _h310 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition152
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact158 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact159 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ fact158 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact160 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic89 _ _ _ fact160 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact162 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact157 fact161 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact163 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact164 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ fact163 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact165 : ¬(DiscreteTopology (sp4)) :=
  propLogic89 _ _ _ fact164 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact166 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact157 fact165 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact167 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h326 : Nontrivial TopologyByExample.BucketHandle.Space := condition151
  have _h327 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition152
  propLogic93 _ _ _ _ fact146 Shared02.fact277 Shared02.fact266 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact168 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact169 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic76 _ _ _ fact146 fact168 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact170 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic89 _ _ _ fact169 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact171 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact172 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact173 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h336 : Nontrivial TopologyByExample.BucketHandle.Space := condition151
  have _h337 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition152
  propLogic94 _ _ _ _ fact146 Shared02.fact277 fact172 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact174 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic2 _ _ fact169 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact175 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic89 _ _ _ fact174 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact176 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact177 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact178 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic47 _ _ _ fact176 fact169 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact179 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h348 : Nontrivial TopologyByExample.BucketHandle.Space := condition151
  have _h349 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition152
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ fact177 Shared02.fact271 fact146 Shared02.fact277 fact178 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact180 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact155 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact181 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact149 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact182 : T1Space (sp4) :=
  propLogic95 _ _ _ fact181 Shared02.fact274 («conditional_rule.sum-t1» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact183 : T2Space (sp4) :=
  propLogic95 _ _ _ fact149 Shared02.fact251 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact184 : CompactSpace (sp4) :=
  propLogic95 _ _ _ fact147 Shared02.fact249 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact185 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ Shared02.fact269 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact186 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact187 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic9 _ _ fact186 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact188 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact189 : ¬(Finite (sp4)) :=
  propLogic89 _ _ _ fact188 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact190 : T0Space TopologyByExample.BucketHandle.Space :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact191 : T0Space (sp4) :=
  propLogic95 _ _ _ fact190 Shared02.fact273 («conditional_rule.sum-t0» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact192 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic86 _ _ _ Shared02.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact193 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact106 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact194 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact104 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact195 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic86 _ _ _ Shared02.fact95 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact196 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact197 : TotallySeparatedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic13 _ _ _ Shared02.fact100 Shared02.fact120 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact198 : TotallyDisconnectedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact199 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ _ Shared02.fact88 Shared02.fact89 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact200 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h390 : Nontrivial (CofiniteTopology ℕ) := condition91
  have _h391 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  propLogic115 _ _ _ _ _ Shared01.fact14 fact198 Shared01.fact7 fact199 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact201 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h394 : Nontrivial (CofiniteTopology ℕ) := condition91
  have _h395 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 fact198 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact202 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic9 _ _ fact201 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact203 : ¬(PreconnectedSpace (sp7)) :=
  have _h401 : Nonempty (CofiniteTopology ℕ) := condition94
  have _h402 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact204 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact205 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact203 fact204 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact206 : ¬(DiscreteTopology (sp7)) :=
  propLogic91 _ _ _ Shared02.fact105 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact207 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact203 fact206 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact208 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic19 _ _ _ Shared01.fact19 Shared02.fact107 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact209 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic95 _ _ _ Shared01.fact18 Shared02.fact114 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact210 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic100 _ _ _ Shared01.fact20 Shared02.fact108 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact211 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic95 _ _ _ Shared01.fact0 Shared02.fact118 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h420 : Nontrivial (CofiniteTopology ℕ) := condition91
  have _h421 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact24 Shared02.fact117 Shared01.fact14 fact198 Shared01.fact3 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact213 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact213 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact215 : T1Space (sp7) :=
  propLogic95 _ _ _ Shared01.fact1 Shared02.fact119 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact216 : ¬(T2Space (sp7)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact217 : CompactSpace (sp7) :=
  propLogic95 _ _ _ Shared01.fact6 Shared02.fact88 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic91 _ _ _ Shared02.fact113 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact219 : ¬(Finite (sp7)) :=
  propLogic91 _ _ _ Shared02.fact94 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact220 : T0Space (sp7) :=
  propLogic95 _ _ _ Shared01.fact2 Shared02.fact120 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact221 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact222 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic96 _ _ _ Shared02.fact106 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact223 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic96 _ _ _ Shared02.fact104 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact224 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic96 _ _ _ Shared02.fact95 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact225 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic86 _ _ _ Shared03.fact83 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact226 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ Shared02.fact92 Shared02.fact105 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition227 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h454 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h454
  have h455 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h454
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h455
  have h453 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h454
    let h_infinite := h455
    exact (inferInstance))
  exact h453
private theorem fact228 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h452 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  have _h456 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  propLogic122 _ _ _ _ _ Shared03.fact57 fact199 Shared03.fact64 fact226 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact229 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic30 _ _ _ Shared02.fact100 Shared02.fact112 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact230 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h461 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  have _h462 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  propLogic101 _ _ _ fact229 Shared03.fact73 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact231 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact232 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact233 : ¬(PreconnectedSpace (sp3)) :=
  have _h470 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition120
  have _h471 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition227
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact234 : ¬(DiscreteTopology (sp3)) :=
  propLogic89 _ _ _ Shared02.fact105 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact235 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact233 fact234 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact236 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic19 _ _ _ Shared02.fact107 Shared03.fact70 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact237 : TopologyByExample.OpenOrbitsSpace (sp3) :=
  propLogic95 _ _ _ Shared02.fact114 Shared03.fact76 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact238 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic100 _ _ _ Shared02.fact108 Shared03.fact72 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact239 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) :=
  propLogic95 _ _ _ Shared02.fact118 Shared03.fact75 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact240 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact241 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic66 _ _ fact240 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact231 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact243 : T1Space (sp3) :=
  propLogic95 _ _ _ Shared02.fact119 Shared03.fact82 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact244 : T2Space (sp3) :=
  propLogic95 _ _ _ Shared02.fact89 Shared03.fact81 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact245 : ¬(CompactSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic89 _ _ _ Shared02.fact113 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact247 : ¬(Finite (sp3)) :=
  propLogic89 _ _ _ Shared02.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact248 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared02.fact120 Shared03.fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition249 : Nonempty Circle := by
  have h504 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h504
private theorem fact250 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (Circle))) :=
  have _h503 : Nonempty (ℕ → ℕ) := condition13
  have _h505 : Nonempty Circle := condition249
  propLogic102 _ _ _ Shared00.fact35 («conditional_rule.product-rigid-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact251 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h508 : Nonempty (ℕ → ℕ) := condition13
  have _h509 : Nonempty Circle := condition249
  propLogic102 _ _ _ Shared00.fact22 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact252 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h512 : Nonempty (ℕ → ℕ) := condition13
  have _h513 : Nonempty Circle := condition249
  propLogic102 _ _ _ Shared00.fact20 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact253 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h516 : Nonempty (ℕ → ℕ) := condition13
  have _h517 : Nonempty Circle := condition249
  propLogic102 _ _ _ Shared00.fact8 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact254 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) × (Circle))) :=
  have _h520 : Nonempty (ℕ → ℕ) := condition13
  have _h521 : Nonempty Circle := condition249
  propLogic102 _ _ _ Shared00.fact21 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact255 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) × (Circle))) :=
  have _h524 : Nonempty Circle := condition249
  propLogic123 _ _ _ _ Shared00.fact42 Shared02.fact207 Shared00.fact11 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact256 : TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact26 Shared00.fact118 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact257 : TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ fact1 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact258 : ¬(PreconnectedSpace ((ℕ → ℕ) × (Circle))) :=
  have _h532 : Nonempty (ℕ → ℕ) := condition13
  have _h533 : Nonempty Circle := condition249
  propLogic104 _ _ _ fact5 («conditional_rule.product-connected» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact259 : ¬(TotallySeparatedSpace ((ℕ → ℕ) × (Circle))) :=
  have _h536 : Nonempty (ℕ → ℕ) := condition13
  have _h537 : Nonempty Circle := condition249
  propLogic113 _ _ _ Shared02.fact213 («conditional_rule.product-totally-separated» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact260 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  propLogic90 _ _ _ fact258 fact259 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) × (Circle))) (h2 := h2))
private theorem fact261 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  have _h541 : Nonempty (ℕ → ℕ) := condition13
  have _h542 : Nonempty Circle := condition249
  propLogic124 _ _ _ _ _ Shared00.fact26 fact3 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact262 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact27 Shared02.fact173 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact263 : TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact34 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact264 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) × (Circle))) :=
  have _h549 : Nonempty (ℕ → ℕ) := condition13
  have _h550 : Nonempty Circle := condition249
  propLogic102 _ _ _ Shared00.fact29 («conditional_rule.product-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact13 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact266 : T2Space ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact42 Shared02.fact207 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact267 : SecondCountableTopology ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact16 Shared02.fact196 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact268 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ Shared03.fact25 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
private theorem fact269 : RegularSpace ℕ :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
private theorem fact270 : RegularSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact269 («conditional_rule.countable-power-regular» (X := (ℕ)))
private theorem fact271 : RegularSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ fact270 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact272 : BaireSpace (ℕ → ℕ) :=
  propLogic7 _ _ Shared00.fact13 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → ℕ)))
private theorem fact273 : BaireSpace ((ℕ → ℕ) × (Circle)) :=
  have _h571 : Nonempty (ℕ → ℕ) := condition13
  have _h572 : Nonempty Circle := condition249
  propLogic125 _ _ _ _ _ _ _ fact272 Shared00.fact125 Shared00.fact137 («conditional_rule.product-baire-transfers» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact274 : ¬(TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (Circle))) :=
  have _h575 : Nonempty (ℕ → ℕ) := condition13
  have _h576 : Nonempty Circle := condition249
  propLogic110 _ _ _ Shared02.fact211 («conditional_rule.product-punctiform-reflects» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact275 : ¬(LocallyConnectedSpace ((ℕ → ℕ) × (Circle))) :=
  have _h579 : Nonempty (ℕ → ℕ) := condition13
  have _h580 : Nonempty Circle := condition249
  propLogic104 _ _ _ Shared00.fact31 («conditional_rule.product-locally-connected» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact276 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  propLogic126 _ _ _ _ _ _ _ _ fact266 fact267 fact256 fact271 fact273 fact274 fact275 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → ℕ) × (Circle))) (h7 := h7))
private theorem fact277 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) × (Circle))) :=
  propLogic32 _ _ _ fact265 fact276 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := ((ℕ → ℕ) × (Circle))))
private theorem fact278 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ fact0 Shared02.fact157 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact279 : T1Space ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact41 Shared02.fact208 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact280 : ¬(CompactSpace ((ℕ → ℕ) × (Circle))) :=
  have _h589 : Nonempty (ℕ → ℕ) := condition13
  have _h590 : Nonempty Circle := condition249
  propLogic104 _ _ _ Shared00.fact10 («conditional_rule.product-compact» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact281 : TopologicalSpace.MetrizableSpace ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact33 Shared02.fact194 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact282 : ¬(DiscreteTopology ((ℕ → ℕ) × (Circle))) :=
  have _h595 : Nonempty Circle := condition249
  propLogic55 _ _ Shared00.fact7 («conditional_rule.product-discrete-first-factor» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact283 : ¬(Finite ((ℕ → ℕ) × (Circle))) :=
  have _h598 : Nonempty (ℕ → ℕ) := condition13
  have _h599 : Nonempty Circle := condition249
  propLogic104 _ _ _ Shared00.fact19 («conditional_rule.product-finite» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact284 : T0Space ((ℕ → ℕ) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact4 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → ℕ)) (Y := (Circle)))
private theorem fact285 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact286 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact287 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact288 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact289 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact290 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact291 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact292 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact291 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact293 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic9 _ _ fact292 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact294 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact295 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic47 _ _ _ fact294 fact292 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact296 : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact297 : ¬(TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact298 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic90 _ _ _ fact295 fact297 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (h2 := h2))
private theorem fact299 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact300 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact301 : T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact302 : T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact303 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic9 _ _ fact296 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact304 : ¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic9 _ _ fact303 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact305 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic44 _ _ _ _ fact288 fact302 fact304 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact306 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.notSeparable
private theorem fact307 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
  propLogic66 _ _ fact306 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (h1 := h1))
private theorem fact308 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic5 _ _ _ fact302 fact296 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact309 : ¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic47 _ _ _ fact294 fact291 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact310 : ¬(Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic9 _ _ fact291 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact311 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic96 _ _ _ fact287 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact312 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic96 _ _ _ fact286 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact313 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic96 _ _ _ fact285 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact314 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.spectrum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition315 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := by
  have h642 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.spectrum
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty Unit := by
  have h644 : Nonempty Unit := inferInstance
  exact h644
private theorem fact317 : TopologyByExample.AbelianHomeomorphismGroup (sp6) :=
  have _h643 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h645 : Nonempty Unit := condition316
  propLogic122 _ _ _ _ _ Shared03.fact199 fact288 Shared03.fact193 fact314 («conditional_rule.sum-nd-abelian-homeo» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact318 : TopologyByExample.TorsionHomeomorphismGroup (sp6) :=
  have _h648 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h649 : Nonempty Unit := condition316
  propLogic127 _ _ _ _ _ Shared03.fact199 fact289 Shared03.fact217 fact314 («conditional_rule.sum-nd-torsion-homeo» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact319 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h652 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h653 : Nonempty Unit := condition316
  propLogic122 _ _ _ _ _ Shared03.fact199 fact290 Shared03.fact197 fact314 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact320 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) := TopologyByExample.Spaces.Incidence.Periodic.spectrumNoDispersion
private theorem fact321 : ¬(TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact322 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h658 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h659 : Nonempty Unit := condition316
  propLogic128 _ _ _ _ _ fact321 Shared03.fact218 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact323 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic9 _ _ fact322 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact324 : ¬(PreconnectedSpace (sp6)) :=
  have _h665 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h666 : Nonempty Unit := condition316
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact325 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic89 _ _ _ fact297 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact326 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact324 fact325 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact327 : ¬(DiscreteTopology (sp6)) :=
  propLogic89 _ _ _ fact304 («conditional_rule.sum-discrete» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact328 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact324 fact327 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact329 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h676 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h677 : Nonempty Unit := condition316
  propLogic129 _ _ _ _ Shared03.fact199 fact314 fact291 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact330 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic95 _ _ _ fact294 Shared03.fact209 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact331 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h682 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  have _h683 : Nonempty Unit := condition316
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 fact314 («conditional_rule.sum-nd-hfpp-right» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact332 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic89 _ _ _ fact305 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact333 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic19 _ _ _ fact307 Shared03.fact200 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact334 : ¬(T25Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic2 _ _ fact296 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact335 : ¬(RegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic5 _ _ _ fact302 fact334 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact336 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic9 _ _ fact335 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact337 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic89 _ _ _ fact336 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact337 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact339 : T1Space (sp6) :=
  propLogic95 _ _ _ fact301 Shared03.fact216 («conditional_rule.sum-t1» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact340 : ¬(T2Space (sp6)) :=
  propLogic89 _ _ _ fact296 («conditional_rule.sum-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact341 : ¬(CompactSpace (sp6)) :=
  propLogic89 _ _ _ fact309 («conditional_rule.sum-compact» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact342 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic89 _ _ _ fact303 («conditional_rule.sum-metrizable» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact343 : ¬(Finite (sp6)) :=
  propLogic89 _ _ _ fact310 («conditional_rule.sum-finite» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact344 : T0Space (sp6) :=
  propLogic95 _ _ _ fact302 Shared03.fact214 («conditional_rule.sum-t0» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h712 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h711 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic86 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact287 h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h714 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h713 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic86 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact286 h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := by
  have h716 : (((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp1)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h715 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) := propLogic86 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact285 h716
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h718 : (((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h717 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic96 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact79 h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := by
  have h720 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-summand-torsion-homeo» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp1))))
  have h719 : TopologyByExample.TorsionHomeomorphismGroup (sp1) := propLogic130 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact89 fact288 Shared01.fact92 fact289 Shared01.fact79 h720
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : TopologyByExample.CompactOpenHomeoGroup (sp1) := by
  have h722 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-summand-compact-open» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp1))))
  have h721 : TopologyByExample.CompactOpenHomeoGroup (sp1) := propLogic131 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) Shared01.fact89 fact288 Shared01.fact86 fact290 Shared01.fact79 h722
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
  have h725 : (((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X := X) (Y := Y) : ((PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h724 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := propLogic132 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact89 fact288 Shared01.fact79 fact291 h725
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h726 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h723 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact351 h726
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h728 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h727 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact352 h728
  exact h727
private theorem fact354 : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.spectrum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ExtremallyDisconnected (sp1) := by
  have h732 : ((ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-extremally-disconnected» (X := X) (Y := Y) : (ExtremallyDisconnected (sp1)) ↔ (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h731 : ExtremallyDisconnected (sp1) := propLogic95 (ExtremallyDisconnected (sp1)) (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact94 fact354 h732
  exact h731
private theorem fact356 : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact357 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic15 _ _ _ fact356 fact309 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(PreirreducibleSpace (sp1)) := by
  have h736 : (((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-hyperconnected-summands» (X := X) (Y := Y) : ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ ((PreirreducibleSpace (sp1)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h733 : ¬(PreirreducibleSpace (sp1)) := propLogic86 (PreirreducibleSpace (sp1)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact357 h736
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(PreconnectedSpace (sp1)) := by
  have h737 : (ExtremallyDisconnected (sp1)) → (PreconnectedSpace (sp1)) → (PreirreducibleSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : ExtremallyDisconnected (sp1) := h1
    let : PreconnectedSpace (sp1) := h2
    exact («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (sp1))
  have h730 : ¬(PreconnectedSpace (sp1)) := propLogic5 (PreconnectedSpace (sp1)) (ExtremallyDisconnected (sp1)) (PreirreducibleSpace (sp1)) fact355 fact358 h737
  exact h730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TotallySeparatedSpace (sp1)) := by
  have h739 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h738 : ¬(TotallySeparatedSpace (sp1)) := propLogic91 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact297 h739
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h740 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h729 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic90 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact359 fact360 h740
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(DiscreteTopology (sp1)) := by
  have h743 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h742 : ¬(DiscreteTopology (sp1)) := propLogic91 (DiscreteTopology (sp1)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact304 h743
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact363 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h744 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h741 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic92 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact359 fact362 h744
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact364 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h746 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h745 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact102 fact294 h746
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact365 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := by
  have h748 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h747 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := propLogic100 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact99 fact300 h748
  exact h747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact366 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h750 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h749 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic91 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact305 h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367 : ¬(TopologicalSpace.SeparableSpace (sp1)) := by
  have h753 : ((TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-separable» (X := X) (Y := Y) : (TopologicalSpace.SeparableSpace (sp1)) ↔ (TopologicalSpace.SeparableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h752 : ¬(TopologicalSpace.SeparableSpace (sp1)) := propLogic91 (TopologicalSpace.SeparableSpace (sp1)) (TopologicalSpace.SeparableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact306 h753
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact368 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := by
  have h754 : (¬(TopologicalSpace.SeparableSpace (sp1))) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    exact («conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := X) (h1 := h1) : TopologyByExample.CountableDenseHomogeneousSpace (sp1))
  have h751 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := propLogic66 (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (TopologicalSpace.SeparableSpace (sp1)) fact367 h754
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact369 : ¬(CompletelyRegularSpace (sp1)) := by
  have h757 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h756 : ¬(CompletelyRegularSpace (sp1)) := propLogic91 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact336 h757
  exact h756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact370 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h758 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h755 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact369 h758
  exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact371 : T1Space (sp1) := by
  have h760 : ((T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h759 : T1Space (sp1) := propLogic95 (T1Space (sp1)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact81 fact301 h760
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact372 : ¬(T2Space (sp1)) := by
  have h762 : ((T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h761 : ¬(T2Space (sp1)) := propLogic91 (T2Space (sp1)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact296 h762
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact373 : ¬(CompactSpace (sp1)) := by
  have h764 : ((CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h763 : ¬(CompactSpace (sp1)) := propLogic91 (CompactSpace (sp1)) (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact309 h764
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact374 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h766 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h765 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic91 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact303 h766
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact375 : ¬(Finite (sp1)) := by
  have h768 : ((Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h767 : ¬(Finite (sp1)) := propLogic91 (Finite (sp1)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact310 h768
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact376 : T0Space (sp1) := by
  have h770 : ((T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h769 : T0Space (sp1) := propLogic95 (T0Space (sp1)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact104 fact302 h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact377 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h772 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp1))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Unit)))
  have h771 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic96 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace Unit) fact345 h772
  exact h771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact378 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h774 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h773 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic96 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact346 h774
  exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact379 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := by
  have h776 : (((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (sp0)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h775 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) := propLogic96 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact347 h776
  exact h775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact380 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h778 : (((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup Unit)))
  have h777 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic96 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup Unit) fact348 h778
  exact h777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact381 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := by
  have h781 : (((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-has-isolated-point-clauses» (X := X) (Y := Y) : ((TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.HasIsolatedPoint (sp1))) ∧ ((TopologyByExample.HasIsolatedPoint (sp1)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h780 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) := propLogic133 (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared01.fact97 fact314 h781
  exact h780
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition382 : Nonempty (sp1) := by
  have h783 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition315
  let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := h783
  have h782 : Nonempty (sp1) := inferInstance
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact383 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := by
  have h784 : Nonempty (sp1) := condition382
  have h785 : Nonempty Unit := condition316
  have h786 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0)))) := by
    clear * - h784 h785
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h784
    let : Nonempty Unit := h785
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (sp0))))
  have h779 : TopologyByExample.TorsionHomeomorphismGroup (sp0) := propLogic127 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared03.fact199 fact349 Shared03.fact217 fact381 h786
  exact h779
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact384 : TopologyByExample.CompactOpenHomeoGroup (sp0) := by
  have h788 : Nonempty (sp1) := condition382
  have h789 : Nonempty Unit := condition316
  have h790 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0)))) := by
    clear * - h788 h789
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h788
    let : Nonempty Unit := h789
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.CompactOpenHomeoGroup (sp0))))
  have h787 : TopologyByExample.CompactOpenHomeoGroup (sp0) := propLogic122 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) Shared03.fact199 fact350 Shared03.fact197 fact381 h790
  exact h787
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact385 : ¬(TotallyDisconnectedSpace (sp1)) := by
  have h793 : ((TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace (sp1)) ↔ (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h792 : ¬(TotallyDisconnectedSpace (sp1)) := propLogic91 (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact321 h793
  exact h792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact386 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h794 : Nonempty (sp1) := condition382
  have h795 : Nonempty Unit := condition316
  have h796 : (((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1)))) := by
    clear * - h794 h795
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h794
    let : Nonempty Unit := h795
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp1))) ∧ ((TotallyDisconnectedSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp1))))
  have h791 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic128 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace (sp1)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp1)) (TotallyDisconnectedSpace Unit) fact385 Shared03.fact218 h796
  exact h791
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact387 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h798 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h797 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact386 h798
  exact h797
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact388 : ¬(PreconnectedSpace (sp0)) := by
  have h801 : Nonempty (sp1) := condition382
  have h802 : Nonempty Unit := condition316
  have h803 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h801 h802
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h801
    let : Nonempty Unit := h802
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h800 : ¬(PreconnectedSpace (sp0)) := propLogic88 (PreconnectedSpace (sp0)) h803
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact389 : ¬(TotallySeparatedSpace (sp0)) := by
  have h805 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp1)) ∧ (TotallySeparatedSpace Unit))
  have h804 : ¬(TotallySeparatedSpace (sp0)) := propLogic89 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace Unit) fact360 h805
  exact h804
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact390 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h806 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h799 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic90 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact388 fact389 h806
  exact h799
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact391 : ¬(DiscreteTopology (sp0)) := by
  have h809 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp1)) ∧ (DiscreteTopology Unit))
  have h808 : ¬(DiscreteTopology (sp0)) := propLogic89 (DiscreteTopology (sp0)) (DiscreteTopology (sp1)) (DiscreteTopology Unit) fact362 h809
  exact h808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact392 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h810 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h807 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic92 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact388 fact391 h810
  exact h807
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact393 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
  have h812 : Nonempty (sp1) := condition382
  have h813 : Nonempty Unit := condition316
  have h814 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1)))) := by
    clear * - h812 h813
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h812
    let : Nonempty Unit := h813
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (sp1))))
  have h811 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := propLogic129 (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.HasIsolatedPoint (sp1)) Shared03.fact199 fact381 fact351 h814
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact394 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h816 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp1)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h815 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic95 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace Unit) fact364 Shared03.fact209 h816
  exact h815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact395 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h818 : Nonempty (sp1) := condition382
  have h819 : Nonempty Unit := condition316
  have h820 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * - h818 h819
    let X : Type _ := sp1
    let Y : Type _ := Unit
    let : Nonempty (sp1) := h818
    let : Nonempty Unit := h819
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp1)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h817 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic109 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared03.fact199 Shared03.fact206 fact381 h820
  exact h817
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact396 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h822 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h821 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic89 (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact366 h822
  exact h821
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact397 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) := by
  have h824 : (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (TopologyByExample.CountableDenseHomogeneousSpace Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.CountableDenseHomogeneousSpace (sp1) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace Unit := h2
    exact («conditional_rule.sum-countable-dense-homogeneous» (X := X) (Y := Y) : TopologyByExample.CountableDenseHomogeneousSpace (sp0))
  have h823 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) := propLogic19 (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace Unit) fact368 Shared03.fact200 h824
  exact h823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact398 : ¬(CompletelyRegularSpace (sp0)) := by
  have h827 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp1)) ∧ (CompletelyRegularSpace Unit))
  have h826 : ¬(CompletelyRegularSpace (sp0)) := propLogic89 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace Unit) fact369 h827
  exact h826
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact399 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h828 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h825 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic9 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact398 h828
  exact h825
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : T1Space (sp0) := by
  have h830 : ((T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space (sp1)) ∧ (T1Space Unit))
  have h829 : T1Space (sp0) := propLogic95 (T1Space (sp0)) (T1Space (sp1)) (T1Space Unit) fact371 Shared03.fact216 h830
  exact h829
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact401 : ¬(T2Space (sp0)) := by
  have h832 : ((T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space (sp1)) ∧ (T2Space Unit))
  have h831 : ¬(T2Space (sp0)) := propLogic89 (T2Space (sp0)) (T2Space (sp1)) (T2Space Unit) fact372 h832
  exact h831
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact402 : ¬(CompactSpace (sp0)) := by
  have h834 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace (sp1)) ∧ (CompactSpace Unit))
  have h833 : ¬(CompactSpace (sp0)) := propLogic89 (CompactSpace (sp0)) (CompactSpace (sp1)) (CompactSpace Unit) fact373 h834
  exact h833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact403 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h836 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp1)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h835 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic89 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace Unit) fact374 h836
  exact h835
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact404 : ¬(Finite (sp0)) := by
  have h838 : ((Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite (sp1)) ∧ (Finite Unit))
  have h837 : ¬(Finite (sp0)) := propLogic89 (Finite (sp0)) (Finite (sp1)) (Finite Unit) fact375 h838
  exact h837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact405 : T0Space (sp0) := by
  have h840 : ((T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp1
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space (sp1)) ∧ (T0Space Unit))
  have h839 : T0Space (sp0) := propLogic95 (T0Space (sp0)) (T0Space (sp1)) (T0Space Unit) fact376 Shared03.fact214 h840
  exact h839
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨Shared00.fact35, Shared00.fact22, Shared00.fact20, Shared00.fact8, Shared00.fact21, Shared00.fact11, Shared00.fact26, fact1, fact2, fact3, Shared00.fact27, Shared00.fact34, Shared00.fact29, Shared00.fact0, fact4, fact0, Shared00.fact41, Shared00.fact42, Shared00.fact10, fact5, Shared00.fact33, Shared00.fact7, Shared00.fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false Shared00.fact35) (dec_false Shared00.fact22) (dec_false Shared00.fact20) (dec_false Shared00.fact8) (dec_false Shared00.fact21) (dec_false Shared00.fact11) (dec_true Shared00.fact26) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_true Shared00.fact27) (dec_true Shared00.fact34) (dec_false Shared00.fact29) (dec_true Shared00.fact0) (dec_true fact4) (dec_true fact0) (dec_true Shared00.fact41) (dec_true Shared00.fact42) (dec_false Shared00.fact10) (dec_false fact5) (dec_true Shared00.fact33) (dec_false Shared00.fact7) (dec_false Shared00.fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, Shared00.fact4, realises5⟩
-- 00000000000010001100100: sum(open-rigid-dendrite, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) := ⟨fact6, fact7, fact8, fact9, fact10, fact11, fact14, fact15, fact19, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact17, fact31, fact20, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)) = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  Core.mk_realises 1249280 (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact14) (dec_false fact15) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact17) (dec_true fact31) (dec_false fact20) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)), inferInstance, fact33, realises88⟩
-- 00000000000010101100000: sum(bridge-tree-balogh, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (T1Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (T2Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact44, fact45, fact53, fact58, fact59, fact60, fact62, fact63, fact67, fact68, fact71, fact72, fact74, fact47, fact79, fact57, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (217088 : Nat).testBit i.val) :=
  Core.mk_realises 217088 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact44) (dec_false fact45) (dec_false fact53) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_true fact62) (dec_false fact63) (dec_true fact67) (dec_false fact68) (dec_true fact71) (dec_true fact72) (dec_false fact74) (dec_false fact47) (dec_false fact79) (dec_false fact57) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact84, realises90⟩
-- 00000000001101001000000: sum(baire-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact85, fact86, fact87, fact88, fact89, fact90, fact92, fact93, fact97, fact99, fact100, fact101, fact102, fact103, fact104, fact106, fact107, fact108, fact109, fact95, fact110, fact98, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (76800 : Nat).testBit i.val) :=
  Core.mk_realises 76800 (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact92) (dec_false fact93) (dec_false fact97) (dec_false fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact95) (dec_false fact110) (dec_false fact98) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76800 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact112, realises108⟩
-- 00000000001101101100000: sum(baire-metric-c, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨fact113, fact114, fact115, fact116, fact117, fact118, fact121, fact122, fact123, fact126, fact127, fact128, fact129, fact130, fact132, fact133, fact134, fact135, fact136, fact124, fact137, fact125, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (224256 : Nat).testBit i.val) :=
  Core.mk_realises 224256 (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_true fact130) (dec_true fact132) (dec_false fact133) (dec_true fact134) (dec_true fact135) (dec_false fact136) (dec_false fact124) (dec_false fact137) (dec_false fact125) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224256 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, fact139, realises113⟩
-- 00000100000010001110000: sum(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (T1Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact141, fact142, fact143, fact144, fact145, fact153, fact154, fact155, fact162, fact166, fact167, fact170, fact173, fact175, fact179, fact180, fact182, fact183, fact184, fact157, fact185, fact165, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (462880 : Nat).testBit i.val) :=
  Core.mk_realises 462880 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact162) (dec_false fact166) (dec_false fact167) (dec_false fact170) (dec_true fact173) (dec_false fact175) (dec_false fact179) (dec_false fact180) (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_false fact157) (dec_false fact185) (dec_false fact165) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (462880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, fact191, realises129⟩
-- 00000100001101001010000: sum(cofinite-naturals, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨fact192, fact193, fact194, fact195, fact196, fact200, fact201, fact202, fact205, fact207, fact208, fact209, fact210, fact211, fact212, fact214, fact215, fact216, fact217, fact203, fact218, fact206, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (338976 : Nat).testBit i.val) :=
  Core.mk_realises 338976 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact205) (dec_false fact207) (dec_true fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_true fact217) (dec_false fact203) (dec_false fact218) (dec_false fact206) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (338976 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, fact220, realises156⟩
-- 00000100001101101100000: sum(cantor-cube-continuum, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact221, fact222, fact223, fact224, fact225, fact228, fact230, fact231, fact232, fact235, fact236, fact237, fact238, fact239, fact241, fact242, fact243, fact244, fact245, fact233, fact246, fact234, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (224288 : Nat).testBit i.val) :=
  Core.mk_realises 224288 (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact228) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact235) (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_true fact239) (dec_true fact241) (dec_false fact242) (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_false fact233) (dec_false fact246) (dec_false fact234) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact248, realises159⟩
-- 00000011001100011100100: product(baire-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness185 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) × (Circle)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → ℕ) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) × (Circle))) ∧ (T1Space ((ℕ → ℕ) × (Circle))) ∧ (T2Space ((ℕ → ℕ) × (Circle))) ∧ (¬(CompactSpace ((ℕ → ℕ) × (Circle)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → ℕ) × (Circle))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) × (Circle)))) ∧ (¬(Finite ((ℕ → ℕ) × (Circle)))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact260, fact261, fact262, fact263, fact264, fact277, fact276, fact278, fact279, fact266, fact280, fact258, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises185 : Core.studyRow ((ℕ → ℕ) × (Circle)) = (fun i ↦ (1281216 : Nat).testBit i.val) :=
  Core.mk_realises 1281216 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_true fact257) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_true fact263) (dec_false fact264) (dec_false fact277) (dec_false fact276) (dec_true fact278) (dec_true fact279) (dec_true fact266) (dec_false fact280) (dec_false fact258) (dec_true fact281) (dec_false fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow185 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1281216 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) × (Circle)), inferInstance, fact284, realises185⟩
-- 00011100000100101000000: boolean-incidence-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := ⟨fact287, fact286, fact285, fact288, fact289, fact290, fact292, fact293, fact298, fact299, fact291, fact294, fact300, fact305, fact307, fact308, fact301, fact296, fact309, fact295, fact303, fact304, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) = (fun i ↦ (84024 : Nat).testBit i.val) :=
  Core.mk_realises 84024 (dec_false fact287) (dec_false fact286) (dec_false fact285) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_false fact292) (dec_false fact293) (dec_false fact298) (dec_false fact299) (dec_false fact291) (dec_true fact294) (dec_false fact300) (dec_false fact305) (dec_true fact307) (dec_false fact308) (dec_true fact301) (dec_false fact296) (dec_false fact309) (dec_false fact295) (dec_false fact303) (dec_false fact304) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (84024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Periodic.spectrum.total), inferInstance, fact302, realises198⟩
-- 00011100000110101000000: sum(boolean-incidence-sum, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) := ⟨fact311, fact312, fact313, fact317, fact318, fact319, fact322, fact323, fact326, fact328, fact329, fact330, fact331, fact332, fact333, fact338, fact339, fact340, fact341, fact324, fact342, fact327, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)) = (fun i ↦ (88120 : Nat).testBit i.val) :=
  Core.mk_realises 88120 (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact317) (dec_true fact318) (dec_true fact319) (dec_false fact322) (dec_false fact323) (dec_false fact326) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact324) (dec_false fact342) (dec_false fact327) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (88120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)), inferInstance, fact344, realises199⟩
-- 00001100000100101000000: sum(incidence-nonabelian-torsion, boolean-incidence-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) := ⟨fact345, fact346, fact347, fact348, fact349, fact350, fact352, fact353, fact361, fact363, fact351, fact364, fact365, fact366, fact368, fact370, fact371, fact372, fact373, fact359, fact374, fact362, fact375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) = (fun i ↦ (84016 : Nat).testBit i.val) :=
  Core.mk_realises 84016 (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_true fact350) (dec_false fact352) (dec_false fact353) (dec_false fact361) (dec_false fact363) (dec_false fact351) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_true fact368) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact359) (dec_false fact374) (dec_false fact362) (dec_false fact375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (84016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)), inferInstance, fact376, realises200⟩
-- 00001100000110101000000: sum(sum(incidence-nonabelian-torsion, boolean-incidence-sum), one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (¬(TopologyByExample.RigidSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (T1Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(T2Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(CompactSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(DiscreteTopology (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(Finite (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) := ⟨fact377, fact378, fact379, fact380, fact383, fact384, fact386, fact387, fact390, fact392, fact393, fact394, fact395, fact396, fact397, fact399, fact400, fact401, fact402, fact388, fact403, fact391, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)) = (fun i ↦ (88112 : Nat).testBit i.val) :=
  Core.mk_realises 88112 (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact383) (dec_true fact384) (dec_false fact386) (dec_false fact387) (dec_false fact390) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_false fact396) (dec_true fact397) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact388) (dec_false fact403) (dec_false fact391) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (88112 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)), inferInstance, fact405, realises201⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
