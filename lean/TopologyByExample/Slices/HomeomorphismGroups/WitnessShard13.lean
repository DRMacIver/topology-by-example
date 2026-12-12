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
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SharpLayeredSpace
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
public import TopologyByExample.Theorems.RightOrderTopologies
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)
private noncomputable abbrev sp3 := (TopologyByExample.SierpinskiCube) ⊕ (Bool)
private noncomputable abbrev sp4 := (Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp5 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp6 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic78 _ _ _ Shared03.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact147 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact162 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nontrivial TopologyByExample.RigidDendrite := by
  have h12 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℕ := by
  have h15 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h15
  have h14 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h15
    exact (inferInstance))
  exact h14
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h16 : Nonempty ℕ := condition6
  propLogic106 _ _ _ _ _ Shared02.fact197 Shared03.fact165 Shared02.fact194 Shared03.fact139 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact197 Shared03.fact165 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp6)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic81 _ _ _ Shared02.fact218 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp6)) :=
  propLogic81 _ _ _ Shared02.fact206 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic85 _ _ _ _ Shared02.fact197 Shared03.fact165 Shared02.fact209 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic81 _ _ _ Shared02.fact214 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic86 _ _ _ _ Shared02.fact197 Shared03.fact165 Shared02.fact212 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact202 Shared03.fact158 Shared02.fact197 Shared03.fact165 Shared02.fact203 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact22 : T1Space (sp6) :=
  propLogic87 _ _ _ Shared02.fact207 Shared03.fact161 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp6) :=
  propLogic87 _ _ _ Shared02.fact193 Shared03.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic87 _ _ _ Shared02.fact213 Shared03.fact152 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp6)) :=
  propLogic83 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp6) :=
  propLogic87 _ _ _ Shared02.fact215 Shared03.fact159 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ Shared03.fact254 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact29 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared03.fact255 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact30 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact31 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact32 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic11 _ _ _ Shared03.fact255 Shared03.fact258 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic21 _ _ _ fact32 Shared03.fact266 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact34 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic16 _ _ _ Shared03.fact258 Shared03.fact259 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact35 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact36 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic65 _ _ _ Shared03.fact268 Shared03.fact265 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact37 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic0 _ _ Shared03.fact255 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact38 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic42 _ _ _ _ Shared03.fact256 Shared03.fact258 Shared03.fact259 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact39 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact40 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic16 _ _ _ Shared03.fact258 Shared03.fact270 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact41 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ Shared03.fact270 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic88 _ _ _ Shared01.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty Bool := by
  have h99 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h99
  have h98 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h99
    exact (inferInstance))
  exact h98
private theorem fact44 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h100 : Nonempty Bool := condition43
  have _h101 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic190 _ _ _ _ _ Shared01.fact39 Shared01.fact124 Shared02.fact204 Shared02.fact211 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h104 : Nonempty Bool := condition43
  have _h105 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact125 Shared02.fact205 Shared02.fact211 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h108 : Nonempty Bool := condition43
  have _h109 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact121 Shared02.fact191 Shared02.fact211 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h112 : Nonempty Bool := condition43
  have _h113 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic191 _ _ _ _ _ Shared01.fact39 Shared01.fact132 Shared02.fact216 Shared02.fact211 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact48 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h116 : Nonempty Bool := condition43
  have _h117 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic124 _ _ _ _ _ Shared01.fact39 Shared01.fact122 Shared02.fact194 Shared02.fact211 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h120 : Nonempty Bool := condition43
  have _h121 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact80 Shared02.fact197 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact51 : ¬(PreconnectedSpace (sp4)) :=
  have _h127 : Nonempty Bool := condition43
  have _h128 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic83 _ _ _ Shared02.fact218 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic82 _ _ _ fact51 fact52 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact54 : ¬(DiscreteTopology (sp4)) :=
  propLogic83 _ _ _ Shared02.fact206 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact51 fact54 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact56 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h138 : Nonempty Bool := condition43
  have _h139 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic166 _ _ _ _ Shared01.fact39 Shared02.fact211 Shared02.fact209 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic83 _ _ _ Shared02.fact214 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h144 : Nonempty Bool := condition43
  have _h145 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic99 _ _ _ _ Shared01.fact39 Shared02.fact212 Shared02.fact211 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h150 : Nonempty Bool := condition43
  have _h151 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact130 Shared02.fact202 Shared01.fact80 Shared02.fact197 Shared02.fact203 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact62 : T1Space (sp4) :=
  propLogic87 _ _ _ Shared01.fact76 Shared02.fact207 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact63 : T2Space (sp4) :=
  propLogic87 _ _ _ Shared01.fact75 Shared02.fact193 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact64 : CompactSpace (sp4) :=
  propLogic87 _ _ _ Shared01.fact47 Shared02.fact192 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact65 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic87 _ _ _ Shared01.fact66 Shared02.fact213 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact66 : ¬(Finite (sp4)) :=
  propLogic83 _ _ _ Shared02.fact208 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact67 : T0Space (sp4) :=
  propLogic87 _ _ _ Shared01.fact41 Shared02.fact215 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact68 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact69 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact70 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact71 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact72 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact73 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact74 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h179 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h179
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h179
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic41 _ _ _ fact68 fact74 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact76 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact77 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h185 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h185
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h185
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact78 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic213 _ _ _ _ fact77 fact68 fact74 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic16 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact82 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h196 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h196
  have h197 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h196
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h197
  have h198 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h198
  have h199 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h199
  have h200 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h196
    let h_nonempty := h197
    let h_no_bot := h198
    let h_countable := h199
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h196
    let h_nonempty := h197
    let h_no_bot := h198
    let h_countable := h199
    let h_countable_coinitial := h200
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact83 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact84 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact85 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic53 _ _ _ fact69 fact84 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic41 _ _ _ fact68 fact74 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact87 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic54 _ _ _ fact68 fact74 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact89 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h213 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h213
  (by
    let X := ℕᵒᵈ
    let h_countable := h213
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact90 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h215 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h215
  have h216 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h215
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h215
    let h_countable_cofinal_below := h216
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem fact91 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic37 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic49 _ _ _ fact91 fact86 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic41 _ _ _ fact87 fact74 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact94 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact95 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact96 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact97 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact98 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact94 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact100 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic41 _ _ _ fact87 fact74 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty Unit := by
  have h235 : Nonempty Unit := inferInstance
  exact h235
private theorem fact102 : TopologyByExample.RigidSpace (sp5) :=
  have _h236 : Nonempty Unit := condition101
  have _h237 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic185 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact217 Shared02.fact197 Shared00.fact191 Shared02.fact190 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact103 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h240 : Nonempty Unit := condition101
  have _h241 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic186 _ _ _ _ _ Shared00.fact198 Shared00.fact203 Shared02.fact204 Shared02.fact211 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h244 : Nonempty Unit := condition101
  have _h245 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact200 Shared02.fact205 Shared02.fact211 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact105 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have _h248 : Nonempty Unit := condition101
  have _h249 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact192 Shared02.fact191 Shared02.fact211 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact106 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h252 : Nonempty Unit := condition101
  have _h253 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic187 _ _ _ _ _ Shared00.fact198 Shared00.fact216 Shared02.fact216 Shared02.fact211 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact107 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h256 : Nonempty Unit := condition101
  have _h257 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared00.fact198 Shared00.fact196 Shared02.fact194 Shared02.fact211 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h260 : Nonempty Unit := condition101
  have _h261 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact217 Shared02.fact197 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact109 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact110 : ¬(PreconnectedSpace (sp5)) :=
  have _h267 : Nonempty Unit := condition101
  have _h268 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact111 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic103 _ _ _ Shared02.fact218 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact112 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic82 _ _ _ fact110 fact111 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact113 : ¬(DiscreteTopology (sp5)) :=
  propLogic103 _ _ _ Shared02.fact206 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact114 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact110 fact113 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact115 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h278 : Nonempty Unit := condition101
  have _h279 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic166 _ _ _ _ Shared00.fact198 Shared02.fact211 Shared02.fact209 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact116 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic103 _ _ _ Shared02.fact214 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact117 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h284 : Nonempty Unit := condition101
  have _h285 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic99 _ _ _ _ Shared00.fact198 Shared00.fact205 Shared02.fact211 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact118 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact119 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h290 : Nonempty Unit := condition101
  have _h291 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact211 Shared02.fact202 Shared00.fact217 Shared02.fact197 Shared02.fact203 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact121 : T1Space (sp5) :=
  propLogic97 _ _ _ Shared00.fact215 Shared02.fact207 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact122 : T2Space (sp5) :=
  propLogic97 _ _ _ Shared00.fact214 Shared02.fact193 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact123 : CompactSpace (sp5) :=
  propLogic97 _ _ _ Shared00.fact195 Shared02.fact192 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact124 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic97 _ _ _ Shared00.fact207 Shared02.fact213 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact125 : ¬(Finite (sp5)) :=
  propLogic103 _ _ _ Shared02.fact208 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact126 : T0Space (sp5) :=
  propLogic97 _ _ _ Shared00.fact213 Shared02.fact215 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ Shared02.fact205 Shared02.fact201 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic146 _ _ _ _ Shared02.fact191 Shared02.fact215 Shared02.fact206 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact130 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic6 _ _ _ _ Shared02.fact192 Shared02.fact213 Shared02.fact206 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact131 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic146 _ _ _ _ Shared02.fact191 Shared02.fact215 Shared02.fact206 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact132 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic41 _ _ _ Shared02.fact212 Shared02.fact210 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition133 : Nonempty TopologyByExample.FourPointCrown := by
  have h320 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition134 : Nonempty TopologyByExample.SierpinskiCube := by
  have h322 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h322
private theorem fact135 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  have _h321 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h323 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic88 _ _ _ Shared01.fact166 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact136 : Finite (sp2) :=
  propLogic38 _ _ _ Shared01.fact149 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact137 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp2)))
private theorem fact138 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact139 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  have _h332 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h333 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic78 _ _ _ Shared03.fact254 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact140 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact137 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact141 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact167 fact32 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact142 : TopologyByExample.AnticompactSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ Shared01.fact149 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.FourPointCrown)))
private theorem fact143 : TopologyByExample.AnticompactSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared03.fact255 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact144 : TopologyByExample.AnticompactSpace (sp2) :=
  propLogic38 _ _ _ fact142 fact143 (fun _ _ ↦ «conditional_rule.product-anticompact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact145 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic7 _ _ _ fact141 fact144 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact146 : ¬(DiscreteTopology (sp2)) :=
  have _h349 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic72 _ _ Shared01.fact162 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact147 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic21 _ _ _ fact141 fact146 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp2)))
private theorem fact148 : T0Space (sp2) :=
  propLogic38 _ _ _ Shared01.fact152 Shared03.fact258 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact149 : ¬(T1Space (sp2)) :=
  have _h356 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h357 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact148 fact149 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact151 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact152 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact147 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact153 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact163 fact37 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact154 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic12 _ _ _ fact141 fact146 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp2)))
private theorem fact155 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  have _h369 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h370 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic88 _ _ _ Shared01.fact164 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact156 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact157 : Countable TopologyByExample.FourPointCrown :=
  propLogic1 _ _ Shared01.fact149 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact158 : Countable (sp2) :=
  propLogic38 _ _ _ fact157 Shared03.fact264 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact159 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic75 _ _ _ fact158 fact146 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp2)) (h2 := h2))
private theorem fact160 : ¬(CompletelyRegularSpace (sp2)) :=
  have _h382 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h383 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic81 _ _ _ Shared01.fact156 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact162 : ¬(T2Space (sp2)) :=
  have _h387 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h388 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic81 _ _ _ Shared01.fact160 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact163 : CompactSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact150 Shared03.fact256 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact164 : PreconnectedSpace (sp2) :=
  propLogic38 _ _ _ Shared01.fact157 Shared03.fact263 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact165 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h395 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h396 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic81 _ _ _ Shared01.fact161 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact166 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic100 _ _ _ Shared01.fact129 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h401 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h401
private theorem fact168 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h402 : Nontrivial TopologyByExample.SierpinskiCube := condition167
  have _h403 : Nonempty Bool := condition43
  propLogic163 _ _ _ _ _ Shared03.fact263 Shared01.fact80 fact29 Shared01.fact124 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact169 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h406 : Nontrivial TopologyByExample.SierpinskiCube := condition167
  have _h407 : Nonempty Bool := condition43
  propLogic163 _ _ _ _ _ Shared03.fact263 Shared01.fact80 fact30 Shared01.fact125 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact170 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic94 _ _ _ Shared03.fact254 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact171 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h412 : Nontrivial TopologyByExample.SierpinskiCube := condition167
  have _h413 : Nonempty Bool := condition43
  propLogic163 _ _ _ _ _ Shared03.fact263 Shared01.fact80 fact31 Shared01.fact132 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact172 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h416 : Nontrivial TopologyByExample.SierpinskiCube := condition167
  have _h417 : Nonempty Bool := condition43
  propLogic101 _ _ _ _ _ Shared03.fact263 Shared01.fact80 Shared03.fact257 Shared01.fact122 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h420 : Nontrivial TopologyByExample.SierpinskiCube := condition167
  have _h421 : Nonempty Bool := condition43
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact263 Shared01.fact80 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact174 : T0Space (sp3) :=
  propLogic97 _ _ _ Shared03.fact258 Shared01.fact41 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact175 : ¬(T1Space (sp3)) :=
  propLogic96 _ _ _ Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact174 fact175 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact177 : ¬(PreconnectedSpace (sp3)) :=
  have _h431 : Nonempty TopologyByExample.SierpinskiCube := condition134
  have _h432 : Nonempty Bool := condition43
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact178 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact179 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic82 _ _ _ fact177 fact178 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact180 : ¬(DiscreteTopology (sp3)) :=
  propLogic96 _ _ _ Shared03.fact266 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact181 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact177 fact180 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact182 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic39 _ _ _ fact37 Shared01.fact126 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact183 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic96 _ _ _ fact38 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact184 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h446 : Nontrivial TopologyByExample.SierpinskiCube := condition167
  have _h447 : Nonempty Bool := condition43
  propLogic86 _ _ _ _ Shared03.fact263 Shared01.fact80 Shared03.fact268 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact183 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic164 _ _ _ _ _ _ _ Shared03.fact269 Shared01.fact72 fact32 Shared03.fact266 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact187 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact262 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact188 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact189 : ¬(T2Space (sp3)) :=
  propLogic96 _ _ _ Shared03.fact270 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact190 : CompactSpace (sp3) :=
  propLogic97 _ _ _ Shared03.fact256 Shared01.fact47 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact191 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic96 _ _ _ fact41 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact192 : Finite (sp3) :=
  propLogic97 _ _ _ Shared03.fact255 Shared01.fact46 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact193 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact194 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h466 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h465 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact193 h466
  exact h465
private theorem fact195 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h468 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h467 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 h468
  exact h467
private theorem fact197 : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
private theorem fact198 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact199 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h470 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h469 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic11 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 fact198 h470
  exact h469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h474 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h473 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 h474
  exact h473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h475 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h472 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact200 h475
  exact h472
private theorem fact202 : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h478 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h477 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 h478
  exact h477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h479 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h476 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic214 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact199 fact202 fact203 h479
  exact h476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h480 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h471 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic51 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact201 fact204 h480
  exact h471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h482 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h481 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic12 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 fact193 h482
  exact h481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h484 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h483 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact206 h484
  exact h483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact208 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h486 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h485 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact200 h486
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h489 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h488 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) fact193 h489
  exact h488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h490 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h487 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic49 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 fact209 h490
  exact h487
private theorem fact211 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h493 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h492 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 h493
  exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h494 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h491 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic176 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 fact211 fact212 h494
  exact h491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact214 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h496 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h495 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic75 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 fact212 h496
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h498 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h497 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic49 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 fact195 h498
  exact h497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h500 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h499 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic51 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact202 fact212 h500
  exact h499
private theorem fact217 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h502 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h501 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic51 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact217 fact209 h502
  exact h501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h504 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h503 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic66 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact211 fact201 fact216 h504
  exact h503
private theorem fact220 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact221 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h507 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h506 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact220 h507
  exact h506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact222 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h508 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h505 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact221 h508
  exact h505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact223 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h510 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h509 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact218 h510
  exact h509
private theorem fact224 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact225 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact226 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact227 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact228 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact229 : ¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan) :=
  propLogic53 _ _ _ fact225 fact228 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact230 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic21 _ _ _ fact225 fact228 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact231 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact232 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact233 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact234 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact235 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic5 _ _ _ _ fact233 fact234 fact228 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact236 : R0Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact237 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact238 : T1Space TopologyByExample.SequentialFan :=
  propLogic37 _ _ _ fact236 fact237 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact239 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic5 _ _ _ _ fact234 fact238 fact228 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact240 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic14 _ _ _ _ fact233 fact234 fact228 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact241 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem fact242 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact243 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact244 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic7 _ _ _ fact233 fact243 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact245 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic25 _ _ _ fact244 fact226 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact246 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) :=
  propLogic35 _ _ _ _ _ fact234 fact233 fact241 fact245 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact247 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic21 _ _ _ fact234 fact247 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact249 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact250 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact251 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact252 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan) :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact253 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.SequentialFan)))
private theorem fact254 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact252 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact255 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic75 _ _ _ fact242 fact247 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem fact256 : ¬(Subsingleton TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan) :=
  propLogic41 _ _ _ fact253 fact256 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.SequentialFan)))
private theorem fact258 : T25Space TopologyByExample.SequentialFan :=
  propLogic34 _ _ _ fact237 fact233 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact259 : T2Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact260 : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic3 _ _ _ fact244 fact226 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact261 : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact262 : ¬(IndiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact263 : ¬(PreconnectedSpace TopologyByExample.SequentialFan) :=
  propLogic3 _ _ _ fact231 fact262 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact264 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h584 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h583 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic74 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 h584
  exact h583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h586 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h585 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact196 h586
  exact h585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h588 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h587 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic60 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact199 h588
  exact h587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h590 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h589 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic74 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact193 h590
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h592 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h591 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic74 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact205 h592
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h594 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h593 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic74 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 h594
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : TopologyByExample.HasIsolatedPoint (sp0) := by
  have h597 : (((TopologyByExample.HasIsolatedPoint (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp0))))
  have h596 : TopologyByExample.HasIsolatedPoint (sp0) := propLogic73 (TopologyByExample.HasIsolatedPoint (sp0)) h597
  exact h596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h601 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h600 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic53 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact200 fact212 h601
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h602 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h599 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic74 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact272 h602
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(DiscreteTopology (sp0)) := by
  have h603 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h598 : ¬(DiscreteTopology (sp0)) := propLogic2 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact273 h603
  exact h598
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h604 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.HasIsolatedPoint (sp0) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h595 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic25 (DiscreteTopology (sp0)) (TopologyByExample.HasIsolatedPoint (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact271 fact274 h604
  exact h595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : T0Space (sp0) := by
  have h607 : ((T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h606 : T0Space (sp0) := propLogic60 (T0Space (sp0)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact211 h607
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h611 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h610 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic1 (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact220 h611
  exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h612 : (((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-limit-point-compact» (X := X) : ((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s))))
  have h609 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic162 (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact277 h612
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h616 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h615 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h617 : (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h614 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic12 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact279 fact219 h617
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(CountablyCompactSpace (sp0)) := by
  have h618 : ((CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countably-compact» (X := X) : (CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h613 : ¬(CountablyCompactSpace (sp0)) := propLogic74 (CountablyCompactSpace (sp0)) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact280 h618
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(T1Space (sp0)) := by
  have h619 : (T1Space (sp0)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T1Space (sp0) := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace (sp0))
  have h608 : ¬(T1Space (sp0)) := propLogic25 (CountablyCompactSpace (sp0)) (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space (sp0)) fact278 fact281 h619
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h620 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h605 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic16 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact276 fact282 h620
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h622 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h621 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact283 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h625 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h624 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h625
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h631 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h630 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact220 h631
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h633 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h632 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact217 h633
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h634 : (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h629 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic201 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact211 fact286 fact287 fact272 h634
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h635 : (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X)) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h628 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic202 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact216 fact288 fact203 h635
  exact h628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := by
  have h636 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h627 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := propLogic137 (TopologyByExample.BiconnectedSpace (sp0)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact222 fact289 h636
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(Subsingleton (sp0)) := by
  have h637 : (Subsingleton (sp0)) → (TopologyByExample.BiconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp0))
  have h626 : ¬(Subsingleton (sp0)) := propLogic4 (TopologyByExample.BiconnectedSpace (sp0)) (Subsingleton (sp0)) fact290 h637
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h638 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h623 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact285 fact291 h638
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h640 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h639 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact208 h640
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : Countable (sp0) := by
  have h643 : ((Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h642 : Countable (sp0) := propLogic60 (Countable (sp0)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 h643
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : BaireSpace (sp0) := by
  have h645 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h644 : BaireSpace (sp0) := propLogic73 (BaireSpace (sp0)) h645
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : AlexandrovDiscrete (sp0) := by
  have h648 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.closed-extension-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h647 : AlexandrovDiscrete (sp0) := propLogic1 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) fact202 h648
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(Finite (sp0)) := by
  have h650 : ((Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h649 : ¬(Finite (sp0)) := propLogic74 (Finite (sp0)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact203 h650
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(R0Space (sp0)) := by
  have h651 : (TopologyByExample.CountableHomeomorphismGroup (sp0)) → (AlexandrovDiscrete (sp0)) → (R0Space (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup (sp0) := h1
    let : AlexandrovDiscrete (sp0) := h2
    let : R0Space (sp0) := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite (sp0))
  have h646 : ¬(R0Space (sp0)) := propLogic214 (AlexandrovDiscrete (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp0)) (Finite (sp0)) (R0Space (sp0)) fact267 fact296 fact297 h651
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h652 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (R0Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space (sp0))
  have h641 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic215 (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) (R0Space (sp0)) fact294 fact295 fact298 h652
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h654 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h653 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact299 h654
  exact h653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h656 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h655 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic75 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact294 fact274 h656
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h660 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h659 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic73 (TopologyByExample.PathPreconnectedSpace (sp0)) h660
  exact h659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h664 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h663 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact202 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h665 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h662 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic25 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact303 fact212 h665
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := by
  have h666 : (((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h661 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := propLogic72 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact304 h666
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(T2Space (sp0)) := by
  have h667 : (T2Space (sp0)) → (TopologyByExample.PathPreconnectedSpace (sp0)) → (TopologyByExample.ArcConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T2Space (sp0) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp0))
  have h658 : ¬(T2Space (sp0)) := propLogic25 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) (T2Space (sp0)) fact302 fact305 h667
  exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h668 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h657 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact276 fact306 h668
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(CompactSpace (sp0)) := by
  have h670 : ((CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h669 : ¬(CompactSpace (sp0)) := propLogic74 (CompactSpace (sp0)) (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact219 h670
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : PreconnectedSpace (sp0) := by
  have h672 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h671 : PreconnectedSpace (sp0) := propLogic1 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact302 h672
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h674 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h673 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic2 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact306 h674
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h676 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h675 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic74 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h678 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h677 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic74 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact196 h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h680 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h679 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic60 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact199 h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h682 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h681 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic74 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact193 h682
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h684 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h683 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic74 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact205 h684
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h686 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h685 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic74 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : CompactSpace (sp1) := by
  have h690 : (((CompactSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp1))))
  have h689 : CompactSpace (sp1) := propLogic73 (CompactSpace (sp1)) h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : T0Space (sp1) := by
  have h692 : ((T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h691 : T0Space (sp1) := propLogic60 (T0Space (sp1)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact211 h692
  exact h691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h696 : (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h695 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic41 (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact201 fact216 h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.DSpace (sp1)) := by
  have h697 : ((TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h694 : ¬(TopologyByExample.DSpace (sp1)) := propLogic74 (TopologyByExample.DSpace (sp1)) (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact319 h697
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(T1Space (sp1)) := by
  have h698 : (T1Space (sp1)) → (TopologyByExample.DSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp1))
  have h693 : ¬(T1Space (sp1)) := propLogic4 (TopologyByExample.DSpace (sp1)) (T1Space (sp1)) fact320 h698
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h699 : (CompactSpace (sp1)) → (T0Space (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T0Space (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp1))
  have h688 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic42 (CompactSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact317 fact318 fact321 h699
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h700 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h687 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact322 h700
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h702 : (T0Space (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp1))
  have h701 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic16 (TopologyByExample.BihomogeneousSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact318 fact321 h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h704 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h703 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact324 h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h707 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h706 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic73 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h707
  exact h706
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := by
  have h710 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h709 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := propLogic137 (TopologyByExample.BiconnectedSpace (sp1)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact222 fact289 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(Subsingleton (sp1)) := by
  have h711 : (Subsingleton (sp1)) → (TopologyByExample.BiconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp1))
  have h708 : ¬(Subsingleton (sp1)) := propLogic4 (TopologyByExample.BiconnectedSpace (sp1)) (Subsingleton (sp1)) fact327 h711
  exact h708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h712 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h705 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic65 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact326 fact328 h712
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h714 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h713 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic60 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact208 h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h716 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h715 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact322 h716
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : Countable (sp1) := by
  have h719 : ((Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h718 : Countable (sp1) := propLogic60 (Countable (sp1)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 h719
  exact h718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h722 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h721 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic74 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact272 h722
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(DiscreteTopology (sp1)) := by
  have h723 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h720 : ¬(DiscreteTopology (sp1)) := propLogic2 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact333 h723
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h724 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h717 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic75 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact332 fact334 h724
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : LocallyPathConnectedSpace (sp1) := by
  have h728 : ((LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h727 : LocallyPathConnectedSpace (sp1) := propLogic60 (LocallyPathConnectedSpace (sp1)) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact303 h728
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := by
  have h732 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum)
  have h731 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := propLogic1 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h733 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h730 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic65 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact337 fact212 h733
  exact h730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
  have h734 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1))))
  have h729 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := propLogic216 (TopologyByExample.ArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact338 h734
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(T2Space (sp1)) := by
  have h735 : (T2Space (sp1)) → (LocallyPathConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T2Space (sp1) := h1
    let : LocallyPathConnectedSpace (sp1) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (sp1))
  have h726 : ¬(T2Space (sp1)) := propLogic25 (TopologyByExample.LocallyArcConnectedSpace (sp1)) (LocallyPathConnectedSpace (sp1)) (T2Space (sp1)) fact336 fact339 h735
  exact h726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h736 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h725 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic16 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact318 fact340 h736
  exact h725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : PreconnectedSpace (sp1) := by
  have h738 : (((PreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp1))))
  have h737 : PreconnectedSpace (sp1) := propLogic73 (PreconnectedSpace (sp1)) h738
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h743 : (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h742 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact219 h743
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h744 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hereditarily-paracompact-hyperconnected-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h741 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic41 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact217 fact343 h744
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
  have h745 : (((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hereditarily-paracompact-reflection» (X := X) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h740 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := propLogic72 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact344 h745
  exact h740
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h746 : (TopologicalSpace.MetrizableSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := X) : TopologyByExample.HereditarilyParacompactSpace (sp1))
  have h739 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic4 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp1)) fact345 h746
  exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(Finite (sp1)) := by
  have h748 : ((Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h747 : ¬(Finite (sp1)) := propLogic74 (Finite (sp1)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact203 h748
  exact h747
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact11, fact25, fact14, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact11) (dec_true fact25) (dec_false fact14) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact27, realises9⟩
-- 01101100001010000011001: sierpinski-cube
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact28, fact29, fact30, Shared03.fact254, fact31, Shared03.fact257, fact33, fact34, fact35, fact36, fact37, fact38, Shared03.fact268, fact39, Shared03.fact267, fact40, Shared03.fact259, Shared03.fact270, Shared03.fact256, Shared03.fact263, fact41, Shared03.fact266, Shared03.fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact28) (dec_true fact29) (dec_true fact30) (dec_false Shared03.fact254) (dec_true fact31) (dec_true Shared03.fact257) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact37) (dec_false fact38) (dec_true Shared03.fact268) (dec_false fact39) (dec_false Shared03.fact267) (dec_false fact40) (dec_false Shared03.fact259) (dec_false Shared03.fact270) (dec_true Shared03.fact256) (dec_true Shared03.fact263) (dec_false fact41) (dec_false Shared03.fact266) (dec_true Shared03.fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, Shared03.fact258, realises38⟩
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact42, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact53, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact51, fact65, fact54, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact42) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact53) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_false fact51) (dec_true fact65) (dec_false fact54) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact67, realises44⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact68, fact69, fact70, fact71, fact72, fact73, fact75, fact79, fact80, fact81, fact85, fact86, fact87, fact88, fact92, fact93, fact78, fact94, fact83, fact98, fact99, fact100, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact75) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact92) (dec_false fact93) (dec_false fact78) (dec_false fact94) (dec_false fact83) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact76, realises48⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact112, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact110, fact124, fact113, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact102) (dec_true fact103) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_true fact123) (dec_false fact110) (dec_true fact124) (dec_false fact113) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact126, realises52⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared02.fact190, Shared02.fact204, Shared02.fact205, Shared02.fact191, Shared02.fact216, Shared02.fact194, fact127, fact128, fact129, fact130, Shared02.fact209, Shared02.fact214, Shared02.fact212, fact131, Shared02.fact203, fact132, Shared02.fact207, Shared02.fact193, Shared02.fact192, Shared02.fact197, Shared02.fact213, Shared02.fact206, Shared02.fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared02.fact190) (dec_true Shared02.fact204) (dec_true Shared02.fact205) (dec_true Shared02.fact191) (dec_true Shared02.fact216) (dec_true Shared02.fact194) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false Shared02.fact209) (dec_false Shared02.fact214) (dec_true Shared02.fact212) (dec_false fact131) (dec_false Shared02.fact203) (dec_false fact132) (dec_true Shared02.fact207) (dec_true Shared02.fact193) (dec_true Shared02.fact192) (dec_true Shared02.fact197) (dec_true Shared02.fact213) (dec_false Shared02.fact206) (dec_false Shared02.fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared02.fact215, realises53⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact135, fact137, fact138, fact139, fact140, fact145, fact147, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact159, fact161, fact149, fact162, fact163, fact164, fact165, fact146, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact135) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_true fact140) (dec_true fact145) (dec_false fact147) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact159) (dec_false fact161) (dec_false fact149) (dec_false fact162) (dec_true fact163) (dec_true fact164) (dec_false fact165) (dec_false fact146) (dec_true fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact148, realises65⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact176, fact179, fact181, fact182, fact183, fact184, fact185, fact186, fact188, fact175, fact189, fact190, fact177, fact191, fact180, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact166) (dec_true fact168) (dec_true fact169) (dec_false fact170) (dec_true fact171) (dec_true fact172) (dec_false fact173) (dec_false fact176) (dec_false fact179) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_false fact175) (dec_false fact189) (dec_true fact190) (dec_false fact177) (dec_false fact191) (dec_false fact180) (dec_true fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact174, realises66⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨fact194, fact196, fact199, fact193, fact205, fact195, fact200, fact206, fact207, fact198, fact208, fact201, fact210, fact213, fact214, fact215, fact216, fact218, fact219, fact222, fact223, fact212, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false fact194) (dec_false fact196) (dec_true fact199) (dec_false fact193) (dec_false fact205) (dec_false fact195) (dec_true fact200) (dec_false fact206) (dec_false fact207) (dec_true fact198) (dec_true fact208) (dec_true fact201) (dec_false fact210) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_true fact222) (dec_false fact223) (dec_false fact212) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, fact211, realises78⟩
-- 00000000001010001100000: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan)) ∧ (T1Space TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(PreconnectedSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan)) ∧ (¬(DiscreteTopology TopologyByExample.SequentialFan)) ∧ (¬(Finite TopologyByExample.SequentialFan)) := ⟨fact229, fact230, fact235, fact239, fact240, fact246, fact248, fact249, fact250, fact251, fact225, fact252, fact253, fact254, fact255, fact257, fact238, fact259, fact261, fact263, fact264, fact247, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (201728 : Nat).testBit i.val) :=
  Core.mk_realises 201728 (dec_false fact229) (dec_false fact230) (dec_false fact235) (dec_false fact239) (dec_false fact240) (dec_false fact246) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact225) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact257) (dec_true fact238) (dec_true fact259) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact247) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SequentialFan), inferInstance, fact237, realises102⟩
-- 00100000001010000001000: closed-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact265, fact266, fact267, fact268, fact269, fact270, fact275, fact283, fact284, fact292, fact293, fact299, fact285, fact300, fact301, fact307, fact282, fact306, fact308, fact309, fact310, fact274, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (529412 : Nat).testBit i.val) :=
  Core.mk_realises 529412 (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact275) (dec_false fact283) (dec_false fact284) (dec_false fact292) (dec_true fact293) (dec_false fact299) (dec_true fact285) (dec_false fact300) (dec_false fact301) (dec_false fact307) (dec_false fact282) (dec_false fact306) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact274) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529412 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact276, realises166⟩
-- 00100000001010000011000: open-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact311, fact312, fact313, fact314, fact315, fact316, fact323, fact324, fact325, fact329, fact330, fact322, fact326, fact331, fact335, fact341, fact321, fact340, fact317, fact342, fact346, fact334, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (791556 : Nat).testBit i.val) :=
  Core.mk_realises 791556 (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact329) (dec_true fact330) (dec_false fact322) (dec_true fact326) (dec_false fact331) (dec_false fact335) (dec_false fact341) (dec_false fact321) (dec_false fact340) (dec_true fact317) (dec_true fact342) (dec_false fact346) (dec_false fact334) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791556 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact318, realises167⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
