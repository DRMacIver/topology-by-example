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
  propLogic80 _ _ _ Shared01.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic109 _ _ _ fact0 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic80 _ _ _ Shared01.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact2 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic80 _ _ _ Shared01.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact4 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic80 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact6 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic81 _ _ _ Shared03.fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ fact8 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact10 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic89 _ _ _ Shared01.fact35 Shared03.fact77 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact11 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic89 _ _ _ Shared01.fact1 Shared03.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact12 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic89 _ _ _ Shared01.fact2 Shared03.fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic28 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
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
  propLogic110 _ _ _ _ _ Shared01.fact235 fact10 Shared01.fact232 fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact18 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h39 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic111 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact235 fact10 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact19 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ fact18 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition20 : Nonempty TopologyByExample.RigidDendrite := by
  have h45 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h45
private theorem fact21 : ¬(PreconnectedSpace (sp2)) :=
  have _h46 : Nonempty TopologyByExample.RigidDendrite := condition20
  have _h47 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact22 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic112 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact23 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact21 fact22 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact24 : ¬(DiscreteTopology (sp2)) :=
  propLogic112 _ _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact25 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact21 fact24 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact26 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h57 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h58 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic108 _ _ _ _ Shared01.fact235 fact10 Shared01.fact247 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact27 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic112 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact28 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h63 : Nontrivial TopologyByExample.RigidDendrite := condition14
  have _h64 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition16
  propLogic100 _ _ _ _ Shared01.fact235 fact10 Shared01.fact250 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact29 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact30 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic86 _ _ _ Shared01.fact20 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact31 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic113 _ _ _ fact30 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact32 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic9 _ _ fact31 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact19 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact34 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic89 _ _ _ Shared01.fact32 Shared03.fact73 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact35 : T1Space (sp2) :=
  propLogic114 _ _ _ Shared01.fact245 fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact36 : T2Space (sp2) :=
  propLogic114 _ _ _ Shared01.fact231 fact12 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact37 : CompactSpace (sp2) :=
  propLogic114 _ _ _ Shared01.fact230 fact11 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact38 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic86 _ _ _ Shared01.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact39 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic113 _ _ _ fact38 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact40 : ¬(Finite (sp2)) :=
  propLogic112 _ _ _ Shared01.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact41 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic89 _ _ _ Shared01.fact33 Shared03.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact42 : T0Space (sp2) :=
  propLogic114 _ _ _ Shared01.fact253 fact41 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact43 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic92 _ _ _ Shared01.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared01.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared01.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic92 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact48 : CompactSpace (sp6) :=
  propLogic95 _ _ _ Shared01.fact1 Shared02.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact49 : T2Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact2 Shared02.fact33 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact50 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  propLogic28 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nontrivial Circle := by
  have h112 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h112
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h111 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition15
  have _h113 : Nontrivial Circle := condition51
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact35 Shared02.fact7 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty Circle := by
  have h120 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h120
private theorem fact55 : ¬(PreconnectedSpace (sp6)) :=
  have _h119 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition15
  have _h121 : Nonempty Circle := condition54
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact56 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic105 _ _ _ Shared02.fact36 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact55 fact56 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact58 : ¬(DiscreteTopology (sp6)) :=
  propLogic94 _ _ _ Shared01.fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact55 fact58 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact60 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared01.fact25 Shared02.fact15 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact61 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic95 _ _ _ Shared01.fact29 Shared02.fact27 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact62 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic106 _ _ _ Shared01.fact26 Shared02.fact23 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact63 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic38 _ _ _ Shared01.fact31 Shared02.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.CountableDenseHomogeneousSpace (sp6) :=
  propLogic38 _ _ _ Shared01.fact21 Shared02.fact11 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact65 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact66 : T1Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact32 Shared02.fact34 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic94 _ _ _ Shared01.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact68 : ¬(Finite (sp6)) :=
  propLogic94 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact69 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared01.fact33 Shared02.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := by
  have h151 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nontrivial
  exact h151
private theorem fact71 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h152 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition70
  propLogic18 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  have _h156 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition70
  propLogic10 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact73 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp9)))
private theorem fact74 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  have _h160 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition70
  propLogic0 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact75 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  have _h163 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition70
  propLogic20 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact76 : CompactSpace (sp9) :=
  propLogic4 _ _ Shared01.fact1 («conditional_rule.countable-power-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact77 : T2Space (sp9) :=
  propLogic4 _ _ Shared01.fact2 («conditional_rule.countable-power-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact78 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  propLogic28 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp9)))
private theorem fact79 : TopologyByExample.HomogeneousSpace (sp9) :=
  propLogic1 _ _ Shared01.fact5 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact80 : TopologyByExample.BihomogeneousSpace (sp9) :=
  propLogic1 _ _ Shared01.fact4 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact81 : TotallySeparatedSpace (sp9) :=
  propLogic4 _ _ Shared01.fact34 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact82 : TopologyByExample.StronglyTwoHomogeneousSpace (sp9) :=
  propLogic19 _ _ _ fact81 fact79 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp9)))
private theorem fact83 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  have _h180 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition70
  propLogic21 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact84 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic14 _ _ fact79 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp9)))
private theorem fact85 : TopologyByExample.OpenOrbitsSpace (sp9) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp9)))
private theorem fact86 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  propLogic16 _ _ Shared01.fact26 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact87 : ZeroDimensionalSpace (sp9) :=
  propLogic4 _ _ Shared01.fact13 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact88 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp9) :=
  propLogic19 _ _ _ fact87 fact85 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp9)))
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace (sp9)) :=
  propLogic3 _ _ Shared01.fact20 («conditional_rule.countable-power-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace (sp9) :=
  propLogic9 _ _ fact89 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp9)) (h1 := h1))
private theorem fact91 : TopologyByExample.AdmitsTopologicalGroupStructure (sp9) :=
  propLogic116 _ _ Shared01.fact3 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact92 : T1Space (sp9) :=
  propLogic4 _ _ Shared01.fact32 («conditional_rule.countable-power-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact93 : ¬(PreconnectedSpace (sp9)) :=
  propLogic3 _ _ Shared01.fact16 («conditional_rule.countable-power-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact94 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic3 _ _ Shared01.fact28 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact95 : ¬(Subsingleton TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic7 _ _ Shared01.fact23 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact96 : ¬(DiscreteTopology (sp9)) :=
  propLogic11 _ _ fact95 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact97 : ¬(SecondCountableTopology (sp9)) :=
  propLogic3 _ _ Shared01.fact7 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact98 : ¬(Finite (sp9)) :=
  propLogic13 _ _ fact97 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp9)))
private theorem fact99 : T0Space (sp9) :=
  propLogic4 _ _ Shared01.fact33 («conditional_rule.countable-power-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact100 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact101 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact103 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact104 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact105 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact106 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
private theorem fact107 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ fact106 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact108 : RegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact109 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
private theorem fact110 : WeaklyLocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact111 : LocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic29 _ _ _ fact108 fact110 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h235 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h237 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h237
private theorem fact114 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h236 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition112
  have _h238 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  propLogic117 _ _ _ _ _ Shared00.fact37 fact111 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact115 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact114 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact116 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact117 : ¬(PreconnectedSpace (sp4)) :=
  have _h246 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition112
  have _h247 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact118 : ¬(DiscreteTopology (sp4)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact119 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact117 fact118 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact120 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
private theorem fact121 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact122 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact123 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ fact122 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact124 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact34 fact123 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact125 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact126 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic95 _ _ _ Shared00.fact40 fact125 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact127 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
private theorem fact128 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic54 _ _ _ _ fact109 fact122 fact127 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact129 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic106 _ _ _ Shared00.fact36 fact128 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact130 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic19 _ _ _ fact106 fact125 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact131 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact42 fact130 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact132 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact25 («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact133 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ fact132 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact134 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact115 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact135 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
private theorem fact136 : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact137 : T1Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact46 fact136 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact138 : T2Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact11 fact135 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact139 : ¬(CompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact140 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
private theorem fact141 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic52 _ _ fact140 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact142 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact143 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic13 _ _ fact142 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact144 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic105 _ _ _ fact143 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact145 : ¬(Finite (sp4)) :=
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact146 : T0Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ fact136 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact147 : T0Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact44 fact146 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact148 : ¬(TopologyByExample.RigidSpace (sp10)) :=
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact149 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp10)) :=
  propLogic92 _ _ _ Shared00.fact75 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact150 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp10)) :=
  propLogic92 _ _ _ Shared00.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact151 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp10)) :=
  propLogic92 _ _ _ Shared00.fact61 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact152 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp10)) :=
  propLogic92 _ _ _ Shared00.fact74 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact153 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp10)) :=
  propLogic92 _ _ _ Shared00.fact64 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact154 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic4 _ _ Shared01.fact156 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition155 : Nonempty (ℕ → ℕ) := by
  have h315 : Nonempty (ℕ → ℕ) := inferInstance
  exact h315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nontrivial (CofiniteTopology ℕ) := by
  have h318 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h318
  have h317 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h318
    exact (inferInstance))
  exact h317
private theorem fact157 : ¬(TopologyByExample.HomogeneousSpace (sp10)) :=
  have _h316 : Nonempty (ℕ → ℕ) := condition155
  have _h319 : Nontrivial (CofiniteTopology ℕ) := condition156
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ fact154 Shared01.fact112 («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact158 : ¬(TopologyByExample.BihomogeneousSpace (sp10)) :=
  propLogic13 _ _ fact157 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition159 : Nonempty (CofiniteTopology ℕ) := by
  have h327 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h327
  have h326 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h327
    exact (inferInstance))
  exact h326
private theorem fact160 : ¬(PreconnectedSpace (sp10)) :=
  have _h325 : Nonempty (ℕ → ℕ) := condition155
  have _h328 : Nonempty (CofiniteTopology ℕ) := condition159
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact161 : ¬(TotallySeparatedSpace (sp10)) :=
  propLogic105 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact162 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp10)) :=
  propLogic85 _ _ _ fact160 fact161 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp10)) (h2 := h2))
private theorem fact163 : ¬(DiscreteTopology (sp10)) :=
  propLogic94 _ _ _ Shared00.fact60 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact164 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp10)) :=
  propLogic79 _ _ _ fact160 fact163 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp10)) (h2 := h2))
private theorem fact165 : TopologyByExample.FinitelyManyOrbitsSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact76 Shared01.fact117 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact166 : TopologyByExample.OpenOrbitsSpace (sp10) :=
  propLogic95 _ _ _ Shared00.fact81 Shared01.fact116 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact167 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp10)) :=
  propLogic106 _ _ _ Shared00.fact78 Shared01.fact118 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact168 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp10) :=
  propLogic38 _ _ _ Shared00.fact53 Shared01.fact98 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact169 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp10)) :=
  propLogic118 _ _ _ _ _ _ _ Shared00.fact85 Shared01.fact107 Shared01.fact106 Shared01.fact102 («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact170 : ¬(CompletelyRegularSpace (sp10)) :=
  propLogic105 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact171 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp10)) :=
  propLogic13 _ _ fact170 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp10)))
private theorem fact172 : T1Space (sp10) :=
  propLogic95 _ _ _ Shared00.fact91 Shared01.fact99 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact173 : ¬(T2Space (sp10)) :=
  propLogic105 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact174 : ¬(CompactSpace (sp10)) :=
  propLogic94 _ _ _ Shared00.fact63 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact175 : ¬(TopologicalSpace.MetrizableSpace (sp10)) :=
  propLogic105 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact176 : ¬(Finite (sp10)) :=
  propLogic94 _ _ _ Shared00.fact72 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact177 : T0Space (sp10) :=
  propLogic95 _ _ _ Shared00.fact57 Shared01.fact100 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (CofiniteTopology ℕ)))
private theorem fact178 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic81 _ _ _ Shared00.fact153 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact179 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact150 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact180 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact146 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact181 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact182 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact155 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact183 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic81 _ _ _ Shared00.fact141 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact184 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.biconnectedSpace
private theorem fact185 : PreconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition186 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h378 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h380 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h380
private theorem fact188 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h379 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition186
  have _h381 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition187
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ fact185 Shared00.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact189 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic13 _ _ fact188 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition190 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h387 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h387
private theorem fact191 : ¬(PreconnectedSpace (sp0)) :=
  have _h388 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := condition190
  have _h389 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition187
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact192 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_hasDispersionPoint
private theorem fact193 : ¬(Subsingleton TopologyByExample.BridgeProfiles.BaloghOnly) :=
  have _h395 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := condition190
  propLogic7 _ _ fact192 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact194 : ¬(TotallyDisconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic60 _ _ _ fact185 fact193 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact195 : ¬(TotallySeparatedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic7 _ _ fact194 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic86 _ _ _ fact195 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact197 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact191 fact196 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact198 : ¬(SequentialSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BiconnectedBridgeTree.not_sequential
private theorem fact199 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic13 _ _ fact198 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact200 : ¬(DiscreteTopology TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact201 : ¬(DiscreteTopology (sp0)) :=
  propLogic86 _ _ _ fact200 («conditional_rule.sum-discrete» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact202 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact191 fact201 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact203 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h410 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition186
  have _h411 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition187
  propLogic108 _ _ _ _ fact185 Shared00.fact156 Shared00.fact151 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact204 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic84 _ _ _ Shared00.fact152 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact205 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
private theorem fact206 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h416 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := condition186
  have _h417 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := condition187
  propLogic100 _ _ _ _ fact185 Shared00.fact156 fact205 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact207 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact208 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BiconnectedBridgeTree.not_ccc
private theorem fact209 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic7 _ _ fact208 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact210 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic86 _ _ _ fact209 («conditional_rule.sum-separable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact211 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact210 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact189 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact213 : T2Space TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.t2Space
private theorem fact214 : T1Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic14 _ _ fact213 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact215 : T1Space (sp0) :=
  propLogic89 _ _ _ fact214 Shared00.fact131 («conditional_rule.sum-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact216 : T2Space (sp0) :=
  propLogic89 _ _ _ fact213 Shared00.fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact217 : ¬(CompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic119 _ _ _ _ fact213 fact184 fact193 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact218 : ¬(CompactSpace (sp0)) :=
  propLogic86 _ _ _ fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact219 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_countablyMetacompactSpace
private theorem fact220 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic7 _ _ fact219 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact221 : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic7 _ _ fact220 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact222 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic13 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic86 _ _ _ fact222 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact224 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.has_sequence
private theorem fact225 : ¬(Finite TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic120 _ _ fact224 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact226 : ¬(Finite (sp0)) :=
  propLogic86 _ _ _ fact225 («conditional_rule.sum-finite» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact227 : T0Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic14 _ _ fact214 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact228 : T0Space (sp0) :=
  propLogic89 _ _ _ fact227 Shared00.fact154 («conditional_rule.sum-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact229 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_rigid
private theorem fact230 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic80 _ _ _ fact229 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact231 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact232 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared00.fact106 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact233 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared00.fact99 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact234 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared00.fact127 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact235 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact236 : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact237 : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact238 : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact239 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BucketHandle.Space :=
  propLogic28 _ _ _ fact236 fact238 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.BucketHandle.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nontrivial TopologyByExample.BucketHandle.Space := by
  have h470 : Nontrivial TopologyByExample.BucketHandle.Space := inferInstance
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition241 : Nonempty TopologyByExample.CompactFranklinRajagopalan := by
  have h472 : Nonempty TopologyByExample.CompactFranklinRajagopalan := inferInstance
  exact h472
private theorem fact242 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h471 : Nontrivial TopologyByExample.BucketHandle.Space := condition240
  have _h473 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition241
  propLogic98 _ _ _ _ _ fact235 Shared00.fact128 fact239 Shared00.fact103 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact243 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h476 : Nontrivial TopologyByExample.BucketHandle.Space := condition240
  have _h477 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition241
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ fact235 Shared00.fact128 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact244 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ fact243 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty TopologyByExample.BucketHandle.Space := by
  have h483 : Nonempty TopologyByExample.BucketHandle.Space := inferInstance
  exact h483
private theorem fact246 : ¬(PreconnectedSpace (sp3)) :=
  have _h484 : Nonempty TopologyByExample.BucketHandle.Space := condition245
  have _h485 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition241
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
private theorem fact248 : ¬(TotallyDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic13 _ _ fact247 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact249 : ¬(TotallySeparatedSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact248 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic86 _ _ _ fact249 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact251 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact246 fact250 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact252 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
private theorem fact253 : ¬(DiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogic13 _ _ fact252 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact254 : ¬(DiscreteTopology (sp3)) :=
  propLogic86 _ _ _ fact253 («conditional_rule.sum-discrete» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact255 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact246 fact254 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact256 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h501 : Nontrivial TopologyByExample.BucketHandle.Space := condition240
  have _h502 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition241
  propLogic108 _ _ _ _ fact235 Shared00.fact128 Shared00.fact117 («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact257 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
private theorem fact258 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.BucketHandle.Space) :=
  propLogic46 _ _ _ fact235 fact257 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact259 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic86 _ _ _ fact258 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact260 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
private theorem fact261 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact262 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h511 : Nontrivial TopologyByExample.BucketHandle.Space := condition240
  have _h512 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition241
  propLogic100 _ _ _ _ fact235 Shared00.fact128 fact261 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact263 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact264 : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
private theorem fact265 : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BucketHandle.Space) :=
  propLogic62 _ _ _ fact264 fact258 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact267 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h521 : Nontrivial TopologyByExample.BucketHandle.Space := condition240
  have _h522 : Nonempty TopologyByExample.CompactFranklinRajagopalan := condition241
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ fact265 Shared00.fact122 fact235 Shared00.fact128 fact266 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact244 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact269 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogic14 _ _ fact238 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact270 : T1Space (sp3) :=
  propLogic89 _ _ _ fact269 Shared00.fact125 («conditional_rule.sum-t1» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact271 : T2Space (sp3) :=
  propLogic89 _ _ _ fact238 Shared00.fact102 («conditional_rule.sum-t2» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact272 : CompactSpace (sp3) :=
  propLogic89 _ _ _ fact236 Shared00.fact100 («conditional_rule.sum-compact» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact273 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic84 _ _ _ Shared00.fact120 («conditional_rule.sum-metrizable» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact274 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
private theorem fact275 : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogic13 _ _ fact274 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact276 : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact277 : ¬(Finite (sp3)) :=
  propLogic86 _ _ _ fact276 («conditional_rule.sum-finite» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact278 : T0Space TopologyByExample.BucketHandle.Space :=
  propLogic14 _ _ fact269 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BucketHandle.Space)))
private theorem fact279 : T0Space (sp3) :=
  propLogic89 _ _ _ fact278 Shared00.fact124 («conditional_rule.sum-t0» (X := (TopologyByExample.BucketHandle.Space)) (Y := (TopologyByExample.CompactFranklinRajagopalan)))
private theorem fact280 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic13 _ _ fact127 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact281 : ¬(Subsingleton TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic7 _ _ fact280 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact282 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ fact122 fact281 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact283 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic80 _ _ _ fact282 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact284 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
private theorem fact285 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic120 _ _ fact284 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact286 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic34 _ _ _ fact122 fact285 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact287 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact286 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact288 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic122 _ _ _ fact140 fact135 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact289 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ fact109 fact288 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact290 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic34 _ _ _ fact122 fact289 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact291 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact290 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact292 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic51 _ _ _ _ _ fact109 fact135 fact122 fact285 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact293 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact292 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact294 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic81 _ _ _ Shared01.fact185 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact295 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeContinuum.Space :=
  propLogic28 _ _ _ fact109 fact135 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact296 : ¬(DiscreteTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic30 _ _ _ fact109 fact285 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact297 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic34 _ _ _ fact122 fact296 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition298 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h583 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h583
  have h584 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h583
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h584
  have h582 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h583
    let h_infinite := h584
    exact (inferInstance))
  exact h582
private theorem fact299 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h581 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  have _h585 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic123 _ _ _ _ _ Shared01.fact159 fact295 Shared01.fact166 fact297 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact300 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic53 _ _ _ fact106 fact142 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact301 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h590 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  have _h591 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic82 _ _ _ fact300 Shared01.fact175 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact302 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ fact301 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact303 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact304 : ¬(PreconnectedSpace (sp1)) :=
  have _h599 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  have _h600 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition298
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact305 : ¬(DiscreteTopology (sp1)) :=
  propLogic86 _ _ _ fact296 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact306 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact304 fact305 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact307 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic29 _ _ _ fact123 Shared01.fact172 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact308 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic89 _ _ _ fact125 Shared01.fact178 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact309 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic88 _ _ _ fact128 Shared01.fact174 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact310 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic29 _ _ _ fact130 Shared01.fact177 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact311 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact312 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact311 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact313 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact302 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact314 : T1Space (sp1) :=
  propLogic89 _ _ _ fact136 Shared01.fact184 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact315 : T2Space (sp1) :=
  propLogic89 _ _ _ fact135 Shared01.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact316 : ¬(CompactSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact317 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic86 _ _ _ fact143 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact318 : ¬(Finite (sp1)) :=
  propLogic86 _ _ _ fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact319 : T0Space (sp1) :=
  propLogic89 _ _ _ fact146 Shared01.fact182 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact320 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic80 _ _ _ fact282 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact321 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ fact286 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact322 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ fact290 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact323 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ fact292 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact324 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact147 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact325 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic81 _ _ _ Shared02.fact151 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition326 : Nonempty ℚ := by
  have h645 : Nonempty ℚ := inferInstance
  exact h645
private theorem fact327 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h644 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  have _h646 : Nonempty ℚ := condition326
  propLogic124 _ _ _ fact111 Shared02.fact167 («conditional_rule.sum-lc-nlc-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact328 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact327 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact329 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact328 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact330 : ¬(PreconnectedSpace (sp7)) :=
  have _h654 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  have _h655 : Nonempty ℚ := condition326
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact331 : ¬(DiscreteTopology (sp7)) :=
  propLogic86 _ _ _ fact296 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact332 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact330 fact331 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact333 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic29 _ _ _ fact123 Shared02.fact160 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact334 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic89 _ _ _ fact125 Shared02.fact169 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact335 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic88 _ _ _ fact128 Shared02.fact166 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact336 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic29 _ _ _ fact130 Shared02.fact168 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact337 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
private theorem fact338 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic125 _ _ _ _ _ _ _ _ _ _ fact337 Shared02.fact172 fact111 Shared02.fact167 Shared02.fact155 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact339 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact328 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact340 : T1Space (sp7) :=
  propLogic89 _ _ _ fact136 Shared02.fact174 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact341 : T2Space (sp7) :=
  propLogic89 _ _ _ fact135 Shared02.fact173 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact342 : ¬(CompactSpace (sp7)) :=
  propLogic84 _ _ _ Shared02.fact150 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact343 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic86 _ _ _ fact143 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact344 : ¬(Finite (sp7)) :=
  propLogic86 _ _ _ fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact345 : T0Space (sp7) :=
  propLogic89 _ _ _ fact146 Shared02.fact175 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact346 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic81 _ _ _ fact282 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact347 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact286 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact348 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact290 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact349 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic81 _ _ _ fact292 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact350 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact351 : TotallySeparatedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic19 _ _ _ fact106 fact146 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact352 : TotallyDisconnectedSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ fact351 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact353 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h699 : Nontrivial (CofiniteTopology ℕ) := condition156
  have _h700 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  propLogic98 _ _ _ _ _ Shared01.fact112 fact352 Shared01.fact105 fact295 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact354 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h703 : Nontrivial (CofiniteTopology ℕ) := condition156
  have _h704 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact352 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact355 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact354 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact356 : ¬(PreconnectedSpace (sp5)) :=
  have _h710 : Nonempty (CofiniteTopology ℕ) := condition159
  have _h711 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact357 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact358 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact356 fact357 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact359 : ¬(DiscreteTopology (sp5)) :=
  propLogic84 _ _ _ fact296 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact360 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact356 fact359 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact361 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic29 _ _ _ Shared01.fact117 fact123 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact362 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact116 fact125 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact363 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic88 _ _ _ Shared01.fact118 fact128 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact364 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic29 _ _ _ Shared01.fact98 fact130 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact365 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h729 : Nontrivial (CofiniteTopology ℕ) := condition156
  have _h730 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition113
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact122 fact337 Shared01.fact112 fact352 Shared01.fact101 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact366 : ¬(CompletelyRegularSpace (sp5)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact367 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact366 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp5)))
private theorem fact368 : T1Space (sp5) :=
  propLogic89 _ _ _ Shared01.fact99 fact136 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact369 : ¬(T2Space (sp5)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact370 : CompactSpace (sp5) :=
  propLogic89 _ _ _ Shared01.fact104 fact109 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact371 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic84 _ _ _ fact143 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact372 : ¬(Finite (sp5)) :=
  propLogic84 _ _ _ fact285 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact373 : T0Space (sp5) :=
  propLogic89 _ _ _ Shared01.fact100 fact146 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact374 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic81 _ _ _ Shared00.fact82 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact375 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic81 _ _ _ Shared00.fact75 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact376 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic81 _ _ _ Shared00.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact377 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic81 _ _ _ Shared00.fact61 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact378 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic81 _ _ _ Shared00.fact74 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact379 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic81 _ _ _ Shared00.fact64 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition380 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h761 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h761
private theorem fact381 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h762 : Nontrivial TopologyByExample.OpenRigidDendrite := condition380
  have _h763 : Nonempty (ℕ → ℕ) := condition155
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact192 fact154 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact382 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic13 _ _ fact381 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h769 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h769
private theorem fact384 : ¬(PreconnectedSpace (sp8)) :=
  have _h770 : Nonempty TopologyByExample.OpenRigidDendrite := condition383
  have _h771 : Nonempty (ℕ → ℕ) := condition155
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact385 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic86 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact386 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic85 _ _ _ fact384 fact385 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact387 : ¬(DiscreteTopology (sp8)) :=
  propLogic84 _ _ _ Shared00.fact60 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact388 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic79 _ _ _ fact384 fact387 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact389 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  have _h781 : Nontrivial TopologyByExample.OpenRigidDendrite := condition380
  have _h782 : Nonempty (ℕ → ℕ) := condition155
  propLogic108 _ _ _ _ Shared00.fact192 fact154 Shared00.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact390 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic86 _ _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact391 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h787 : Nontrivial TopologyByExample.OpenRigidDendrite := condition380
  have _h788 : Nonempty (ℕ → ℕ) := condition155
  propLogic100 _ _ _ _ Shared00.fact192 fact154 Shared00.fact210 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact392 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact390 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact393 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  have _h793 : Nontrivial TopologyByExample.OpenRigidDendrite := condition380
  have _h794 : Nonempty (ℕ → ℕ) := condition155
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact198 Shared00.fact88 Shared00.fact192 fact154 Shared00.fact202 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact394 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic13 _ _ fact382 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact395 : T1Space (sp8) :=
  propLogic89 _ _ _ Shared00.fact194 Shared00.fact91 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact396 : T2Space (sp8) :=
  propLogic89 _ _ _ Shared00.fact193 Shared00.fact92 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact397 : ¬(CompactSpace (sp8)) :=
  propLogic84 _ _ _ Shared00.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact398 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic89 _ _ _ Shared00.fact211 Shared00.fact80 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact399 : ¬(Finite (sp8)) :=
  propLogic84 _ _ _ Shared00.fact72 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact400 : T0Space (sp8) :=
  propLogic89 _ _ _ Shared00.fact213 Shared00.fact57 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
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
-- 00000111101101111110000: countable-power(cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T1Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact71, fact73, fact72, fact74, fact75, fact78, fact79, fact80, fact82, fact83, fact84, fact85, fact86, fact88, fact90, fact91, fact92, fact77, fact76, fact93, fact94, fact96, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (519648 : Nat).testBit i.val) :=
  Core.mk_realises 519648 (dec_false fact71) (dec_false fact73) (dec_false fact72) (dec_false fact74) (dec_false fact75) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_true fact82) (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_false fact86) (dec_true fact88) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact77) (dec_true fact76) (dec_false fact93) (dec_false fact94) (dec_false fact96) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (519648 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact99, realises100⟩
-- 00000000001101101100000: sum(baire-metric-c, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact114, fact115, fact116, fact119, fact124, fact126, fact129, fact131, fact133, fact134, fact137, fact138, fact139, fact117, fact144, fact118, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (224256 : Nat).testBit i.val) :=
  Core.mk_realises 224256 (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact119) (dec_true fact124) (dec_true fact126) (dec_false fact129) (dec_true fact131) (dec_true fact133) (dec_false fact134) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_false fact117) (dec_false fact144) (dec_false fact118) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224256 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, fact147, realises115⟩
-- 00000000001101001000000: sum(baire-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (T1Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact148, fact149, fact150, fact151, fact152, fact153, fact157, fact158, fact162, fact164, fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact173, fact174, fact160, fact175, fact163, fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (76800 : Nat).testBit i.val) :=
  Core.mk_realises 76800 (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact157) (dec_false fact158) (dec_false fact162) (dec_false fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact160) (dec_false fact175) (dec_false fact163) (dec_false fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76800 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact177, realises120⟩
-- 00000000000010101100000: sum(bridge-tree-balogh, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (T1Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (T2Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact178, fact179, fact180, fact181, fact182, fact183, fact188, fact189, fact197, fact202, fact203, fact204, fact206, fact207, fact211, fact212, fact215, fact216, fact218, fact191, fact223, fact201, fact226⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (217088 : Nat).testBit i.val) :=
  Core.mk_realises 217088 (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact188) (dec_false fact189) (dec_false fact197) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact206) (dec_false fact207) (dec_true fact211) (dec_false fact212) (dec_true fact215) (dec_true fact216) (dec_false fact218) (dec_false fact191) (dec_false fact223) (dec_false fact201) (dec_false fact226)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact228, realises122⟩
-- 00000100000010001110000: sum(bucket-handle, compact-franklin-rajagopalan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (T1Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (T2Space ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (CompactSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) ∧ (¬(Finite ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)))) := ⟨fact230, fact231, fact232, fact233, fact234, fact242, fact243, fact244, fact251, fact255, fact256, fact259, fact262, fact263, fact267, fact268, fact270, fact271, fact272, fact246, fact273, fact254, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow ((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)) = (fun i ↦ (462880 : Nat).testBit i.val) :=
  Core.mk_realises 462880 (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact251) (dec_false fact255) (dec_false fact256) (dec_false fact259) (dec_true fact262) (dec_false fact263) (dec_false fact267) (dec_false fact268) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_false fact246) (dec_false fact273) (dec_false fact254) (dec_false fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (462880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BucketHandle.Space) ⊕ (TopologyByExample.CompactFranklinRajagopalan)), inferInstance, fact279, realises123⟩
-- 00000100001101101100000: sum(cantor-cube-continuum, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact283, fact287, fact291, fact293, fact294, fact299, fact301, fact302, fact303, fact306, fact307, fact308, fact309, fact310, fact312, fact313, fact314, fact315, fact316, fact304, fact317, fact305, fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (224288 : Nat).testBit i.val) :=
  Core.mk_realises 224288 (dec_false fact283) (dec_false fact287) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_true fact299) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_true fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact304) (dec_false fact317) (dec_false fact305) (dec_false fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact319, realises124⟩
-- 00000000001101001100000: sum(cantor-cube-continuum, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact327, fact328, fact329, fact332, fact333, fact334, fact335, fact336, fact338, fact339, fact340, fact341, fact342, fact330, fact343, fact331, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)) = (fun i ↦ (207872 : Nat).testBit i.val) :=
  Core.mk_realises 207872 (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342) (dec_false fact330) (dec_false fact343) (dec_false fact331) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (207872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)), inferInstance, fact345, realises125⟩
-- 00000100001101001010000: sum(cofinite-naturals, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨fact346, fact347, fact348, fact349, fact350, fact353, fact354, fact355, fact358, fact360, fact361, fact362, fact363, fact364, fact365, fact367, fact368, fact369, fact370, fact356, fact371, fact359, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (338976 : Nat).testBit i.val) :=
  Core.mk_realises 338976 (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact353) (dec_false fact354) (dec_false fact355) (dec_false fact358) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_true fact370) (dec_false fact356) (dec_false fact371) (dec_false fact359) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (338976 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, fact373, realises136⟩
-- 00000000000010001100100: sum(open-rigid-dendrite, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) := ⟨fact374, fact375, fact376, fact377, fact378, fact379, fact381, fact382, fact386, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact384, fact398, fact387, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)) = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  Core.mk_realises 1249280 (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_true fact396) (dec_false fact397) (dec_false fact384) (dec_true fact398) (dec_false fact387) (dec_false fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)), inferInstance, fact400, realises177⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
