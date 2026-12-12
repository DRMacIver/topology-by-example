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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Spaces.VanMill.Main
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
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp1 := TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic21 _ _ _ Shared03.fact60 («conditional_rule.sum-not-rigid-clauses» (X := (sp1)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic21 _ _ _ Shared03.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic21 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic21 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic21 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic146 _ _ Shared01.fact91 Shared01.fact91 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.RigidDendrite := by
  have h15 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty (sp1) := by
  have h16 : Nonempty TopologyByExample.RigidDendrite := condition6
  let : Nonempty TopologyByExample.RigidDendrite := h16
  have h14 : Nonempty (sp1) := inferInstance
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty ℕ := by
  have h19 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h19
  have h18 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h19
    exact (inferInstance))
  exact h18
private theorem fact9 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h17 : Nonempty (sp1) := condition7
  have _h20 : Nonempty ℕ := condition8
  propLogic76 _ _ _ _ _ Shared03.fact41 Shared02.fact68 Shared03.fact47 fact5 («conditional_rule.sum-nd-compact-open» (X := (sp1)) (Y := (ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic45 _ _ Shared01.fact97 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact11 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h25 : Nonempty (sp1) := condition7
  have _h26 : Nonempty ℕ := condition8
  propLogic147 _ _ _ _ _ fact10 Shared03.fact69 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp1)) (Y := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact13 : ¬(PreconnectedSpace (sp0)) :=
  have _h32 : Nonempty (sp1) := condition7
  have _h33 : Nonempty ℕ := condition8
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (sp1)) (Y := (ℕ)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic45 _ _ Shared01.fact98 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic66 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := (sp1)) (Y := (ℕ)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic64 _ _ _ fact13 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact17 : ¬(DiscreteTopology (sp1)) :=
  propLogic45 _ _ Shared01.fact86 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact18 : ¬(DiscreteTopology (sp0)) :=
  propLogic66 _ _ _ fact17 («conditional_rule.sum-discrete» (X := (sp1)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic54 _ _ _ fact13 fact18 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact20 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h47 : Nonempty (sp1) := condition7
  have _h48 : Nonempty ℕ := condition8
  propLogic113 _ _ _ _ Shared03.fact41 fact5 Shared02.fact79 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp1)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic45 _ _ Shared01.fact94 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact22 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic66 _ _ _ fact21 («conditional_rule.sum-open-orbits» (X := (sp1)) (Y := (ℕ)))
private theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact24 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic79 _ _ _ fact23 Shared03.fact56 («conditional_rule.sum-hfpp-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact26 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic100 _ _ _ Shared02.fact84 fact21 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp1)))
private theorem fact27 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic148 _ _ _ _ _ _ _ _ _ _ Shared02.fact86 Shared03.fact62 fact5 Shared03.fact41 fact26 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp1)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact29 : T1Space (sp0) :=
  propLogic27 _ _ _ Shared02.fact90 Shared03.fact65 («conditional_rule.sum-t1» (X := (sp1)) (Y := (ℕ)))
private theorem fact30 : T2Space (sp0) :=
  propLogic27 _ _ _ Shared02.fact91 Shared03.fact64 («conditional_rule.sum-t2» (X := (sp1)) (Y := (ℕ)))
private theorem fact31 : ¬(CompactSpace (sp0)) :=
  propLogic24 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (sp1)) (Y := (ℕ)))
private theorem fact32 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic27 _ _ _ Shared02.fact82 Shared03.fact57 («conditional_rule.sum-metrizable» (X := (sp1)) (Y := (ℕ)))
private theorem fact33 : ¬(Finite (sp0)) :=
  propLogic24 _ _ _ Shared03.fact42 («conditional_rule.sum-finite» (X := (sp1)) (Y := (ℕ)))
private theorem fact34 : T0Space (sp0) :=
  propLogic27 _ _ _ Shared02.fact89 Shared03.fact63 («conditional_rule.sum-t0» (X := (sp1)) (Y := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact93 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic21 _ _ _ fact35 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact37 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact38 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact39 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic21 _ _ _ fact38 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact40 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic21 _ _ _ fact37 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact41 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic21 _ _ _ Shared02.fact93 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact42 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact43 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic21 _ _ _ fact42 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty Unit := by
  have h91 : Nonempty Unit := inferInstance
  exact h91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty unitInterval := by
  have h93 : Nonempty unitInterval := inferInstance
  exact h93
private theorem fact46 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h92 : Nonempty Unit := condition44
  have _h94 : Nonempty unitInterval := condition45
  propLogic76 _ _ _ _ _ Shared00.fact29 Shared00.fact27 Shared02.fact97 Shared02.fact105 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h97 : Nonempty Unit := condition44
  have _h98 : Nonempty unitInterval := condition45
  propLogic149 _ _ _ _ _ Shared00.fact47 Shared02.fact112 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact49 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h104 : Nonempty Unit := condition44
  have _h105 : Nonempty unitInterval := condition45
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact50 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic24 _ _ _ Shared02.fact113 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact51 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic64 _ _ _ fact49 fact50 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact52 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic24 _ _ _ Shared02.fact101 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic54 _ _ _ fact49 fact52 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact54 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic78 _ _ _ Shared00.fact35 Shared02.fact102 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact55 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic24 _ _ _ Shared02.fact108 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact56 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h119 : Nonempty Unit := condition44
  have _h120 : Nonempty unitInterval := condition45
  propLogic81 _ _ _ _ Shared00.fact29 Shared00.fact36 Shared02.fact105 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact58 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic150 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact41 Shared02.fact110 Shared00.fact29 Shared02.fact105 Shared02.fact100 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact60 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic27 _ _ _ Shared00.fact45 Shared02.fact103 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact61 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic27 _ _ _ Shared00.fact44 Shared02.fact96 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic27 _ _ _ Shared00.fact26 Shared02.fact94 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact63 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic27 _ _ _ Shared00.fact37 Shared02.fact95 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact64 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact65 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic24 _ _ _ fact64 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact66 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic27 _ _ _ Shared00.fact43 Shared02.fact111 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic3 _ _ Shared02.fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact68 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact107 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact108 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic3 _ _ fact67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact21 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact74 : ¬(PreconnectedSpace (sp1)) :=
  have _h156 : Nonempty TopologyByExample.RigidDendrite := condition6
  have _h157 : Nonempty TopologyByExample.RigidDendrite := condition6
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact75 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic64 _ _ _ fact74 fact14 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic54 _ _ _ fact74 fact17 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact77 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact79 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact80 : TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact82 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := TopologyByExample.VanMill.not_hasCountableDispersionSet
private theorem fact83 : ¬(Countable TopologyByExample.VanMill.Carrier) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact84 : ¬(Finite TopologyByExample.VanMill.Carrier) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact85 : ¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier) :=
  propLogic25 _ _ _ fact81 fact84 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic18 _ _ _ fact80 fact83 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact87 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact88 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact89 : TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact90 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogic7 _ _ _ fact79 fact89 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact91 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogic41 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact92 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact93 : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact94 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact95 : T1Space TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact96 : T0Space TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact97 : SecondCountableTopology TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact98 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) :=
  propLogic18 _ _ _ fact97 fact83 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact99 : ¬(DiscreteTopology TopologyByExample.VanMill.Carrier) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact100 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic122 _ _ _ _ fact90 fact96 fact99 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact101 : TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact102 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.VanMill.Carrier) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty TopologyByExample.VanMill.Carrier := by
  have h204 : Nonempty TopologyByExample.VanMill.Carrier := inferInstance
  exact h204
private theorem fact104 : ¬(Subsingleton TopologyByExample.VanMill.Carrier) :=
  have _h205 : Nonempty TopologyByExample.VanMill.Carrier := condition103
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact105 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier) :=
  propLogic19 _ _ _ fact88 fact104 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact106 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic122 _ _ _ _ fact90 fact96 fact99 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact107 : TopologicalSpace.SeparableSpace TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact108 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic36 _ _ _ _ fact107 fact90 fact83 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact109 : T2Space TopologyByExample.VanMill.Carrier :=
  propLogic41 _ _ _ fact96 fact88 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact110 : ¬(TotallyDisconnectedSpace TopologyByExample.VanMill.Carrier) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact111 : ¬(CompactSpace TopologyByExample.VanMill.Carrier) :=
  propLogic1 _ _ _ fact93 fact110 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact112 : PreconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic151 _ _ _ fact79 fact99 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)) (h2 := h2))
private theorem fact113 : CompletelyRegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact114 : RegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact115 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact116 : TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier :=
  propLogic15 _ _ _ _ fact114 fact96 fact115 (fun _ _ _ ↦ «conditional_rule.regular-t0-sigma-locally-finite-base-implies-metrizable» (X := (TopologyByExample.VanMill.Carrier)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact9, fact11, fact12, fact16, fact19, fact20, fact22, fact24, fact25, fact27, fact28, fact29, fact30, fact31, fact13, fact32, fact18, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact9) (dec_false fact11) (dec_false fact12) (dec_false fact16) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_false fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_true fact29) (dec_true fact30) (dec_false fact31) (dec_false fact13) (dec_true fact32) (dec_false fact18) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact34, realises6⟩
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨fact36, fact39, fact40, fact41, fact43, fact46, fact47, fact48, fact51, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact49, fact63, fact52, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false fact36) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact43) (dec_true fact46) (dec_false fact47) (dec_false fact48) (dec_false fact51) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_false fact49) (dec_true fact63) (dec_false fact52) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, fact66, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact35, fact38, fact37, Shared02.fact93, fact42, Shared02.fact97, Shared02.fact107, fact67, fact68, fact69, Shared02.fact102, Shared02.fact108, Shared02.fact106, fact70, Shared02.fact100, fact71, Shared02.fact103, Shared02.fact96, Shared02.fact94, Shared02.fact99, Shared02.fact95, Shared02.fact101, fact64⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact35) (dec_false fact38) (dec_false fact37) (dec_false Shared02.fact93) (dec_false fact42) (dec_true Shared02.fact97) (dec_false Shared02.fact107) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true Shared02.fact102) (dec_false Shared02.fact108) (dec_true Shared02.fact106) (dec_false fact70) (dec_false Shared02.fact100) (dec_false fact71) (dec_true Shared02.fact103) (dec_true Shared02.fact96) (dec_true Shared02.fact94) (dec_true Shared02.fact99) (dec_true Shared02.fact95) (dec_false Shared02.fact101) (dec_false fact64)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared02.fact111, realises16⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨Shared02.fact83, Shared02.fact67, Shared02.fact75, Shared02.fact64, Shared02.fact92, Shared02.fact68, fact72, fact73, fact75, fact76, Shared02.fact79, fact21, fact23, fact77, fact26, fact78, Shared02.fact90, Shared02.fact91, Shared02.fact66, fact74, Shared02.fact82, fact17, Shared02.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false Shared02.fact83) (dec_true Shared02.fact67) (dec_true Shared02.fact75) (dec_true Shared02.fact64) (dec_true Shared02.fact92) (dec_true Shared02.fact68) (dec_false fact72) (dec_false fact73) (dec_false fact75) (dec_false fact76) (dec_false Shared02.fact79) (dec_false fact21) (dec_false fact23) (dec_false fact77) (dec_false fact26) (dec_false fact78) (dec_true Shared02.fact90) (dec_true Shared02.fact91) (dec_true Shared02.fact66) (dec_false fact74) (dec_true Shared02.fact82) (dec_false fact17) (dec_false Shared02.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, Shared02.fact89, realises41⟩
-- 00011111011100011101100: van-mill-boolean-group
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier) ∧ (T1Space TopologyByExample.VanMill.Carrier) ∧ (T2Space TopologyByExample.VanMill.Carrier) ∧ (¬(CompactSpace TopologyByExample.VanMill.Carrier)) ∧ (PreconnectedSpace TopologyByExample.VanMill.Carrier) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier) ∧ (¬(DiscreteTopology TopologyByExample.VanMill.Carrier)) ∧ (¬(Finite TopologyByExample.VanMill.Carrier)) := ⟨fact85, fact87, fact86, fact90, fact91, fact92, fact80, fact89, fact100, fact79, fact81, fact101, fact105, fact106, fact108, fact88, fact95, fact109, fact111, fact112, fact116, fact99, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.VanMill.Carrier) = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  Core.mk_realises 1806072 (dec_false fact85) (dec_false fact87) (dec_false fact86) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact80) (dec_true fact89) (dec_false fact100) (dec_true fact79) (dec_true fact81) (dec_true fact101) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_true fact88) (dec_true fact95) (dec_true fact109) (dec_false fact111) (dec_true fact112) (dec_true fact116) (dec_false fact99) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.VanMill.Carrier), inferInstance, fact96, realises75⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
