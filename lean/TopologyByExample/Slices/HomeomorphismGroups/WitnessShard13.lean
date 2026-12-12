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
  propLogic81 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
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
  propLogic98 _ _ _ _ _ Shared01.fact235 Shared01.fact156 Shared01.fact232 Shared01.fact131 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact235 Shared01.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp6)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp6)) :=
  propLogic86 _ _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic108 _ _ _ _ Shared01.fact235 Shared01.fact156 Shared01.fact247 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic100 _ _ _ _ Shared01.fact235 Shared01.fact156 Shared01.fact250 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact240 Shared01.fact149 Shared01.fact235 Shared01.fact156 Shared01.fact241 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact22 : T1Space (sp6) :=
  propLogic89 _ _ _ Shared01.fact245 Shared03.fact216 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp6) :=
  propLogic89 _ _ _ Shared01.fact231 Shared03.fact215 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic89 _ _ _ Shared01.fact251 Shared03.fact214 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp6)) :=
  propLogic84 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp6) :=
  propLogic89 _ _ _ Shared01.fact253 Shared03.fact212 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ Shared00.fact277 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact29 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared00.fact278 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact30 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic14 _ _ fact29 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact31 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact32 : TopologyByExample.ScatteredSpace TopologyByExample.SierpinskiCube :=
  propLogic28 _ _ _ Shared00.fact278 Shared00.fact281 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact33 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic8 _ _ _ fact32 Shared00.fact289 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact34 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ _ Shared00.fact281 Shared00.fact282 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact35 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact36 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic46 _ _ _ Shared00.fact291 Shared00.fact288 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact37 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ Shared00.fact278 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact38 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube) :=
  propLogic66 _ _ _ _ Shared00.fact279 Shared00.fact281 Shared00.fact282 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact39 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact38 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact40 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic2 _ _ _ Shared00.fact281 Shared00.fact293 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact41 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube) :=
  propLogic13 _ _ Shared00.fact293 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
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
  propLogic193 _ _ _ _ _ Shared03.fact35 Shared02.fact61 Shared01.fact242 Shared01.fact249 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h104 : Nonempty Bool := condition43
  have _h105 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact62 Shared01.fact243 Shared01.fact249 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h108 : Nonempty Bool := condition43
  have _h109 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact49 Shared01.fact229 Shared01.fact249 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h112 : Nonempty Bool := condition43
  have _h113 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic194 _ _ _ _ _ Shared03.fact35 Shared02.fact79 Shared01.fact254 Shared01.fact249 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact48 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h116 : Nonempty Bool := condition43
  have _h117 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact56 Shared01.fact232 Shared01.fact249 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h120 : Nonempty Bool := condition43
  have _h121 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared01.fact235 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact49 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact51 : ¬(PreconnectedSpace (sp4)) :=
  have _h127 : Nonempty Bool := condition43
  have _h128 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic84 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact51 fact52 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact54 : ¬(DiscreteTopology (sp4)) :=
  propLogic84 _ _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact51 fact54 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact56 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h138 : Nonempty Bool := condition43
  have _h139 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic168 _ _ _ _ Shared03.fact35 Shared01.fact249 Shared01.fact247 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic84 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h144 : Nonempty Bool := condition43
  have _h145 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic97 _ _ _ _ Shared03.fact35 Shared01.fact250 Shared01.fact249 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact60 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h150 : Nonempty Bool := condition43
  have _h151 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic195 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact74 Shared01.fact240 Shared03.fact76 Shared01.fact235 Shared01.fact241 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact62 : T1Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact72 Shared01.fact245 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact63 : T2Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact71 Shared01.fact231 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact64 : CompactSpace (sp4) :=
  propLogic89 _ _ _ Shared03.fact43 Shared01.fact230 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact65 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic89 _ _ _ Shared03.fact62 Shared01.fact251 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact66 : ¬(Finite (sp4)) :=
  propLogic84 _ _ _ Shared01.fact246 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact67 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact37 Shared01.fact253 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact68 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact69 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact70 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact71 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact72 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact73 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ fact68 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact74 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h179 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h179
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h179
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact75 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic45 _ _ _ fact68 fact74 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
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
  propLogic217 _ _ _ _ fact77 fact68 fact74 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ _ fact76 fact78 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact79 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact75 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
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
  propLogic13 _ _ fact82 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact84 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact85 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic42 _ _ _ fact69 fact84 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact86 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic45 _ _ _ fact68 fact74 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact87 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic44 _ _ _ fact68 fact74 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact88 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact86 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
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
  propLogic36 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic62 _ _ _ fact91 fact86 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic45 _ _ _ fact87 fact74 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact94 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact95 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact96 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact97 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ fact96 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact98 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic14 _ _ fact97 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic13 _ _ fact94 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact100 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic45 _ _ _ fact87 fact74 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nonempty Unit := by
  have h235 : Nonempty Unit := inferInstance
  exact h235
private theorem fact102 : TopologyByExample.RigidSpace (sp5) :=
  have _h236 : Nonempty Unit := condition101
  have _h237 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic188 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared01.fact235 Shared00.fact157 Shared01.fact228 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact103 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h240 : Nonempty Unit := condition101
  have _h241 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic189 _ _ _ _ _ Shared00.fact164 Shared00.fact169 Shared01.fact242 Shared01.fact249 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h244 : Nonempty Unit := condition101
  have _h245 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact166 Shared01.fact243 Shared01.fact249 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact105 : TopologyByExample.AbelianHomeomorphismGroup (sp5) :=
  have _h248 : Nonempty Unit := condition101
  have _h249 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact158 Shared01.fact229 Shared01.fact249 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact106 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h252 : Nonempty Unit := condition101
  have _h253 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic190 _ _ _ _ _ Shared00.fact164 Shared00.fact182 Shared01.fact254 Shared01.fact249 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact107 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h256 : Nonempty Unit := condition101
  have _h257 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact162 Shared01.fact232 Shared01.fact249 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h260 : Nonempty Unit := condition101
  have _h261 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared01.fact235 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact109 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact108 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact110 : ¬(PreconnectedSpace (sp5)) :=
  have _h267 : Nonempty Unit := condition101
  have _h268 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact111 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic105 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact112 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact110 fact111 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact113 : ¬(DiscreteTopology (sp5)) :=
  propLogic105 _ _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact114 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact110 fact113 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact115 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h278 : Nonempty Unit := condition101
  have _h279 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic168 _ _ _ _ Shared00.fact164 Shared01.fact249 Shared01.fact247 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact116 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact117 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h284 : Nonempty Unit := condition101
  have _h285 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 Shared01.fact249 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact118 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact116 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact119 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h290 : Nonempty Unit := condition101
  have _h291 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact177 Shared01.fact240 Shared00.fact183 Shared01.fact235 Shared01.fact241 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact109 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact121 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact181 Shared01.fact245 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact122 : T2Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact180 Shared01.fact231 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact123 : CompactSpace (sp5) :=
  propLogic95 _ _ _ Shared00.fact161 Shared01.fact230 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact124 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic95 _ _ _ Shared00.fact173 Shared01.fact251 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact125 : ¬(Finite (sp5)) :=
  propLogic105 _ _ _ Shared01.fact246 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact126 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact179 Shared01.fact253 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact127 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ Shared01.fact243 Shared01.fact239 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact128 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic13 _ _ fact127 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic149 _ _ _ _ Shared01.fact229 Shared01.fact253 Shared01.fact244 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact130 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic72 _ _ _ _ Shared01.fact230 Shared01.fact251 Shared01.fact244 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact131 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic149 _ _ _ _ Shared01.fact229 Shared01.fact253 Shared01.fact244 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact132 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic45 _ _ _ Shared01.fact250 Shared01.fact248 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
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
  propLogic80 _ _ _ Shared03.fact178 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact136 : Finite (sp2) :=
  propLogic29 _ _ _ Shared03.fact161 Shared00.fact278 (fun _ _ ↦ «conditional_rule.product-finite.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact137 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (sp2)))
private theorem fact138 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic14 _ _ fact137 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact139 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  have _h332 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h333 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic81 _ _ _ Shared00.fact277 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact140 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact141 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic14 _ _ fact136 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact142 : TopologyByExample.ScatteredSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact179 fact32 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact143 : ¬(DiscreteTopology (sp2)) :=
  have _h343 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic25 _ _ Shared03.fact174 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact144 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic8 _ _ _ fact142 fact143 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp2)))
private theorem fact145 : T0Space (sp2) :=
  propLogic29 _ _ _ Shared03.fact164 Shared00.fact281 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact146 : ¬(T1Space (sp2)) :=
  have _h350 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h351 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic86 _ _ _ Shared03.fact165 («conditional_rule.product-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact145 fact146 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact148 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact147 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact149 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact150 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact175 fact37 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact151 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic34 _ _ _ fact142 fact143 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp2)))
private theorem fact152 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  have _h363 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h364 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic80 _ _ _ Shared03.fact176 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact153 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact154 : Countable TopologyByExample.FourPointCrown :=
  propLogic14 _ _ Shared03.fact161 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact155 : Countable (sp2) :=
  propLogic29 _ _ _ fact154 Shared00.fact287 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact156 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic49 _ _ _ fact155 fact143 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp2)) (h2 := h2))
private theorem fact157 : ¬(CompletelyRegularSpace (sp2)) :=
  have _h376 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h377 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic86 _ _ _ Shared03.fact168 («conditional_rule.product-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact158 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact157 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact159 : ¬(T2Space (sp2)) :=
  have _h381 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h382 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic86 _ _ _ Shared03.fact172 («conditional_rule.product-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact160 : CompactSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact162 Shared00.fact279 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact161 : PreconnectedSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact169 Shared00.fact286 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact162 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  have _h389 : Nonempty TopologyByExample.FourPointCrown := condition133
  have _h390 : Nonempty TopologyByExample.SierpinskiCube := condition134
  propLogic86 _ _ _ Shared03.fact173 («conditional_rule.product-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.SierpinskiCube)))
private theorem fact163 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic102 _ _ _ Shared02.fact71 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition164 : Nontrivial TopologyByExample.SierpinskiCube := by
  have h395 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h395
private theorem fact165 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h396 : Nontrivial TopologyByExample.SierpinskiCube := condition164
  have _h397 : Nonempty Bool := condition43
  propLogic166 _ _ _ _ _ Shared00.fact286 Shared03.fact76 fact29 Shared02.fact61 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact166 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h400 : Nontrivial TopologyByExample.SierpinskiCube := condition164
  have _h401 : Nonempty Bool := condition43
  propLogic166 _ _ _ _ _ Shared00.fact286 Shared03.fact76 fact30 Shared02.fact62 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact167 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic92 _ _ _ Shared00.fact277 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact168 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h406 : Nontrivial TopologyByExample.SierpinskiCube := condition164
  have _h407 : Nonempty Bool := condition43
  propLogic166 _ _ _ _ _ Shared00.fact286 Shared03.fact76 fact31 Shared02.fact79 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact169 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h410 : Nontrivial TopologyByExample.SierpinskiCube := condition164
  have _h411 : Nonempty Bool := condition43
  propLogic103 _ _ _ _ _ Shared00.fact286 Shared03.fact76 Shared00.fact280 Shared02.fact56 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact170 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h414 : Nontrivial TopologyByExample.SierpinskiCube := condition164
  have _h415 : Nonempty Bool := condition43
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact286 Shared03.fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact171 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared00.fact281 Shared03.fact37 («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact172 : ¬(T1Space (sp3)) :=
  propLogic94 _ _ _ Shared00.fact282 («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact173 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact174 : ¬(PreconnectedSpace (sp3)) :=
  have _h425 : Nonempty TopologyByExample.SierpinskiCube := condition134
  have _h426 : Nonempty Bool := condition43
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact175 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact294 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact176 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact174 fact175 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact177 : ¬(DiscreteTopology (sp3)) :=
  propLogic94 _ _ _ Shared00.fact289 («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact178 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact174 fact177 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact179 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic38 _ _ _ fact37 Shared02.fact64 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact180 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic94 _ _ _ fact38 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact181 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h440 : Nontrivial TopologyByExample.SierpinskiCube := condition164
  have _h441 : Nonempty Bool := condition43
  propLogic100 _ _ _ _ Shared00.fact286 Shared03.fact76 Shared00.fact291 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact182 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact180 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact183 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic167 _ _ _ _ _ _ _ Shared00.fact292 Shared03.fact68 fact32 Shared00.fact289 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact184 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic94 _ _ _ Shared00.fact285 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact185 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact184 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact186 : ¬(T2Space (sp3)) :=
  propLogic94 _ _ _ Shared00.fact293 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact187 : CompactSpace (sp3) :=
  propLogic95 _ _ _ Shared00.fact279 Shared03.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic94 _ _ _ fact41 («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact189 : Finite (sp3) :=
  propLogic95 _ _ _ Shared00.fact278 Shared03.fact42 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact190 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact191 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h460 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h459 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact190 h460
  exact h459
private theorem fact192 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact193 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h462 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h461 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact192 h462
  exact h461
private theorem fact194 : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
private theorem fact195 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact196 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h464 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h463 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic28 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 fact195 h464
  exact h463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact197 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h468 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h467 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic14 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 h468
  exact h467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact198 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h469 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h466 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 h469
  exact h466
private theorem fact199 : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact200 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h472 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h471 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact192 h472
  exact h471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact201 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h473 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h470 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic218 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact196 fact199 fact200 h473
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact202 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h474 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h465 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic60 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 fact201 h474
  exact h465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact203 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h476 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h475 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic34 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 fact190 h476
  exact h475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact204 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h478 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h477 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact203 h478
  exact h477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact205 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h480 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h479 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic14 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 h480
  exact h479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact206 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h483 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h482 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) fact190 h483
  exact h482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact207 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h484 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h481 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic62 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 fact206 h484
  exact h481
private theorem fact208 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact209 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h487 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h486 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact192 h487
  exact h486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact210 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h488 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h485 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic179 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 fact208 fact209 h488
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact211 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h490 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h489 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic49 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 fact209 h490
  exact h489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact212 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h492 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h491 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic62 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact195 fact192 h492
  exact h491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact213 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h494 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h493 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic60 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact199 fact209 h494
  exact h493
private theorem fact214 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact215 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h496 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h495 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic60 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact214 fact206 h496
  exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact216 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h498 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h497 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic61 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact208 fact198 fact213 h498
  exact h497
private theorem fact217 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact218 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h501 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h500 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic14 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact217 h501
  exact h500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact219 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h502 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h499 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic14 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact218 h502
  exact h499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact220 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h504 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h503 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic13 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact215 h504
  exact h503
private theorem fact221 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact222 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact223 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact224 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact225 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact226 : ¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan) :=
  propLogic42 _ _ _ fact222 fact225 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact227 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic8 _ _ _ fact222 fact225 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact228 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact229 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic14 _ _ fact228 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact230 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact231 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact232 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic24 _ _ _ _ fact230 fact231 fact225 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact233 : R0Space TopologyByExample.SequentialFan :=
  propLogic14 _ _ fact230 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact234 : T0Space TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact235 : T1Space TopologyByExample.SequentialFan :=
  propLogic36 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact236 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic24 _ _ _ _ fact231 fact235 fact225 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact237 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic35 _ _ _ _ fact230 fact231 fact225 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact238 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem fact239 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact240 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact241 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic19 _ _ _ fact230 fact240 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact242 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic12 _ _ _ fact241 fact223 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact243 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) :=
  propLogic37 _ _ _ _ _ fact231 fact230 fact238 fact242 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact244 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic69 _ _ fact221 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic8 _ _ _ fact231 fact244 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact246 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic13 _ _ fact245 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact247 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ fact246 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact248 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact249 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan) :=
  propLogic69 _ _ fact221 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact250 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.SequentialFan)))
private theorem fact251 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ fact249 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact252 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic49 _ _ _ fact239 fact244 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem fact253 : ¬(Subsingleton TopologyByExample.SequentialFan) :=
  propLogic7 _ _ fact244 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact254 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan) :=
  propLogic45 _ _ _ fact250 fact253 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.SequentialFan)))
private theorem fact255 : T25Space TopologyByExample.SequentialFan :=
  propLogic48 _ _ _ fact234 fact230 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact256 : T2Space TopologyByExample.SequentialFan :=
  propLogic14 _ _ fact255 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact257 : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic53 _ _ _ fact241 fact223 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact258 : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogic13 _ _ fact257 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact259 : ¬(IndiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact260 : ¬(PreconnectedSpace TopologyByExample.SequentialFan) :=
  propLogic53 _ _ _ fact228 fact259 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact261 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact262 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h578 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h577 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic31 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact191 h578
  exact h577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact263 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h580 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h579 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact193 h580
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact264 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h582 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h581 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic33 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact196 h582
  exact h581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact265 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h584 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h583 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic31 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact190 h584
  exact h583
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact266 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h586 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h585 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic31 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact202 h586
  exact h585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact267 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h588 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h587 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic31 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact192 h588
  exact h587
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact268 : TopologyByExample.HasIsolatedPoint (sp0) := by
  have h591 : (((TopologyByExample.HasIsolatedPoint (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp0))))
  have h590 : TopologyByExample.HasIsolatedPoint (sp0) := propLogic26 (TopologyByExample.HasIsolatedPoint (sp0)) h591
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact269 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h595 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h594 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic42 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact197 fact209 h595
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact270 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h596 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h593 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic31 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact269 h596
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact271 : ¬(DiscreteTopology (sp0)) := by
  have h597 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h592 : ¬(DiscreteTopology (sp0)) := propLogic13 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact270 h597
  exact h592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact272 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h598 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.HasIsolatedPoint (sp0) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h589 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic12 (DiscreteTopology (sp0)) (TopologyByExample.HasIsolatedPoint (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact268 fact271 h598
  exact h589
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact273 : T0Space (sp0) := by
  have h601 : ((T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h600 : T0Space (sp0) := propLogic33 (T0Space (sp0)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact208 h601
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h605 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h604 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic14 (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact217 h605
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h606 : (((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-limit-point-compact» (X := X) : ((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s))))
  have h603 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic165 (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact274 h606
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h610 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h609 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 h610
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h611 : (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h608 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic34 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact276 fact216 h611
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(CountablyCompactSpace (sp0)) := by
  have h612 : ((CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countably-compact» (X := X) : (CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h607 : ¬(CountablyCompactSpace (sp0)) := propLogic31 (CountablyCompactSpace (sp0)) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact277 h612
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(T1Space (sp0)) := by
  have h613 : (T1Space (sp0)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T1Space (sp0) := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace (sp0))
  have h602 : ¬(T1Space (sp0)) := propLogic12 (CountablyCompactSpace (sp0)) (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space (sp0)) fact275 fact278 h613
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h614 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h599 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact273 fact279 h614
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h616 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h615 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact280 h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h619 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h618 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h619
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h625 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h624 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic14 (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact217 h625
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h627 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h626 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact214 h627
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h628 : (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h623 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic202 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact208 fact283 fact284 fact269 h628
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h629 : (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X)) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h622 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic203 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact213 fact285 fact200 h629
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := by
  have h630 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h621 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := propLogic144 (TopologyByExample.BiconnectedSpace (sp0)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact219 fact286 h630
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(Subsingleton (sp0)) := by
  have h631 : (Subsingleton (sp0)) → (TopologyByExample.BiconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp0))
  have h620 : ¬(Subsingleton (sp0)) := propLogic7 (TopologyByExample.BiconnectedSpace (sp0)) (Subsingleton (sp0)) fact287 h631
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h632 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h617 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact282 fact288 h632
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h634 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h633 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact205 h634
  exact h633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : Countable (sp0) := by
  have h637 : ((Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h636 : Countable (sp0) := propLogic33 (Countable (sp0)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 h637
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : BaireSpace (sp0) := by
  have h639 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h638 : BaireSpace (sp0) := propLogic26 (BaireSpace (sp0)) h639
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : AlexandrovDiscrete (sp0) := by
  have h642 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.closed-extension-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h641 : AlexandrovDiscrete (sp0) := propLogic14 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) fact199 h642
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : ¬(Finite (sp0)) := by
  have h644 : ((Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h643 : ¬(Finite (sp0)) := propLogic31 (Finite (sp0)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact200 h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(R0Space (sp0)) := by
  have h645 : (TopologyByExample.CountableHomeomorphismGroup (sp0)) → (AlexandrovDiscrete (sp0)) → (R0Space (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup (sp0) := h1
    let : AlexandrovDiscrete (sp0) := h2
    let : R0Space (sp0) := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite (sp0))
  have h640 : ¬(R0Space (sp0)) := propLogic218 (AlexandrovDiscrete (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp0)) (Finite (sp0)) (R0Space (sp0)) fact264 fact293 fact294 h645
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h646 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (R0Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space (sp0))
  have h635 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic219 (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) (R0Space (sp0)) fact291 fact292 fact295 h646
  exact h635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h648 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h647 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact296 h648
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h650 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h649 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic49 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact291 fact271 h650
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h654 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h653 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic26 (TopologyByExample.PathPreconnectedSpace (sp0)) h654
  exact h653
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h658 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h657 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic1 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact199 h658
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h659 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h656 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic12 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact300 fact209 h659
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := by
  have h660 : (((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h655 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := propLogic25 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact301 h660
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(T2Space (sp0)) := by
  have h661 : (T2Space (sp0)) → (TopologyByExample.PathPreconnectedSpace (sp0)) → (TopologyByExample.ArcConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T2Space (sp0) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp0))
  have h652 : ¬(T2Space (sp0)) := propLogic12 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) (T2Space (sp0)) fact299 fact302 h661
  exact h652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h662 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h651 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact273 fact303 h662
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(CompactSpace (sp0)) := by
  have h664 : ((CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h663 : ¬(CompactSpace (sp0)) := propLogic31 (CompactSpace (sp0)) (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact216 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : PreconnectedSpace (sp0) := by
  have h666 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h665 : PreconnectedSpace (sp0) := propLogic14 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact299 h666
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h668 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h667 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic13 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact303 h668
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h670 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h669 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic31 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact191 h670
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h672 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h671 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic31 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact193 h672
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h674 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h673 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic33 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact196 h674
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h676 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h675 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic31 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact190 h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h678 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h677 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic31 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact202 h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h680 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h679 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic31 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact192 h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : CompactSpace (sp1) := by
  have h684 : (((CompactSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp1))))
  have h683 : CompactSpace (sp1) := propLogic26 (CompactSpace (sp1)) h684
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : T0Space (sp1) := by
  have h686 : ((T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h685 : T0Space (sp1) := propLogic33 (T0Space (sp1)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact208 h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h690 : (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h689 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic45 (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact198 fact213 h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(TopologyByExample.DSpace (sp1)) := by
  have h691 : ((TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h688 : ¬(TopologyByExample.DSpace (sp1)) := propLogic31 (TopologyByExample.DSpace (sp1)) (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact316 h691
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : ¬(T1Space (sp1)) := by
  have h692 : (T1Space (sp1)) → (TopologyByExample.DSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp1))
  have h687 : ¬(T1Space (sp1)) := propLogic7 (TopologyByExample.DSpace (sp1)) (T1Space (sp1)) fact317 h692
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h693 : (CompactSpace (sp1)) → (T0Space (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T0Space (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp1))
  have h682 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic66 (CompactSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact314 fact315 fact318 h693
  exact h682
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h694 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h681 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic13 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact319 h694
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h696 : (T0Space (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp1))
  have h695 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact315 fact318 h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h698 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h697 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact321 h698
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h701 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h700 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic26 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h701
  exact h700
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := by
  have h704 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h703 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := propLogic144 (TopologyByExample.BiconnectedSpace (sp1)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact219 fact286 h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(Subsingleton (sp1)) := by
  have h705 : (Subsingleton (sp1)) → (TopologyByExample.BiconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp1))
  have h702 : ¬(Subsingleton (sp1)) := propLogic7 (TopologyByExample.BiconnectedSpace (sp1)) (Subsingleton (sp1)) fact324 h705
  exact h702
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h706 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h699 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic46 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact323 fact325 h706
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h708 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h707 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic33 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact205 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h710 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h709 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic7 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact319 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : Countable (sp1) := by
  have h713 : ((Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h712 : Countable (sp1) := propLogic33 (Countable (sp1)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 h713
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h716 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h715 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic31 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact269 h716
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(DiscreteTopology (sp1)) := by
  have h717 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h714 : ¬(DiscreteTopology (sp1)) := propLogic13 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact330 h717
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h718 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h711 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic49 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact329 fact331 h718
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : LocallyPathConnectedSpace (sp1) := by
  have h722 : ((LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h721 : LocallyPathConnectedSpace (sp1) := propLogic33 (LocallyPathConnectedSpace (sp1)) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact300 h722
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := by
  have h726 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum)
  have h725 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := propLogic14 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact194 h726
  exact h725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h727 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h724 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic46 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact334 fact209 h727
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
  have h728 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1))))
  have h723 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := propLogic220 (TopologyByExample.ArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact335 h728
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(T2Space (sp1)) := by
  have h729 : (T2Space (sp1)) → (LocallyPathConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T2Space (sp1) := h1
    let : LocallyPathConnectedSpace (sp1) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (sp1))
  have h720 : ¬(T2Space (sp1)) := propLogic12 (TopologyByExample.LocallyArcConnectedSpace (sp1)) (LocallyPathConnectedSpace (sp1)) (T2Space (sp1)) fact333 fact336 h729
  exact h720
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h730 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h719 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic2 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact315 fact337 h730
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : PreconnectedSpace (sp1) := by
  have h732 : (((PreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp1))))
  have h731 : PreconnectedSpace (sp1) := propLogic26 (PreconnectedSpace (sp1)) h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h737 : (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h736 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic7 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact216 h737
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h738 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hereditarily-paracompact-hyperconnected-implies-noetherian» (X := X) : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h735 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic45 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact214 fact340 h738
  exact h735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
  have h739 : (((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hereditarily-paracompact-reflection» (X := X) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h734 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := propLogic25 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact341 h739
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h740 : (TopologicalSpace.MetrizableSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := X) : TopologyByExample.HereditarilyParacompactSpace (sp1))
  have h733 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic7 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp1)) fact342 h740
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(Finite (sp1)) := by
  have h742 : ((Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h741 : ¬(Finite (sp1)) := propLogic31 (Finite (sp1)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact200 h742
  exact h741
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
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact28, fact29, fact30, Shared00.fact277, fact31, Shared00.fact280, fact33, fact34, fact35, fact36, fact37, fact38, Shared00.fact291, fact39, Shared00.fact290, fact40, Shared00.fact282, Shared00.fact293, Shared00.fact279, Shared00.fact286, fact41, Shared00.fact289, Shared00.fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact28) (dec_true fact29) (dec_true fact30) (dec_false Shared00.fact277) (dec_true fact31) (dec_true Shared00.fact280) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact37) (dec_false fact38) (dec_true Shared00.fact291) (dec_false fact39) (dec_false Shared00.fact290) (dec_false fact40) (dec_false Shared00.fact282) (dec_false Shared00.fact293) (dec_true Shared00.fact279) (dec_true Shared00.fact286) (dec_false fact41) (dec_false Shared00.fact289) (dec_true Shared00.fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, Shared00.fact281, realises38⟩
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
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared01.fact228, Shared01.fact242, Shared01.fact243, Shared01.fact229, Shared01.fact254, Shared01.fact232, fact127, fact128, fact129, fact130, Shared01.fact247, Shared01.fact252, Shared01.fact250, fact131, Shared01.fact241, fact132, Shared01.fact245, Shared01.fact231, Shared01.fact230, Shared01.fact235, Shared01.fact251, Shared01.fact244, Shared01.fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared01.fact228) (dec_true Shared01.fact242) (dec_true Shared01.fact243) (dec_true Shared01.fact229) (dec_true Shared01.fact254) (dec_true Shared01.fact232) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false Shared01.fact247) (dec_false Shared01.fact252) (dec_true Shared01.fact250) (dec_false fact131) (dec_false Shared01.fact241) (dec_false fact132) (dec_true Shared01.fact245) (dec_true Shared01.fact231) (dec_true Shared01.fact230) (dec_true Shared01.fact235) (dec_true Shared01.fact251) (dec_false Shared01.fact244) (dec_false Shared01.fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared01.fact253, realises53⟩
-- 01101100001000000011001: product(four-point-crown, sierpinski-cube)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (PreconnectedSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)))) ∧ (Finite ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube))) := ⟨fact135, fact137, fact138, fact139, fact140, fact141, fact144, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact156, fact158, fact146, fact159, fact160, fact161, fact162, fact143, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)) = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  Core.mk_realises 4981814 (dec_false fact135) (dec_true fact137) (dec_true fact138) (dec_false fact139) (dec_true fact140) (dec_true fact141) (dec_false fact144) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact156) (dec_false fact158) (dec_false fact146) (dec_false fact159) (dec_true fact160) (dec_true fact161) (dec_false fact162) (dec_false fact143) (dec_true fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981814 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) × (TopologyByExample.SierpinskiCube)), inferInstance, fact145, realises65⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨fact163, fact165, fact166, fact167, fact168, fact169, fact170, fact173, fact176, fact178, fact179, fact180, fact181, fact182, fact183, fact185, fact172, fact186, fact187, fact174, fact188, fact177, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false fact163) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_true fact168) (dec_true fact169) (dec_false fact170) (dec_false fact173) (dec_false fact176) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact185) (dec_false fact172) (dec_false fact186) (dec_true fact187) (dec_false fact174) (dec_false fact188) (dec_false fact177) (dec_true fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, fact171, realises66⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨fact191, fact193, fact196, fact190, fact202, fact192, fact197, fact203, fact204, fact195, fact205, fact198, fact207, fact210, fact211, fact212, fact213, fact215, fact216, fact219, fact220, fact209, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false fact191) (dec_false fact193) (dec_true fact196) (dec_false fact190) (dec_false fact202) (dec_false fact192) (dec_true fact197) (dec_false fact203) (dec_false fact204) (dec_true fact195) (dec_true fact205) (dec_true fact198) (dec_false fact207) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_true fact219) (dec_false fact220) (dec_false fact209) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, fact208, realises78⟩
-- 00000000001010001100000: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan)) ∧ (T1Space TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(PreconnectedSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan)) ∧ (¬(DiscreteTopology TopologyByExample.SequentialFan)) ∧ (¬(Finite TopologyByExample.SequentialFan)) := ⟨fact226, fact227, fact232, fact236, fact237, fact243, fact245, fact246, fact247, fact248, fact222, fact249, fact250, fact251, fact252, fact254, fact235, fact256, fact258, fact260, fact261, fact244, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (201728 : Nat).testBit i.val) :=
  Core.mk_realises 201728 (dec_false fact226) (dec_false fact227) (dec_false fact232) (dec_false fact236) (dec_false fact237) (dec_false fact243) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact222) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact254) (dec_true fact235) (dec_true fact256) (dec_false fact258) (dec_false fact260) (dec_false fact261) (dec_false fact244) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SequentialFan), inferInstance, fact234, realises89⟩
-- 00100000001010000001000: closed-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact272, fact280, fact281, fact289, fact290, fact296, fact282, fact297, fact298, fact304, fact279, fact303, fact305, fact306, fact307, fact271, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (529412 : Nat).testBit i.val) :=
  Core.mk_realises 529412 (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact272) (dec_false fact280) (dec_false fact281) (dec_false fact289) (dec_true fact290) (dec_false fact296) (dec_true fact282) (dec_false fact297) (dec_false fact298) (dec_false fact304) (dec_false fact279) (dec_false fact303) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact271) (dec_false fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529412 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact273, realises98⟩
-- 00100000001010000011000: open-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact308, fact309, fact310, fact311, fact312, fact313, fact320, fact321, fact322, fact326, fact327, fact319, fact323, fact328, fact332, fact338, fact318, fact337, fact314, fact339, fact343, fact331, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (791556 : Nat).testBit i.val) :=
  Core.mk_realises 791556 (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact326) (dec_true fact327) (dec_false fact319) (dec_true fact323) (dec_false fact328) (dec_false fact332) (dec_false fact338) (dec_false fact318) (dec_false fact337) (dec_true fact314) (dec_true fact339) (dec_false fact343) (dec_false fact331) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791556 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact315, realises104⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
