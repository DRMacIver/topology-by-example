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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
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
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.PowerGroups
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
private noncomputable abbrev sp0 := (TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev sp1 := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp2 := (TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))
private noncomputable abbrev sp3 := (TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)
private noncomputable abbrev sp4 := (ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)
private noncomputable abbrev sp5 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)
private noncomputable abbrev sp6 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)
private noncomputable abbrev sp7 := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)
private noncomputable abbrev sp8 := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)
private noncomputable abbrev sp9 := ℕ → (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp10 := (ℕ → ℕ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic88 _ _ _ Shared02.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic108 _ _ _ fact0 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic88 _ _ _ Shared02.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ _ fact2 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic88 _ _ _ Shared02.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ _ fact4 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic88 _ _ _ Shared02.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ _ fact6 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic78 _ _ _ Shared01.fact58 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ _ fact8 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact10 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic87 _ _ _ Shared02.fact35 Shared01.fact81 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact11 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic87 _ _ _ Shared02.fact1 Shared01.fact48 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact12 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic87 _ _ _ Shared02.fact2 Shared01.fact78 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic11 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nontrivial TopologyByExample.RigidDendrite := by
  have h30 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h33 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition16 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h34 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition15
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h34
  have h32 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h32
private theorem fact17 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h31 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h35 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic109 _ _ _ _ _ Shared02.fact197 fact10 Shared02.fact194 fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact18 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h39 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic110 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact197 fact10 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact19 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition20 : Nonempty TopologyByExample.RigidDendrite := by
  have h45 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h45
private theorem fact21 : ¬(PreconnectedSpace (sp2)) :=
  have _h46 : Nonempty TopologyByExample.RigidDendrite := condition20
  have _h47 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact22 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic111 _ _ _ Shared02.fact218 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact23 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic82 _ _ _ fact21 fact22 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact24 : ¬(DiscreteTopology (sp2)) :=
  propLogic111 _ _ _ Shared02.fact206 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact25 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ fact21 fact24 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact26 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h57 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h58 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic85 _ _ _ _ Shared02.fact197 fact10 Shared02.fact209 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact27 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic111 _ _ _ Shared02.fact214 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact28 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h63 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h64 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic86 _ _ _ _ Shared02.fact197 fact10 Shared02.fact212 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact29 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact30 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact20 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic112 _ _ _ fact30 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact32 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic22 _ _ fact31 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact34 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic87 _ _ _ Shared02.fact32 Shared01.fact77 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact35 : T1Space (sp2) :=
  propLogic113 _ _ _ Shared02.fact207 fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact36 : T2Space (sp2) :=
  propLogic113 _ _ _ Shared02.fact193 fact12 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact37 : CompactSpace (sp2) :=
  propLogic113 _ _ _ Shared02.fact192 fact11 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact38 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact39 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic112 _ _ _ fact38 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact40 : ¬(Finite (sp2)) :=
  propLogic111 _ _ _ Shared02.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact41 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic87 _ _ _ Shared02.fact33 Shared01.fact42 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact42 : T0Space (sp2) :=
  propLogic113 _ _ _ Shared02.fact215 fact41 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact43 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic94 _ _ _ Shared02.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared02.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared02.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic94 _ _ _ Shared02.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic100 _ _ _ Shared03.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact48 : CompactSpace (sp6) :=
  propLogic97 _ _ _ Shared02.fact1 Shared03.fact7 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact49 : T2Space (sp6) :=
  propLogic97 _ _ _ Shared02.fact2 Shared03.fact11 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact50 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic11 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nontrivial Circle := by
  have h112 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h112
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h111 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition15
  have _h113 : Nontrivial Circle := condition51
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact35 Shared03.fact18 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty Circle := by
  have h120 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h120
private theorem fact55 : ¬(PreconnectedSpace (sp6)) :=
  have _h119 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition15
  have _h121 : Nonempty Circle := condition54
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact56 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic103 _ _ _ Shared03.fact60 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact55 fact56 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact58 : ¬(DiscreteTopology (sp6)) :=
  propLogic96 _ _ _ Shared02.fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact55 fact58 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact60 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic39 _ _ _ Shared02.fact25 Shared03.fact24 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact61 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic97 _ _ _ Shared02.fact29 Shared00.fact115 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic105 _ _ _ Shared02.fact26 Shared03.fact39 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact63 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic39 _ _ _ Shared02.fact31 Shared00.fact114 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic39 _ _ _ Shared02.fact21 Shared03.fact27 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact65 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact66 : T1Space (sp6) :=
  propLogic97 _ _ _ Shared02.fact32 Shared03.fact55 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic96 _ _ _ Shared02.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact68 : ¬(Finite (sp6)) :=
  propLogic96 _ _ _ Shared02.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact69 : T0Space (sp6) :=
  propLogic97 _ _ _ Shared02.fact33 Shared03.fact51 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic78 _ _ _ Shared01.fact33 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic78 _ _ _ Shared01.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic78 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact73 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic78 _ _ _ Shared01.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic78 _ _ _ Shared01.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact75 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic78 _ _ _ Shared01.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact76 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic18 _ _ Shared03.fact165 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h165 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty (ℕ → ℕ) := by
  have h167 : Nonempty (ℕ → ℕ) := inferInstance
  exact h167
private theorem fact79 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h166 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h168 : Nonempty (ℕ → ℕ) := condition78
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact121 fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h174 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h174
private theorem fact82 : ¬(PreconnectedSpace (sp8)) :=
  have _h175 : Nonempty TopologyByExample.OpenRigidDendrite := condition81
  have _h176 : Nonempty (ℕ → ℕ) := condition78
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact83 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic81 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact84 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic82 _ _ _ fact82 fact83 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact85 : ¬(DiscreteTopology (sp8)) :=
  propLogic83 _ _ _ Shared01.fact7 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact86 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic84 _ _ _ fact82 fact85 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact87 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h186 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h187 : Nonempty (ℕ → ℕ) := condition78
  propLogic85 _ _ _ _ Shared02.fact121 fact76 Shared02.fact136 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact88 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic81 _ _ _ Shared02.fact140 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact89 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h192 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h193 : Nonempty (ℕ → ℕ) := condition78
  propLogic86 _ _ _ _ Shared02.fact121 fact76 Shared02.fact138 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact90 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact91 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic18 _ _ Shared03.fact158 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h200 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h201 : Nonempty (ℕ → ℕ) := condition78
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact126 fact91 Shared02.fact121 fact76 Shared02.fact130 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact94 : T1Space (sp8) :=
  propLogic87 _ _ _ Shared03.fact281 Shared01.fact36 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact95 : T2Space (sp8) :=
  propLogic87 _ _ _ Shared03.fact280 Shared01.fact37 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact96 : ¬(CompactSpace (sp8)) :=
  propLogic83 _ _ _ Shared01.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact97 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact273 Shared01.fact31 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact98 : ¬(Finite (sp8)) :=
  propLogic83 _ _ _ Shared01.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact99 : T0Space (sp8) :=
  propLogic87 _ _ _ Shared03.fact278 Shared01.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic78 _ _ _ Shared00.fact149 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact101 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact146 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact142 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact131 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact104 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact151 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact105 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic78 _ _ _ Shared00.fact137 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact106 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.biconnectedSpace
private theorem fact107 : PreconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition108 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h232 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h234 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h234
private theorem fact110 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h233 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition108
  have _h235 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition109
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ fact107 Shared00.fact152 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact111 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h241 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h241
private theorem fact113 : ¬(PreconnectedSpace (sp0)) :=
  have _h242 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := condition112
  have _h243 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition109
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact114 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_hasDispersionPoint
private theorem fact115 : ¬(Subsingleton TopologyByExample.BridgeProfiles.BaloghOnly) :=
  have _h249 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := condition112
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact116 : ¬(TotallyDisconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic51 _ _ _ fact107 fact115 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact117 : ¬(TotallySeparatedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact118 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic81 _ _ _ fact117 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact119 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact113 fact118 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact120 : ¬(SequentialSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BiconnectedBridgeTree.not_sequential
private theorem fact121 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact122 : ¬(DiscreteTopology TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact123 : ¬(DiscreteTopology (sp0)) :=
  propLogic81 _ _ _ fact122 («conditional_rule.sum-discrete» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact124 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact113 fact123 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact125 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h264 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition108
  have _h265 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition109
  propLogic85 _ _ _ _ fact107 Shared00.fact152 Shared00.fact147 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact126 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ Shared00.fact148 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact127 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
private theorem fact128 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h270 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition108
  have _h271 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition109
  propLogic86 _ _ _ _ fact107 Shared00.fact152 fact127 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact129 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact130 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BiconnectedBridgeTree.not_ccc
private theorem fact131 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact132 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic81 _ _ _ fact131 («conditional_rule.sum-separable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact133 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic22 _ _ fact132 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact135 : T2Space TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.t2Space
private theorem fact136 : T1Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact137 : T1Space (sp0) :=
  propLogic87 _ _ _ fact136 Shared00.fact127 («conditional_rule.sum-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact138 : T2Space (sp0) :=
  propLogic87 _ _ _ fact135 Shared00.fact126 («conditional_rule.sum-t2» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact139 : ¬(CompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic116 _ _ _ _ fact135 fact106 fact115 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact140 : ¬(CompactSpace (sp0)) :=
  propLogic81 _ _ _ fact139 («conditional_rule.sum-compact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact141 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_countablyMetacompactSpace
private theorem fact142 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact143 : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic4 _ _ fact142 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact144 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact145 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic81 _ _ _ fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact146 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.has_sequence
private theorem fact147 : ¬(Finite TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic117 _ _ fact146 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact148 : ¬(Finite (sp0)) :=
  propLogic81 _ _ _ fact147 («conditional_rule.sum-finite» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact149 : T0Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact150 : T0Space (sp0) :=
  propLogic87 _ _ _ fact149 Shared00.fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact151 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic94 _ _ _ Shared01.fact33 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact152 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic94 _ _ _ Shared01.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact153 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic94 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact154 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic94 _ _ _ Shared01.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact155 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic94 _ _ _ Shared01.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact156 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp10)) :=
  propLogic94 _ _ _ Shared01.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition157 : Nontrivial (CofiniteTopology ℕ) := by
  have h324 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h324
  have h323 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h324
    exact (inferInstance))
  exact h323
private theorem fact158 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h322 : Nonempty (ℕ → ℕ) := condition78
  have _h325 : Nontrivial (CofiniteTopology ℕ) := condition157
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ fact76 Shared02.fact50 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact159 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition160 : Nonempty (CofiniteTopology ℕ) := by
  have h333 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h333
  have h332 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h333
    exact (inferInstance))
  exact h332
private theorem fact161 : ¬(PreconnectedSpace (sp10)) :=
  have _h331 : Nonempty (ℕ → ℕ) := condition78
  have _h334 : Nonempty (CofiniteTopology ℕ) := condition160
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact162 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic103 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact163 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic82 _ _ _ fact161 fact162 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact164 : ¬(DiscreteTopology (sp10)) :=
  propLogic96 _ _ _ Shared01.fact7 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact165 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic84 _ _ _ fact161 fact164 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact166 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic39 _ _ _ Shared01.fact27 Shared02.fact55 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact167 : TopologyByExample.OpenOrbitsSpace (sp10) :=
  propLogic97 _ _ _ Shared01.fact32 Shared02.fact54 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact168 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  propLogic105 _ _ _ Shared01.fact29 Shared02.fact56 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact169 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp10) :=
  propLogic39 _ _ _ Shared01.fact0 Shared02.fact36 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact170 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic118 _ _ _ _ _ _ _ Shared01.fact16 Shared02.fact45 Shared02.fact44 Shared02.fact40 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact171 : ¬(CompletelyRegularSpace (sp10)) :=
  propLogic103 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact172 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp10)))
private theorem fact173 : T1Space (sp10) :=
  propLogic97 _ _ _ Shared01.fact36 Shared02.fact37 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact174 : ¬(T2Space (sp10)) :=
  propLogic103 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact175 : ¬(CompactSpace (sp10)) :=
  propLogic96 _ _ _ Shared01.fact10 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact176 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic103 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact177 : ¬(Finite (sp10)) :=
  propLogic96 _ _ _ Shared01.fact19 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact178 : T0Space (sp10) :=
  propLogic97 _ _ _ Shared01.fact4 Shared02.fact38 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact179 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
private theorem fact180 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact181 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact182 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem fact183 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact184 : ¬(Subsingleton TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact185 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic26 _ _ _ fact181 fact184 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic88 _ _ _ fact185 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact187 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem fact188 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic117 _ _ fact187 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact189 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic12 _ _ _ fact181 fact188 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact190 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ fact189 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact191 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem fact192 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem fact193 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem fact194 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic119 _ _ _ fact192 fact193 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact195 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic26 _ _ _ fact191 fact194 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact196 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic12 _ _ _ fact181 fact195 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact197 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ fact196 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact198 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic55 _ _ _ _ _ fact191 fact193 fact181 fact188 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact199 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ fact198 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact200 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic78 _ _ _ Shared03.fact198 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact201 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic78 _ _ _ Shared03.fact202 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact202 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem fact203 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact202 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact204 : RegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact203 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact205 : WeaklyLocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact206 : LocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic38 _ _ _ fact204 fact205 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h412 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition208 : Nonempty ℚ := by
  have h414 : Nonempty ℚ := inferInstance
  exact h414
private theorem fact209 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h413 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  have _h415 : Nonempty ℚ := condition208
  propLogic120 _ _ _ _ _ fact206 Shared03.fact218 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact210 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact211 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact212 : ¬(PreconnectedSpace (sp7)) :=
  have _h423 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  have _h424 : Nonempty ℚ := condition208
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact213 : ¬(DiscreteTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic36 _ _ _ fact191 fact188 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact214 : ¬(DiscreteTopology (sp7)) :=
  propLogic81 _ _ _ fact213 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact215 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact212 fact214 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact216 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact217 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic38 _ _ _ fact216 Shared03.fact211 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact218 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact219 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic87 _ _ _ fact218 Shared03.fact220 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact220 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic57 _ _ _ _ fact191 fact181 fact182 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact221 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic92 _ _ _ fact220 Shared03.fact217 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact222 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ _ fact202 fact218 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact223 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic38 _ _ _ fact222 Shared03.fact219 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact224 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact225 : TopologyByExample.NowhereLocallyCompactSpace ℚ :=
  propLogic121 _ _ _ Shared03.fact210 Shared03.fact200 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (ℚ)) (h2 := h2))
private theorem fact226 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic122 _ _ _ _ _ _ _ _ _ _ fact224 Shared03.fact223 fact206 fact225 Shared03.fact206 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact228 : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact229 : T1Space (sp7) :=
  propLogic87 _ _ _ fact228 Shared03.fact225 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact230 : T2Space (sp7) :=
  propLogic87 _ _ _ fact193 Shared03.fact224 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact231 : ¬(CompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact201 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact232 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic56 _ _ fact192 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact233 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact234 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact235 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic81 _ _ _ fact234 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact236 : ¬(Finite (sp7)) :=
  propLogic81 _ _ _ fact188 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact237 : T0Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact238 : T0Space (sp7) :=
  propLogic87 _ _ _ fact237 Shared03.fact226 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact239 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact75 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact240 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic94 _ _ _ Shared00.fact67 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact241 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic94 _ _ _ Shared00.fact61 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact242 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic94 _ _ _ Shared00.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact243 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic94 _ _ _ Shared00.fact81 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact244 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic94 _ _ _ Shared00.fact52 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h488 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h488
private theorem fact246 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h489 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition245
  have _h490 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  propLogic123 _ _ _ _ _ Shared00.fact71 fact206 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact247 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact248 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact249 : ¬(PreconnectedSpace (sp4)) :=
  have _h498 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition245
  have _h499 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact250 : ¬(DiscreteTopology (sp4)) :=
  propLogic96 _ _ _ Shared00.fact62 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact251 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact249 fact250 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact252 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact68 fact216 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact253 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic97 _ _ _ Shared00.fact74 fact218 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact254 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic105 _ _ _ Shared00.fact70 fact220 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact255 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) :=
  propLogic39 _ _ _ Shared00.fact76 fact222 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact256 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic96 _ _ _ Shared00.fact59 («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact257 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic22 _ _ fact256 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact258 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact259 : T1Space (sp4) :=
  propLogic97 _ _ _ Shared00.fact80 fact228 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact260 : T2Space (sp4) :=
  propLogic97 _ _ _ Shared00.fact45 fact193 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact261 : ¬(CompactSpace (sp4)) :=
  propLogic96 _ _ _ Shared00.fact42 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact262 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic103 _ _ _ fact234 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact263 : ¬(Finite (sp4)) :=
  propLogic96 _ _ _ Shared00.fact66 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact264 : T0Space (sp4) :=
  propLogic97 _ _ _ Shared00.fact78 fact237 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact265 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic88 _ _ _ fact265 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact267 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ Shared03.fact119 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact268 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ Shared03.fact110 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact269 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ Shared03.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact270 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic78 _ _ _ Shared03.fact131 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact271 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact272 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact273 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact274 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact275 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BucketHandle.Space :=
  propLogic11 _ _ _ fact272 fact274 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.BucketHandle.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h545 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h547 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h547
private theorem fact278 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h546 : Nontrivial TopologyByExample.BucketHandle.Space := condition276
  have _h548 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition277
  propLogic106 _ _ _ _ _ fact271 Shared03.fact132 fact275 Shared03.fact107 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact279 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h551 : Nontrivial TopologyByExample.BucketHandle.Space := condition276
  have _h552 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition277
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ fact271 Shared03.fact132 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact280 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact279 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition281 : Nonempty TopologyByExample.BucketHandle.Space := by
  have h558 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h558
private theorem fact282 : ¬(PreconnectedSpace (sp3)) :=
  have _h559 : Nonempty TopologyByExample.BucketHandle.Space := condition281
  have _h560 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition277
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact284 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact285 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact286 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic81 _ _ _ fact285 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact287 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic82 _ _ _ fact282 fact286 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact288 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact289 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact290 : ¬(DiscreteTopology (sp3)) :=
  propLogic81 _ _ _ fact289 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact291 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact282 fact290 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact292 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h576 : Nontrivial TopologyByExample.BucketHandle.Space := condition276
  have _h577 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition277
  propLogic85 _ _ _ _ fact271 Shared03.fact132 Shared03.fact121 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact293 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact294 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic65 _ _ _ fact271 fact293 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact295 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic81 _ _ _ fact294 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact296 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact297 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact296 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact298 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h586 : Nontrivial TopologyByExample.BucketHandle.Space := condition276
  have _h587 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition277
  propLogic86 _ _ _ _ fact271 Shared03.fact132 fact297 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact299 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact300 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact301 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact302 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic49 _ _ _ fact300 fact294 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact303 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h596 : Nontrivial TopologyByExample.BucketHandle.Space := condition276
  have _h597 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition277
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ fact301 Shared03.fact126 fact271 Shared03.fact132 fact302 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact304 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact280 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact305 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact306 : T1Space (sp3) :=
  propLogic87 _ _ _ fact305 Shared03.fact129 («conditional_rule.sum-t1» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact307 : T2Space (sp3) :=
  propLogic87 _ _ _ fact274 Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact308 : CompactSpace (sp3) :=
  propLogic87 _ _ _ fact272 Shared03.fact104 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact309 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic83 _ _ _ Shared03.fact124 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact310 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact311 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact312 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact313 : ¬(Finite (sp3)) :=
  propLogic81 _ _ _ fact312 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact314 : T0Space TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact315 : T0Space (sp3) :=
  propLogic87 _ _ _ fact314 Shared03.fact128 («conditional_rule.sum-t0» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact316 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic78 _ _ _ fact185 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact317 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ fact189 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact318 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ fact196 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact319 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic78 _ _ _ fact198 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact320 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact321 : TotallySeparatedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ _ fact202 fact237 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact322 : TotallyDisconnectedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact323 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeContinuum.Space :=
  propLogic11 _ _ _ fact191 fact193 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact324 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h638 : Nontrivial (CofiniteTopology ℕ) := condition157
  have _h639 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  propLogic106 _ _ _ _ _ Shared02.fact50 fact322 Shared02.fact43 fact323 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact325 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h642 : Nontrivial (CofiniteTopology ℕ) := condition157
  have _h643 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 fact322 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact326 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact327 : ¬(PreconnectedSpace (sp5)) :=
  have _h649 : Nonempty (CofiniteTopology ℕ) := condition160
  have _h650 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact328 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact329 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact327 fact328 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact330 : ¬(DiscreteTopology (sp5)) :=
  propLogic83 _ _ _ fact213 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact331 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact327 fact330 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact332 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic38 _ _ _ Shared02.fact55 fact216 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact333 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic87 _ _ _ Shared02.fact54 fact218 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact334 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic92 _ _ _ Shared02.fact56 fact220 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact335 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic38 _ _ _ Shared02.fact36 fact222 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact336 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h668 : Nontrivial (CofiniteTopology ℕ) := condition157
  have _h669 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact60 fact224 Shared02.fact50 fact322 Shared02.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact337 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact339 : T1Space (sp5) :=
  propLogic87 _ _ _ Shared02.fact37 fact228 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact340 : ¬(T2Space (sp5)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact341 : CompactSpace (sp5) :=
  propLogic87 _ _ _ Shared02.fact42 fact191 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact342 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic83 _ _ _ fact234 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact343 : ¬(Finite (sp5)) :=
  propLogic83 _ _ _ fact188 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact344 : T0Space (sp5) :=
  propLogic87 _ _ _ Shared02.fact38 fact237 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact345 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic88 _ _ _ fact185 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact346 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact189 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact347 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact196 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact348 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ fact198 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact349 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic78 _ _ _ Shared02.fact89 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact350 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic12 _ _ _ fact181 fact213 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition351 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h702 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h702
  have h703 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h702
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h703
  have h701 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h702
    let h_infinite := h703
    exact (inferInstance))
  exact h701
private theorem fact352 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h700 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  have _h704 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition351
  propLogic124 _ _ _ _ _ Shared02.fact63 fact323 Shared02.fact70 fact350 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact353 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic3 _ _ _ fact202 fact233 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact354 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h709 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  have _h710 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition351
  propLogic93 _ _ _ fact353 Shared02.fact79 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact355 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact356 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact357 : ¬(PreconnectedSpace (sp1)) :=
  have _h718 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition207
  have _h719 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition351
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact358 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ fact213 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact359 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact357 fact358 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact360 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ fact216 Shared02.fact76 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact361 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic87 _ _ _ fact218 Shared02.fact82 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact362 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic92 _ _ _ fact220 Shared02.fact78 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact363 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic38 _ _ _ fact222 Shared02.fact81 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact364 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact365 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact364 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact366 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact355 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact367 : T1Space (sp1) :=
  propLogic87 _ _ _ fact228 Shared02.fact88 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact368 : T2Space (sp1) :=
  propLogic87 _ _ _ fact193 Shared02.fact87 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact369 : ¬(CompactSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact370 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic81 _ _ _ fact234 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact371 : ¬(Finite (sp1)) :=
  propLogic81 _ _ _ fact188 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact372 : T0Space (sp1) :=
  propLogic87 _ _ _ fact237 Shared02.fact86 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition373 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := by
  have h751 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nontrivial
  exact h751
private theorem fact374 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h752 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition373
  propLogic29 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact375 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  have _h756 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition373
  propLogic23 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact376 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic4 _ _ fact375 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp9)))
private theorem fact377 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  have _h760 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition373
  propLogic15 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact378 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  have _h763 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition373
  propLogic30 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact379 : CompactSpace (sp9) :=
  propLogic18 _ _ Shared02.fact1 («conditional_rule.countable-power-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact380 : T2Space (sp9) :=
  propLogic18 _ _ Shared02.fact2 («conditional_rule.countable-power-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact381 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  propLogic11 _ _ _ fact379 fact380 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact382 : TopologyByExample.HomogeneousSpace (sp9) :=
  propLogic0 _ _ Shared02.fact5 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact383 : TopologyByExample.BihomogeneousSpace (sp9) :=
  propLogic0 _ _ Shared02.fact4 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact384 : TotallySeparatedSpace (sp9) :=
  propLogic18 _ _ Shared02.fact34 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact385 : TopologyByExample.StronglyTwoHomogeneousSpace (sp9) :=
  propLogic7 _ _ _ fact384 fact382 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp9)))
private theorem fact386 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  have _h780 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition373
  propLogic31 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact387 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp9)))
private theorem fact388 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp9)))
private theorem fact389 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic27 _ _ Shared02.fact26 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact390 : ZeroDimensionalSpace (sp9) :=
  propLogic18 _ _ Shared02.fact13 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact391 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) :=
  propLogic7 _ _ _ fact390 fact388 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp9)))
private theorem fact392 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic17 _ _ Shared02.fact20 («conditional_rule.countable-power-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact393 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic22 _ _ fact392 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp9)) (h1 := h1))
private theorem fact394 : TopologyByExample.AdmitsTopologicalGroupStructure (sp9) :=
  propLogic125 _ _ Shared02.fact3 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact395 : T1Space (sp9) :=
  propLogic18 _ _ Shared02.fact32 («conditional_rule.countable-power-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact396 : ¬(PreconnectedSpace (sp9)) :=
  propLogic17 _ _ Shared02.fact16 («conditional_rule.countable-power-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact397 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic17 _ _ Shared02.fact28 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact398 : ¬(Subsingleton TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ Shared02.fact23 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact399 : ¬(DiscreteTopology (sp9)) :=
  propLogic24 _ _ fact398 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact400 : ¬(SecondCountableTopology (sp9)) :=
  propLogic17 _ _ Shared02.fact7 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact401 : ¬(Finite (sp9)) :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp9)))
private theorem fact402 : T0Space (sp9) :=
  propLogic18 _ _ Shared02.fact33 («conditional_rule.countable-power-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact1, fact3, fact5, fact7, fact9, fact17, fact18, fact19, fact23, fact25, fact26, fact27, fact28, fact29, fact32, fact33, fact35, fact36, fact37, fact21, fact39, fact24, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_true fact17) (dec_false fact18) (dec_false fact19) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_true fact32) (dec_false fact33) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_false fact21) (dec_false fact39) (dec_false fact24) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact42, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact43, fact44, fact45, fact46, fact47, fact50, fact52, fact53, fact57, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact49, fact48, fact55, fact67, fact58, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true fact50) (dec_false fact52) (dec_false fact53) (dec_false fact57) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_true fact63) (dec_true fact64) (dec_false fact65) (dec_true fact66) (dec_true fact49) (dec_true fact48) (dec_false fact55) (dec_false fact67) (dec_false fact58) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact69, realises72⟩
-- 00000000000010001100100: sum(open-rigid-dendrite, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) := ⟨fact70, fact71, fact72, fact73, fact74, fact75, fact79, fact80, fact84, fact86, fact87, fact88, fact89, fact90, fact92, fact93, fact94, fact95, fact96, fact82, fact97, fact85, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)) = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  Core.mk_realises 1249280 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact79) (dec_false fact80) (dec_false fact84) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact82) (dec_true fact97) (dec_false fact85) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)), inferInstance, fact99, realises88⟩
-- 00000000000010101100000: sum(bridge-tree-balogh, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (T1Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (T2Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact110, fact111, fact119, fact124, fact125, fact126, fact128, fact129, fact133, fact134, fact137, fact138, fact140, fact113, fact145, fact123, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (217088 : Nat).testBit i.val) :=
  Core.mk_realises 217088 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact110) (dec_false fact111) (dec_false fact119) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact128) (dec_false fact129) (dec_true fact133) (dec_false fact134) (dec_true fact137) (dec_true fact138) (dec_false fact140) (dec_false fact113) (dec_false fact145) (dec_false fact123) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact150, realises90⟩
-- 00000000001101001000000: sum(baire-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact151, fact152, fact153, fact154, fact155, fact156, fact158, fact159, fact163, fact165, fact166, fact167, fact168, fact169, fact170, fact172, fact173, fact174, fact175, fact161, fact176, fact164, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (76800 : Nat).testBit i.val) :=
  Core.mk_realises 76800 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_false fact163) (dec_false fact165) (dec_true fact166) (dec_true fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact161) (dec_false fact176) (dec_false fact164) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76800 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact178, realises108⟩
-- 00000000001101001100000: sum(cantor-cube-continuum, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) := ⟨fact186, fact190, fact197, fact199, fact200, fact201, fact209, fact210, fact211, fact215, fact217, fact219, fact221, fact223, fact226, fact227, fact229, fact230, fact231, fact212, fact235, fact214, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)) = (fun i ↦ (207872 : Nat).testBit i.val) :=
  Core.mk_realises 207872 (dec_false fact186) (dec_false fact190) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact215) (dec_true fact217) (dec_true fact219) (dec_false fact221) (dec_true fact223) (dec_false fact226) (dec_false fact227) (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_false fact212) (dec_false fact235) (dec_false fact214) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (207872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)), inferInstance, fact238, realises109⟩
-- 00000000001101101100000: sum(baire-metric-c, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨fact239, fact240, fact241, fact242, fact243, fact244, fact246, fact247, fact248, fact251, fact252, fact253, fact254, fact255, fact257, fact258, fact259, fact260, fact261, fact249, fact262, fact250, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (224256 : Nat).testBit i.val) :=
  Core.mk_realises 224256 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_true fact255) (dec_true fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261) (dec_false fact249) (dec_false fact262) (dec_false fact250) (dec_false fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224256 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, fact264, realises113⟩
-- 00000100000010001110000: sum(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (T1Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact266, fact267, fact268, fact269, fact270, fact278, fact279, fact280, fact287, fact291, fact292, fact295, fact298, fact299, fact303, fact304, fact306, fact307, fact308, fact282, fact309, fact290, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (462880 : Nat).testBit i.val) :=
  Core.mk_realises 462880 (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact287) (dec_false fact291) (dec_false fact292) (dec_false fact295) (dec_true fact298) (dec_false fact299) (dec_false fact303) (dec_false fact304) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_false fact282) (dec_false fact309) (dec_false fact290) (dec_false fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (462880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, fact315, realises129⟩
-- 00000100001101001010000: sum(cofinite-naturals, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness156 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨fact316, fact317, fact318, fact319, fact320, fact324, fact325, fact326, fact329, fact331, fact332, fact333, fact334, fact335, fact336, fact338, fact339, fact340, fact341, fact327, fact342, fact330, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises156 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (338976 : Nat).testBit i.val) :=
  Core.mk_realises 338976 (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact329) (dec_false fact331) (dec_true fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_true fact341) (dec_false fact327) (dec_false fact342) (dec_false fact330) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow156 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (338976 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, fact344, realises156⟩
-- 00000100001101101100000: sum(cantor-cube-continuum, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness159 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact345, fact346, fact347, fact348, fact349, fact352, fact354, fact355, fact356, fact359, fact360, fact361, fact362, fact363, fact365, fact366, fact367, fact368, fact369, fact357, fact370, fact358, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises159 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (224288 : Nat).testBit i.val) :=
  Core.mk_realises 224288 (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact352) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact359) (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_true fact363) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact357) (dec_false fact370) (dec_false fact358) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow159 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact372, realises159⟩
-- 00000111101101111110000: countable-power(cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T1Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact374, fact376, fact375, fact377, fact378, fact381, fact382, fact383, fact385, fact386, fact387, fact388, fact389, fact391, fact393, fact394, fact395, fact380, fact379, fact396, fact397, fact399, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (519648 : Nat).testBit i.val) :=
  Core.mk_realises 519648 (dec_false fact374) (dec_false fact376) (dec_false fact375) (dec_false fact377) (dec_false fact378) (dec_true fact381) (dec_true fact382) (dec_true fact383) (dec_true fact385) (dec_false fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389) (dec_true fact391) (dec_true fact393) (dec_true fact394) (dec_true fact395) (dec_true fact380) (dec_true fact379) (dec_false fact396) (dec_false fact397) (dec_false fact399) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (519648 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact402, realises161⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
