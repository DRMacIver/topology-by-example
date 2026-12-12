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
public import TopologyByExample.Spaces.CantorSet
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
public import TopologyByExample.Spaces.SuslinCantorCone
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
private noncomputable abbrev sp2 := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private noncomputable abbrev sp3 := (Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp4 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp5 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp6 := (Unit) ⊕ (Topology.WithUpper ℝ)
private noncomputable abbrev sp7 := (ℕ) ⊕ (Topology.WithUpper ℝ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic34 _ _ _ Shared03.fact112 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared03.fact104 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared03.fact102 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared03.fact92 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic34 _ _ _ Shared03.fact119 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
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
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h16 : Nonempty ℕ := condition6
  propLogic36 _ _ _ _ _ Shared03.fact249 Shared03.fact122 Shared03.fact246 Shared03.fact96 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 Shared03.fact122 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp5)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic91 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp5)) :=
  propLogic91 _ _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic93 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic38 _ _ _ _ Shared03.fact249 Shared03.fact122 Shared03.fact261 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic91 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic94 _ _ _ _ Shared03.fact249 Shared03.fact122 Shared03.fact264 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact254 Shared03.fact115 Shared03.fact249 Shared03.fact122 Shared03.fact255 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact22 : T1Space (sp5) :=
  propLogic39 _ _ _ Shared03.fact259 Shared03.fact118 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp5) :=
  propLogic39 _ _ _ Shared03.fact245 Shared03.fact117 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic39 _ _ _ Shared03.fact265 Shared03.fact109 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp5)) :=
  propLogic37 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp5) :=
  propLogic39 _ _ _ Shared03.fact267 Shared03.fact116 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ Shared00.fact240 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact29 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ _ Shared00.fact261 Shared00.fact252 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact30 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic1 _ _ _ Shared00.fact244 Shared00.fact245 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact31 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic9 _ _ fact30 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact32 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic16 _ _ _ Shared00.fact257 Shared00.fact251 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube) :=
  propLogic1 _ _ _ Shared00.fact244 Shared00.fact258 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic95 _ _ _ Shared03.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition35 : Nonempty Bool := by
  have h83 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h83
  have h82 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h83
    exact (inferInstance))
  exact h82
private theorem fact36 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h84 : Nonempty Bool := condition35
  have _h85 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic196 _ _ _ _ _ Shared03.fact131 Shared03.fact137 Shared03.fact256 Shared03.fact263 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact37 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h88 : Nonempty Bool := condition35
  have _h89 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact138 Shared03.fact257 Shared03.fact263 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  have _h92 : Nonempty Bool := condition35
  have _h93 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact125 Shared03.fact243 Shared03.fact263 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h96 : Nonempty Bool := condition35
  have _h97 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic125 _ _ _ _ _ Shared03.fact131 Shared03.fact155 Shared03.fact269 Shared03.fact263 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact40 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h100 : Nonempty Bool := condition35
  have _h101 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact132 Shared03.fact246 Shared03.fact263 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h104 : Nonempty Bool := condition35
  have _h105 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact156 Shared03.fact249 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact43 : ¬(PreconnectedSpace (sp3)) :=
  have _h111 : Nonempty Bool := condition35
  have _h112 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact44 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact43 fact44 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact46 : ¬(DiscreteTopology (sp3)) :=
  propLogic37 _ _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic93 _ _ _ fact43 fact46 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact48 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h122 : Nonempty Bool := condition35
  have _h123 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic127 _ _ _ _ Shared03.fact131 Shared03.fact263 Shared03.fact261 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h128 : Nonempty Bool := condition35
  have _h129 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic108 _ _ _ _ Shared03.fact131 Shared03.fact264 Shared03.fact263 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact51 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h134 : Nonempty Bool := condition35
  have _h135 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic197 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact150 Shared03.fact254 Shared03.fact156 Shared03.fact249 Shared03.fact255 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact54 : T1Space (sp3) :=
  propLogic39 _ _ _ Shared03.fact154 Shared03.fact259 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : T2Space (sp3) :=
  propLogic39 _ _ _ Shared03.fact153 Shared03.fact245 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact56 : CompactSpace (sp3) :=
  propLogic39 _ _ _ Shared03.fact130 Shared03.fact244 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact57 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic39 _ _ _ Shared03.fact144 Shared03.fact265 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact58 : ¬(Finite (sp3)) :=
  propLogic37 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : T0Space (sp3) :=
  propLogic39 _ _ _ Shared03.fact152 Shared03.fact267 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact61 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact62 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact63 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact64 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact65 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact66 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h163 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h163
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h163
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact67 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic31 _ _ _ fact60 fact66 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact68 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact69 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h169 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h169
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h169
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact70 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic224 _ _ _ _ fact69 fact60 fact66 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact71 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ _ fact68 fact70 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact72 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact71 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact73 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact67 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact74 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h180 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h180
  have h181 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h180
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h181
  have h182 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h182
  have h183 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h183
  have h184 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h180
    let h_nonempty := h181
    let h_no_bot := h182
    let h_countable := h183
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h180
    let h_nonempty := h181
    let h_no_bot := h182
    let h_countable := h183
    let h_countable_coinitial := h184
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact75 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact76 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact75 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact77 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic28 _ _ _ fact61 fact76 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact78 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic31 _ _ _ fact60 fact66 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact79 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic30 _ _ _ fact60 fact66 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact80 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact78 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact81 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h197 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h197
  (by
    let X := ℕᵒᵈ
    let h_countable := h197
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact82 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h199 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h199
  have h200 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h199
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h199
    let h_countable_cofinal_below := h200
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem fact83 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic26 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact84 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic56 _ _ _ fact83 fact78 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact85 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic31 _ _ _ fact79 fact66 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact86 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact87 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact88 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact89 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact90 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact91 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact92 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic31 _ _ _ fact79 fact66 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty Unit := by
  have h219 : Nonempty Unit := inferInstance
  exact h219
private theorem fact94 : TopologyByExample.RigidSpace (sp4) :=
  have _h220 : Nonempty Unit := condition93
  have _h221 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic192 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact180 Shared03.fact249 Shared00.fact154 Shared03.fact242 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact95 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h224 : Nonempty Unit := condition93
  have _h225 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic193 _ _ _ _ _ Shared00.fact161 Shared00.fact166 Shared03.fact256 Shared03.fact263 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact96 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h228 : Nonempty Unit := condition93
  have _h229 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact163 Shared03.fact257 Shared03.fact263 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact97 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h232 : Nonempty Unit := condition93
  have _h233 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact155 Shared03.fact243 Shared03.fact263 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact98 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h236 : Nonempty Unit := condition93
  have _h237 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic194 _ _ _ _ _ Shared00.fact161 Shared00.fact179 Shared03.fact269 Shared03.fact263 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact99 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h240 : Nonempty Unit := condition93
  have _h241 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact159 Shared03.fact246 Shared03.fact263 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact100 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h244 : Nonempty Unit := condition93
  have _h245 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact180 Shared03.fact249 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact102 : ¬(PreconnectedSpace (sp4)) :=
  have _h251 : Nonempty Unit := condition93
  have _h252 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact103 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic112 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact102 fact103 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact105 : ¬(DiscreteTopology (sp4)) :=
  propLogic112 _ _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ fact102 fact105 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact107 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h262 : Nonempty Unit := condition93
  have _h263 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic127 _ _ _ _ Shared00.fact161 Shared03.fact263 Shared03.fact261 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic112 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact109 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h268 : Nonempty Unit := condition93
  have _h269 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 Shared03.fact263 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact110 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic112 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact111 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h274 : Nonempty Unit := condition93
  have _h275 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic179 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact174 Shared03.fact254 Shared00.fact180 Shared03.fact249 Shared03.fact255 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact112 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact101 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact113 : T1Space (sp4) :=
  propLogic104 _ _ _ Shared00.fact178 Shared03.fact259 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact114 : T2Space (sp4) :=
  propLogic104 _ _ _ Shared00.fact177 Shared03.fact245 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact115 : CompactSpace (sp4) :=
  propLogic104 _ _ _ Shared00.fact158 Shared03.fact244 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact116 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic104 _ _ _ Shared00.fact170 Shared03.fact265 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact117 : ¬(Finite (sp4)) :=
  propLogic112 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact118 : T0Space (sp4) :=
  propLogic104 _ _ _ Shared00.fact176 Shared03.fact267 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact119 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic20 _ _ _ Shared03.fact257 Shared03.fact253 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact120 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic88 _ _ _ _ Shared03.fact243 Shared03.fact267 Shared03.fact258 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact122 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic62 _ _ _ _ Shared03.fact244 Shared03.fact265 Shared03.fact258 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact123 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic31 _ _ _ Shared03.fact264 Shared03.fact262 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact124 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic34 _ _ _ Shared02.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact125 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic34 _ _ _ Shared02.fact130 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact126 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic34 _ _ _ Shared02.fact127 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact127 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic34 _ _ _ Shared02.fact111 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact128 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic34 _ _ _ Shared02.fact129 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty (ℕ → Bool) := by
  have h313 : Nonempty (ℕ → Bool) := inferInstance
  exact h313
private theorem fact130 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h312 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h314 : Nonempty (ℕ → Bool) := condition129
  propLogic36 _ _ _ _ _ Shared03.fact249 Shared02.fact153 Shared03.fact246 Shared02.fact118 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h317 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h318 : Nonempty (ℕ → Bool) := condition129
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 Shared02.fact153 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact132 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact133 : ¬(PreconnectedSpace (sp2)) :=
  have _h324 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h325 : Nonempty (ℕ → Bool) := condition129
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact134 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact135 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact133 fact134 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact136 : ¬(DiscreteTopology (sp2)) :=
  propLogic37 _ _ _ Shared02.fact110 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact137 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact133 fact136 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact138 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h335 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h336 : Nonempty (ℕ → Bool) := condition129
  propLogic38 _ _ _ _ Shared03.fact249 Shared02.fact153 Shared03.fact261 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact139 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact140 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h341 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h342 : Nonempty (ℕ → Bool) := condition129
  propLogic94 _ _ _ _ Shared03.fact249 Shared02.fact153 Shared03.fact264 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact141 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h347 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h348 : Nonempty (ℕ → Bool) := condition129
  propLogic116 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact254 Shared02.fact148 Shared03.fact249 Shared02.fact153 Shared03.fact255 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact143 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact132 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact144 : T1Space (sp2) :=
  propLogic39 _ _ _ Shared03.fact259 Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact145 : T2Space (sp2) :=
  propLogic39 _ _ _ Shared03.fact245 Shared02.fact117 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact146 : CompactSpace (sp2) :=
  propLogic39 _ _ _ Shared03.fact244 Shared02.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact147 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic39 _ _ _ Shared03.fact265 Shared02.fact139 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact148 : ¬(Finite (sp2)) :=
  propLogic37 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact149 : T0Space (sp2) :=
  propLogic39 _ _ _ Shared03.fact267 Shared02.fact108 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact150 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h365 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h364 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 h365
  exact h364
private theorem fact152 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h367 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h366 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 h367
  exact h366
private theorem fact154 : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
private theorem fact155 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h369 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h368 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic12 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 fact155 h369
  exact h368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h373 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h372 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic3 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact155 h373
  exact h372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h374 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h371 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact157 h374
  exact h371
private theorem fact159 : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h377 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h376 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 h377
  exact h376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h378 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h375 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic225 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact156 fact159 fact160 h378
  exact h375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h379 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h370 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic17 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact158 fact161 h379
  exact h370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h381 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h380 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic8 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact155 fact150 h381
  exact h380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h383 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h382 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact163 h383
  exact h382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h385 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h384 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic3 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact157 h385
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h388 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h387 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 h388
  exact h387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h389 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h386 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic56 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact155 fact166 h389
  exact h386
private theorem fact168 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h392 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h391 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 h392
  exact h391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h393 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h390 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic58 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact155 fact168 fact169 h393
  exact h390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact171 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h395 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h394 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic32 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 fact169 h395
  exact h394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h397 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h396 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic56 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact155 fact152 h397
  exact h396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h399 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h398 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic17 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact159 fact169 h399
  exact h398
private theorem fact174 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact175 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h401 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h400 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic17 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact174 fact166 h401
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact176 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h403 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h402 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic75 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 fact158 fact173 h403
  exact h402
private theorem fact177 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact178 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h406 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h405 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic3 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact177 h406
  exact h405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact179 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h407 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h404 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic3 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact178 h407
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact180 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h409 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h408 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact175 h409
  exact h408
private theorem fact181 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact182 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact183 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact184 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact183 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact185 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan) :=
  propLogic28 _ _ _ fact182 fact185 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact187 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic7 _ _ _ fact182 fact185 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact188 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact189 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact188 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact190 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact191 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact192 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic19 _ _ _ _ fact190 fact191 fact185 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact193 : R0Space TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact190 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact194 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact195 : T1Space TopologyByExample.SequentialFan :=
  propLogic26 _ _ _ fact193 fact194 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact196 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic19 _ _ _ _ fact191 fact195 fact185 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact197 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic23 _ _ _ _ fact190 fact191 fact185 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact198 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem fact199 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact200 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact201 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic18 _ _ _ fact190 fact200 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact202 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic20 _ _ _ fact201 fact183 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact203 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) :=
  propLogic54 _ _ _ _ _ fact191 fact190 fact198 fact202 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact204 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic65 _ _ fact181 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact205 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic7 _ _ _ fact191 fact204 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact206 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact207 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact206 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact208 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact205 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact209 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan) :=
  propLogic65 _ _ fact181 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact210 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.SequentialFan)))
private theorem fact211 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact209 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact212 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic32 _ _ _ fact199 fact204 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem fact213 : ¬(Subsingleton TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact204 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact214 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan) :=
  propLogic31 _ _ _ fact210 fact213 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.SequentialFan)))
private theorem fact215 : T25Space TopologyByExample.SequentialFan :=
  propLogic11 _ _ _ fact194 fact190 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact216 : T2Space TopologyByExample.SequentialFan :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact217 : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic29 _ _ _ fact201 fact183 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact218 : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact219 : ¬(IndiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact220 : ¬(PreconnectedSpace TopologyByExample.SequentialFan) :=
  propLogic29 _ _ _ fact188 fact219 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact221 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact183 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact222 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic101 _ _ _ Shared03.fact112 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact223 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic101 _ _ _ Shared03.fact104 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact224 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic101 _ _ _ Shared03.fact102 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact225 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic101 _ _ _ Shared03.fact92 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact226 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic101 _ _ _ Shared03.fact119 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact227 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic109 _ _ _ Shared01.fact232 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact228 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic20 _ _ _ Shared01.fact262 Shared01.fact233 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact229 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty (Topology.WithUpper ℝ) := by
  have h501 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h501
  have h502 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h501
    exact (inferInstance))
  let : Nonempty ℝ := h502
  have h500 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h501
    let h_nonempty := h502
    exact (inferInstance))
  exact h500
private theorem fact231 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h499 : Nonempty ℕ := condition6
  have _h503 : Nonempty (Topology.WithUpper ℝ) := condition230
  propLogic215 _ _ _ _ _ Shared03.fact122 fact229 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact232 : T0Space (sp7) :=
  propLogic104 _ _ _ Shared03.fact116 Shared01.fact231 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact233 : ¬(T1Space (sp7)) :=
  propLogic112 _ _ _ Shared01.fact267 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact234 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic1 _ _ _ fact232 fact233 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact235 : ¬(PreconnectedSpace (sp7)) :=
  have _h513 : Nonempty ℕ := condition6
  have _h514 : Nonempty (Topology.WithUpper ℝ) := condition230
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact236 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic112 _ _ _ Shared01.fact269 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact237 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact235 fact236 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact238 : ¬(DiscreteTopology (sp7)) :=
  propLogic112 _ _ _ Shared01.fact233 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact239 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ fact235 fact238 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact240 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic24 _ _ _ Shared03.fact106 Shared01.fact255 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact241 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic104 _ _ _ Shared03.fact111 Shared01.fact249 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact242 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic105 _ _ _ Shared03.fact107 Shared01.fact257 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact243 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic104 _ _ _ Shared03.fact110 Shared01.fact230 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact244 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ Shared01.fact240 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpper ℝ)))
private theorem fact245 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℝ))) :=
  have h536 : NoMaxOrder ℝ := inferInstance
  let : NoMaxOrder ℝ := h536
  have h537 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h538 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℝ
    let h_no_top := h536
    let h_embeds_in_reals := h537
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_no_top := h536
    let h_embeds_in_reals := h537
    let h_countable_cofinal := h538
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
private theorem fact246 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℝ)))
private theorem fact247 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact115 fact244 Shared03.fact90 fact246 Shared01.fact238 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact248 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic112 _ _ _ Shared01.fact245 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact250 : ¬(T2Space (sp7)) :=
  propLogic112 _ _ _ Shared01.fact268 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact251 : ¬(CompactSpace (sp7)) :=
  propLogic103 _ _ _ Shared03.fact95 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic112 _ _ _ Shared01.fact264 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact253 : ¬(Finite (sp7)) :=
  propLogic103 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact254 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic109 _ _ _ Shared01.fact265 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact255 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared01.fact254 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact256 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared01.fact251 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact257 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared01.fact234 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact258 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic109 _ _ _ Shared01.fact253 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact259 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic109 _ _ _ Shared01.fact232 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact260 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h566 : Nonempty Unit := condition93
  have _h567 : Nonempty (Topology.WithUpper ℝ) := condition230
  propLogic215 _ _ _ _ _ Shared00.fact180 fact229 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact261 : T0Space (sp6) :=
  propLogic104 _ _ _ Shared00.fact176 Shared01.fact231 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact262 : ¬(T1Space (sp6)) :=
  propLogic112 _ _ _ Shared01.fact267 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact263 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic1 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact264 : ¬(PreconnectedSpace (sp6)) :=
  have _h577 : Nonempty Unit := condition93
  have _h578 : Nonempty (Topology.WithUpper ℝ) := condition230
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact265 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic112 _ _ _ Shared01.fact269 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact266 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact264 fact265 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact267 : ¬(DiscreteTopology (sp6)) :=
  propLogic112 _ _ _ Shared01.fact233 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact268 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic93 _ _ _ fact264 fact267 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact269 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic24 _ _ _ Shared00.fact167 Shared01.fact255 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact270 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic104 _ _ _ Shared00.fact171 Shared01.fact249 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact271 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h592 : Nonempty Unit := condition93
  have _h593 : Nonempty (Topology.WithUpper ℝ) := condition230
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 fact246 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact272 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic104 _ _ _ Shared00.fact175 Shared01.fact230 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact273 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact174 fact244 Shared00.fact161 fact246 Shared01.fact238 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact274 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic112 _ _ _ Shared01.fact245 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact275 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact276 : ¬(T2Space (sp6)) :=
  propLogic112 _ _ _ Shared01.fact268 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact277 : ¬(CompactSpace (sp6)) :=
  propLogic112 _ _ _ Shared01.fact237 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact278 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic112 _ _ _ Shared01.fact264 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact279 : ¬(Finite (sp6)) :=
  propLogic112 _ _ _ Shared01.fact252 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h612 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h611 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic82 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 h612
  exact h611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h614 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h613 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic82 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact153 h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h616 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h615 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic73 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact156 h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h618 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h617 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic82 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 h618
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h620 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h619 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic82 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact162 h620
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h622 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h621 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic82 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : TopologyByExample.HasIsolatedPoint (sp0) := by
  have h625 : (((TopologyByExample.HasIsolatedPoint (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp0))))
  have h624 : TopologyByExample.HasIsolatedPoint (sp0) := propLogic81 (TopologyByExample.HasIsolatedPoint (sp0)) h625
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h629 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h628 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic28 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact157 fact169 h629
  exact h628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h630 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h627 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic82 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact287 h630
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(DiscreteTopology (sp0)) := by
  have h631 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h626 : ¬(DiscreteTopology (sp0)) := propLogic4 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact288 h631
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h632 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.HasIsolatedPoint (sp0) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h623 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic20 (DiscreteTopology (sp0)) (TopologyByExample.HasIsolatedPoint (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact286 fact289 h632
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : T0Space (sp0) := by
  have h635 : ((T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h634 : T0Space (sp0) := propLogic73 (T0Space (sp0)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 h635
  exact h634
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h639 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h638 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic3 (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact177 h639
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h640 : (((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-limit-point-compact» (X := X) : ((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s))))
  have h637 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic169 (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact292 h640
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h644 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h643 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h645 : (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h642 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic8 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact294 fact176 h645
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : ¬(CountablyCompactSpace (sp0)) := by
  have h646 : ((CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countably-compact» (X := X) : (CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h641 : ¬(CountablyCompactSpace (sp0)) := propLogic82 (CountablyCompactSpace (sp0)) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact295 h646
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(T1Space (sp0)) := by
  have h647 : (T1Space (sp0)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T1Space (sp0) := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace (sp0))
  have h636 : ¬(T1Space (sp0)) := propLogic20 (CountablyCompactSpace (sp0)) (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space (sp0)) fact293 fact296 h647
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h648 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h633 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic1 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact291 fact297 h648
  exact h633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h650 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h649 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact298 h650
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h653 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h652 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic81 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h653
  exact h652
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h659 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h658 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic3 (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact177 h659
  exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h661 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h660 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact174 h661
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h662 : (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h657 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic212 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 fact301 fact302 fact287 h662
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h663 : (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X)) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h656 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic213 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact173 fact303 fact160 h663
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := by
  have h664 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h655 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := propLogic151 (TopologyByExample.BiconnectedSpace (sp0)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact179 fact304 h664
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(Subsingleton (sp0)) := by
  have h665 : (Subsingleton (sp0)) → (TopologyByExample.BiconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp0))
  have h654 : ¬(Subsingleton (sp0)) := propLogic9 (TopologyByExample.BiconnectedSpace (sp0)) (Subsingleton (sp0)) fact305 h665
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h666 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h651 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic16 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact300 fact306 h666
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h668 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h667 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic73 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact165 h668
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : Countable (sp0) := by
  have h671 : ((Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h670 : Countable (sp0) := propLogic73 (Countable (sp0)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h671
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : BaireSpace (sp0) := by
  have h673 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h672 : BaireSpace (sp0) := propLogic81 (BaireSpace (sp0)) h673
  exact h672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : AlexandrovDiscrete (sp0) := by
  have h676 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.closed-extension-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h675 : AlexandrovDiscrete (sp0) := propLogic3 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) fact159 h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : ¬(Finite (sp0)) := by
  have h678 : ((Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h677 : ¬(Finite (sp0)) := propLogic82 (Finite (sp0)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact160 h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(R0Space (sp0)) := by
  have h679 : (TopologyByExample.CountableHomeomorphismGroup (sp0)) → (AlexandrovDiscrete (sp0)) → (R0Space (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup (sp0) := h1
    let : AlexandrovDiscrete (sp0) := h2
    let : R0Space (sp0) := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite (sp0))
  have h674 : ¬(R0Space (sp0)) := propLogic225 (AlexandrovDiscrete (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp0)) (Finite (sp0)) (R0Space (sp0)) fact282 fact311 fact312 h679
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h680 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (R0Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space (sp0))
  have h669 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic226 (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) (R0Space (sp0)) fact309 fact310 fact313 h680
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h682 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h681 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic9 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact314 h682
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h684 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h683 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic32 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact309 fact289 h684
  exact h683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h688 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h687 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic81 (TopologyByExample.PathPreconnectedSpace (sp0)) h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h692 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h691 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact159 h692
  exact h691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h693 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h690 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic20 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact318 fact169 h693
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := by
  have h694 : (((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h689 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := propLogic80 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact319 h694
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(T2Space (sp0)) := by
  have h695 : (T2Space (sp0)) → (TopologyByExample.PathPreconnectedSpace (sp0)) → (TopologyByExample.ArcConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T2Space (sp0) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp0))
  have h686 : ¬(T2Space (sp0)) := propLogic20 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) (T2Space (sp0)) fact317 fact320 h695
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h696 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h685 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact291 fact321 h696
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(CompactSpace (sp0)) := by
  have h698 : ((CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h697 : ¬(CompactSpace (sp0)) := propLogic82 (CompactSpace (sp0)) (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact176 h698
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : PreconnectedSpace (sp0) := by
  have h700 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h699 : PreconnectedSpace (sp0) := propLogic3 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact317 h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h702 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h701 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic4 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact321 h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h704 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h703 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic82 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h706 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h705 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic82 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact153 h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h708 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h707 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic73 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact156 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h710 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h709 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic82 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h712 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h711 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic82 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact162 h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h714 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h713 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic82 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : CompactSpace (sp1) := by
  have h718 : (((CompactSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp1))))
  have h717 : CompactSpace (sp1) := propLogic81 (CompactSpace (sp1)) h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : T0Space (sp1) := by
  have h720 : ((T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h719 : T0Space (sp1) := propLogic73 (T0Space (sp1)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 h720
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h724 : (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h723 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic31 (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact158 fact173 h724
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : ¬(TopologyByExample.DSpace (sp1)) := by
  have h725 : ((TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h722 : ¬(TopologyByExample.DSpace (sp1)) := propLogic82 (TopologyByExample.DSpace (sp1)) (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact334 h725
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(T1Space (sp1)) := by
  have h726 : (T1Space (sp1)) → (TopologyByExample.DSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp1))
  have h721 : ¬(T1Space (sp1)) := propLogic9 (TopologyByExample.DSpace (sp1)) (T1Space (sp1)) fact335 h726
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h727 : (CompactSpace (sp1)) → (T0Space (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T0Space (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp1))
  have h716 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic33 (CompactSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact332 fact333 fact336 h727
  exact h716
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h728 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h715 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic4 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact337 h728
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h730 : (T0Space (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp1))
  have h729 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic1 (TopologyByExample.BihomogeneousSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact333 fact336 h730
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h732 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h731 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact339 h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h735 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h734 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic81 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h735
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := by
  have h738 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h737 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := propLogic151 (TopologyByExample.BiconnectedSpace (sp1)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact179 fact304 h738
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(Subsingleton (sp1)) := by
  have h739 : (Subsingleton (sp1)) → (TopologyByExample.BiconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp1))
  have h736 : ¬(Subsingleton (sp1)) := propLogic9 (TopologyByExample.BiconnectedSpace (sp1)) (Subsingleton (sp1)) fact342 h739
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h740 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h733 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic16 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact341 fact343 h740
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h742 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h741 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic73 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact165 h742
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h744 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h743 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact337 h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : Countable (sp1) := by
  have h747 : ((Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h746 : Countable (sp1) := propLogic73 (Countable (sp1)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h747
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h750 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h749 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic82 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact287 h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(DiscreteTopology (sp1)) := by
  have h751 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h748 : ¬(DiscreteTopology (sp1)) := propLogic4 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact348 h751
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h752 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h745 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic32 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact347 fact349 h752
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : LocallyPathConnectedSpace (sp1) := by
  have h756 : ((LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h755 : LocallyPathConnectedSpace (sp1) := propLogic73 (LocallyPathConnectedSpace (sp1)) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact318 h756
  exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := by
  have h760 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum)
  have h759 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := propLogic3 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h760
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h761 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h758 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic16 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact352 fact169 h761
  exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
  have h762 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1))))
  have h757 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := propLogic227 (TopologyByExample.ArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact353 h762
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(T2Space (sp1)) := by
  have h763 : (T2Space (sp1)) → (LocallyPathConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T2Space (sp1) := h1
    let : LocallyPathConnectedSpace (sp1) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (sp1))
  have h754 : ¬(T2Space (sp1)) := propLogic20 (TopologyByExample.LocallyArcConnectedSpace (sp1)) (LocallyPathConnectedSpace (sp1)) (T2Space (sp1)) fact351 fact354 h763
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h764 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h753 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic1 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact333 fact355 h764
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact357 : PreconnectedSpace (sp1) := by
  have h766 : (((PreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp1))))
  have h765 : PreconnectedSpace (sp1) := propLogic81 (PreconnectedSpace (sp1)) h766
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact358 : ¬(ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h771 : (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h770 : ¬(ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic20 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact174 fact176 h771
  exact h770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact359 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h772 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h769 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic4 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact358 h772
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact360 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
  have h773 : (((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hereditarily-paracompact-reflection» (X := X) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h768 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := propLogic80 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact359 h773
  exact h768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact361 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h774 : (TopologicalSpace.MetrizableSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := X) : TopologyByExample.HereditarilyParacompactSpace (sp1))
  have h767 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic9 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp1)) fact360 h774
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact362 : ¬(Finite (sp1)) := by
  have h776 : ((Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h775 : ¬(Finite (sp1)) := propLogic82 (Finite (sp1)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact160 h776
  exact h775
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
theorem witness38 : (¬(TopologyByExample.RigidSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SierpinskiCube) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SierpinskiCube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SierpinskiCube)) ∧ (¬(T1Space TopologyByExample.SierpinskiCube)) ∧ (¬(T2Space TopologyByExample.SierpinskiCube)) ∧ (CompactSpace TopologyByExample.SierpinskiCube) ∧ (PreconnectedSpace TopologyByExample.SierpinskiCube) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SierpinskiCube)) ∧ (¬(DiscreteTopology TopologyByExample.SierpinskiCube)) ∧ (Finite TopologyByExample.SierpinskiCube) := ⟨fact28, Shared00.fact254, Shared00.fact255, Shared00.fact240, Shared00.fact264, Shared00.fact243, fact29, fact30, fact31, fact32, Shared00.fact256, Shared00.fact260, Shared00.fact257, Shared00.fact263, Shared00.fact253, fact33, Shared00.fact245, Shared00.fact258, Shared00.fact242, Shared00.fact249, Shared00.fact259, Shared00.fact252, Shared00.fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.SierpinskiCube) = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  Core.mk_realises 4985910 (dec_false fact28) (dec_true Shared00.fact254) (dec_true Shared00.fact255) (dec_false Shared00.fact240) (dec_true Shared00.fact264) (dec_true Shared00.fact243) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true Shared00.fact256) (dec_false Shared00.fact260) (dec_true Shared00.fact257) (dec_false Shared00.fact263) (dec_false Shared00.fact253) (dec_false fact33) (dec_false Shared00.fact245) (dec_false Shared00.fact258) (dec_true Shared00.fact242) (dec_true Shared00.fact249) (dec_false Shared00.fact259) (dec_false Shared00.fact252) (dec_true Shared00.fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985910 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SierpinskiCube), inferInstance, Shared00.fact244, realises38⟩
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact34, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact45, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact43, fact57, fact46, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact34) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_false fact41) (dec_false fact42) (dec_false fact45) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_false fact43) (dec_true fact57) (dec_false fact46) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact59, realises44⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact67, fact71, fact72, fact73, fact77, fact78, fact79, fact80, fact84, fact85, fact70, fact86, fact75, fact90, fact91, fact92, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_true fact65) (dec_false fact67) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact84) (dec_false fact85) (dec_false fact70) (dec_false fact86) (dec_false fact75) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact68, realises48⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact104, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact102, fact116, fact105, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact104) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_false fact102) (dec_true fact116) (dec_false fact105) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact118, realises52⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared03.fact242, Shared03.fact256, Shared03.fact257, Shared03.fact243, Shared03.fact269, Shared03.fact246, fact119, fact120, fact121, fact122, Shared03.fact261, Shared03.fact266, Shared03.fact264, Shared03.fact268, Shared03.fact255, fact123, Shared03.fact259, Shared03.fact245, Shared03.fact244, Shared03.fact249, Shared03.fact265, Shared03.fact258, Shared03.fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared03.fact242) (dec_true Shared03.fact256) (dec_true Shared03.fact257) (dec_true Shared03.fact243) (dec_true Shared03.fact269) (dec_true Shared03.fact246) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false Shared03.fact261) (dec_false Shared03.fact266) (dec_true Shared03.fact264) (dec_false Shared03.fact268) (dec_false Shared03.fact255) (dec_false fact123) (dec_true Shared03.fact259) (dec_true Shared03.fact245) (dec_true Shared03.fact244) (dec_true Shared03.fact249) (dec_true Shared03.fact265) (dec_false Shared03.fact258) (dec_false Shared03.fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared03.fact267, realises53⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact124, fact125, fact126, fact127, fact128, fact130, fact131, fact132, fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact133, fact147, fact136, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_false fact133) (dec_true fact147) (dec_false fact136) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact149, realises62⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨fact151, fact153, fact156, fact150, fact162, fact152, fact157, fact163, fact164, fact155, fact165, fact158, fact167, fact170, fact171, fact172, fact173, fact175, fact176, fact179, fact180, fact169, fact160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false fact151) (dec_false fact153) (dec_true fact156) (dec_false fact150) (dec_false fact162) (dec_false fact152) (dec_true fact157) (dec_false fact163) (dec_false fact164) (dec_true fact155) (dec_true fact165) (dec_true fact158) (dec_false fact167) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_true fact179) (dec_false fact180) (dec_false fact169) (dec_false fact160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, fact168, realises78⟩
-- 00000000001010001100000: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan)) ∧ (T1Space TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(PreconnectedSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan)) ∧ (¬(DiscreteTopology TopologyByExample.SequentialFan)) ∧ (¬(Finite TopologyByExample.SequentialFan)) := ⟨fact186, fact187, fact192, fact196, fact197, fact203, fact205, fact206, fact207, fact208, fact182, fact209, fact210, fact211, fact212, fact214, fact195, fact216, fact218, fact220, fact221, fact204, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (201728 : Nat).testBit i.val) :=
  Core.mk_realises 201728 (dec_false fact186) (dec_false fact187) (dec_false fact192) (dec_false fact196) (dec_false fact197) (dec_false fact203) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact182) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact214) (dec_true fact195) (dec_true fact216) (dec_false fact218) (dec_false fact220) (dec_false fact221) (dec_false fact204) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SequentialFan), inferInstance, fact194, realises102⟩
-- 00000000001101000000000: sum(discrete-naturals, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact222, fact223, fact224, fact225, fact226, fact227, fact231, fact234, fact237, fact239, fact240, fact241, fact242, fact243, fact247, fact249, fact233, fact250, fact251, fact235, fact252, fact238, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact231) (dec_false fact234) (dec_false fact237) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_false fact242) (dec_true fact243) (dec_false fact247) (dec_false fact249) (dec_false fact233) (dec_false fact250) (dec_false fact251) (dec_false fact235) (dec_false fact252) (dec_false fact238) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact232, realises107⟩
-- 00000000001111000000000: sum(one-point-space, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact263, fact266, fact268, fact269, fact270, fact271, fact272, fact273, fact275, fact262, fact276, fact277, fact264, fact278, fact267, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact263) (dec_false fact266) (dec_false fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact275) (dec_false fact262) (dec_false fact276) (dec_false fact277) (dec_false fact264) (dec_false fact278) (dec_false fact267) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact261, realises115⟩
-- 00100000001010000001000: closed-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact290, fact298, fact299, fact307, fact308, fact314, fact300, fact315, fact316, fact322, fact297, fact321, fact323, fact324, fact325, fact289, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (529412 : Nat).testBit i.val) :=
  Core.mk_realises 529412 (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact290) (dec_false fact298) (dec_false fact299) (dec_false fact307) (dec_true fact308) (dec_false fact314) (dec_true fact300) (dec_false fact315) (dec_false fact316) (dec_false fact322) (dec_false fact297) (dec_false fact321) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact289) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529412 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact291, realises166⟩
-- 00100000001010000011000: open-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact326, fact327, fact328, fact329, fact330, fact331, fact338, fact339, fact340, fact344, fact345, fact337, fact341, fact346, fact350, fact356, fact336, fact355, fact332, fact357, fact361, fact349, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (791556 : Nat).testBit i.val) :=
  Core.mk_realises 791556 (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact344) (dec_true fact345) (dec_false fact337) (dec_true fact341) (dec_false fact346) (dec_false fact350) (dec_false fact356) (dec_false fact336) (dec_false fact355) (dec_true fact332) (dec_true fact357) (dec_false fact361) (dec_false fact349) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791556 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact333, realises167⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
