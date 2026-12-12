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
  propLogic86 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic86 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic86 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic86 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic86 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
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
  propLogic115 _ _ _ _ _ Shared00.fact268 Shared03.fact54 Shared00.fact265 Shared03.fact28 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact268 Shared03.fact54 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp5)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic89 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp5)) :=
  propLogic89 _ _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic93 _ _ _ _ Shared00.fact268 Shared03.fact54 Shared00.fact280 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic89 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic94 _ _ _ _ Shared00.fact268 Shared03.fact54 Shared00.fact283 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic89 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact273 Shared03.fact47 Shared00.fact268 Shared03.fact54 Shared00.fact274 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact22 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact278 Shared03.fact50 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact264 Shared03.fact49 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp5)) :=
  propLogic91 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic95 _ _ _ Shared00.fact284 Shared03.fact41 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp5)) :=
  propLogic91 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact286 Shared03.fact48 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic96 _ _ _ Shared03.fact109 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nonempty Bool := by
  have h71 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h71
  have h70 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h71
    exact (inferInstance))
  exact h70
private theorem fact30 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  have _h72 : Nonempty Bool := condition29
  have _h73 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic198 _ _ _ _ _ Shared03.fact93 Shared03.fact99 Shared00.fact275 Shared00.fact282 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  have _h76 : Nonempty Bool := condition29
  have _h77 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact100 Shared00.fact276 Shared00.fact282 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact32 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  have _h80 : Nonempty Bool := condition29
  have _h81 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact87 Shared00.fact262 Shared00.fact282 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  have _h84 : Nonempty Bool := condition29
  have _h85 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic127 _ _ _ _ _ Shared03.fact93 Shared03.fact117 Shared00.fact288 Shared00.fact282 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h88 : Nonempty Bool := condition29
  have _h89 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact94 Shared00.fact265 Shared00.fact282 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h92 : Nonempty Bool := condition29
  have _h93 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact118 Shared00.fact268 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact36 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact35 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact37 : ¬(PreconnectedSpace (sp3)) :=
  have _h99 : Nonempty Bool := condition29
  have _h100 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic91 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic90 _ _ _ fact37 fact38 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact40 : ¬(DiscreteTopology (sp3)) :=
  propLogic91 _ _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact37 fact40 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact42 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h110 : Nonempty Bool := condition29
  have _h111 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic129 _ _ _ _ Shared03.fact93 Shared00.fact282 Shared00.fact280 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic91 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact44 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h116 : Nonempty Bool := condition29
  have _h117 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic109 _ _ _ _ Shared03.fact93 Shared00.fact283 Shared00.fact282 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic91 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h122 : Nonempty Bool := condition29
  have _h123 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic199 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact112 Shared00.fact273 Shared03.fact118 Shared00.fact268 Shared00.fact274 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact36 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact48 : T1Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact116 Shared00.fact278 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : T2Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact115 Shared00.fact264 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact50 : CompactSpace (sp3) :=
  propLogic95 _ _ _ Shared03.fact92 Shared00.fact263 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact51 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic95 _ _ _ Shared03.fact106 Shared00.fact284 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : ¬(Finite (sp3)) :=
  propLogic91 _ _ _ Shared00.fact279 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact114 Shared00.fact286 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact54 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem fact55 : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact56 : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact57 : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact58 : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact59 : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact54 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact60 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h151 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h151
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h151
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem fact61 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic24 _ _ _ fact54 fact60 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact62 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem fact63 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h157 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h157
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h157
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem fact64 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic224 _ _ _ _ fact63 fact54 fact60 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic5 _ _ _ fact62 fact64 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact67 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact68 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h168 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h168
  have h169 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h168
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h169
  have h170 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h170
  have h171 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h171
  have h172 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h168
    let h_nonempty := h169
    let h_no_bot := h170
    let h_countable := h171
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h168
    let h_nonempty := h169
    let h_no_bot := h170
    let h_countable := h171
    let h_countable_coinitial := h172
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem fact69 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact70 : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact71 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic31 _ _ _ fact55 fact70 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact72 : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic24 _ _ _ fact54 fact60 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact73 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic38 _ _ _ fact54 fact60 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem fact74 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact75 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h185 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h185
  (by
    let X := ℕᵒᵈ
    let h_countable := h185
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem fact76 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h187 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h187
  have h188 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h187
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h187
    let h_countable_cofinal_below := h188
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem fact77 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic39 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact78 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic47 _ _ _ fact77 fact72 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact79 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic24 _ _ _ fact73 fact60 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact80 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact81 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem fact82 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact83 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact82 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact84 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact85 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic9 _ _ fact80 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact86 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic24 _ _ _ fact73 fact60 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty Unit := by
  have h207 : Nonempty Unit := inferInstance
  exact h207
private theorem fact88 : TopologyByExample.RigidSpace (sp4) :=
  have _h208 : Nonempty Unit := condition87
  have _h209 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic194 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared00.fact268 Shared03.fact192 Shared00.fact261 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact89 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h212 : Nonempty Unit := condition87
  have _h213 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic195 _ _ _ _ _ Shared03.fact199 Shared03.fact204 Shared00.fact275 Shared00.fact282 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact90 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h216 : Nonempty Unit := condition87
  have _h217 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact201 Shared00.fact276 Shared00.fact282 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact91 : TopologyByExample.AbelianHomeomorphismGroup (sp4) :=
  have _h220 : Nonempty Unit := condition87
  have _h221 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact193 Shared00.fact262 Shared00.fact282 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact92 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h224 : Nonempty Unit := condition87
  have _h225 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic196 _ _ _ _ _ Shared03.fact199 Shared03.fact217 Shared00.fact288 Shared00.fact282 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact93 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h228 : Nonempty Unit := condition87
  have _h229 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact197 Shared00.fact265 Shared00.fact282 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h232 : Nonempty Unit := condition87
  have _h233 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared00.fact268 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic9 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact96 : ¬(PreconnectedSpace (sp4)) :=
  have _h239 : Nonempty Unit := condition87
  have _h240 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact97 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic113 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact98 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact96 fact97 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact99 : ¬(DiscreteTopology (sp4)) :=
  propLogic113 _ _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact100 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact96 fact99 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact101 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h250 : Nonempty Unit := condition87
  have _h251 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic129 _ _ _ _ Shared03.fact199 Shared00.fact282 Shared00.fact280 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact102 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic113 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact103 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h256 : Nonempty Unit := condition87
  have _h257 : Nonempty TopologyByExample.RigidDendrite := condition10
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 Shared00.fact282 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic113 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  have _h262 : Nonempty Unit := condition87
  have _h263 : Nontrivial TopologyByExample.RigidDendrite := condition5
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact212 Shared00.fact273 Shared03.fact218 Shared00.fact268 Shared00.fact274 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact107 : T1Space (sp4) :=
  propLogic105 _ _ _ Shared03.fact216 Shared00.fact278 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact108 : T2Space (sp4) :=
  propLogic105 _ _ _ Shared03.fact215 Shared00.fact264 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact109 : CompactSpace (sp4) :=
  propLogic105 _ _ _ Shared03.fact196 Shared00.fact263 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact110 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic105 _ _ _ Shared03.fact208 Shared00.fact284 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact111 : ¬(Finite (sp4)) :=
  propLogic113 _ _ _ Shared00.fact279 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact112 : T0Space (sp4) :=
  propLogic105 _ _ _ Shared03.fact214 Shared00.fact286 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact113 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic40 _ _ _ Shared00.fact276 Shared00.fact272 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact114 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic9 _ _ fact113 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem fact115 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic44 _ _ _ _ Shared00.fact262 Shared00.fact286 Shared00.fact277 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact116 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic57 _ _ _ _ Shared00.fact263 Shared00.fact284 Shared00.fact277 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem fact117 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogic24 _ _ _ Shared00.fact283 Shared00.fact281 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem fact118 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic86 _ _ _ Shared00.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact119 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared00.fact72 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact120 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared00.fact69 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact121 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared00.fact53 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact122 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic86 _ _ _ Shared00.fact71 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty (ℕ → Bool) := by
  have h301 : Nonempty (ℕ → Bool) := inferInstance
  exact h301
private theorem fact124 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h300 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h302 : Nonempty (ℕ → Bool) := condition123
  propLogic115 _ _ _ _ _ Shared00.fact268 Shared00.fact95 Shared00.fact265 Shared00.fact60 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h305 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h306 : Nonempty (ℕ → Bool) := condition123
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact268 Shared00.fact95 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact127 : ¬(PreconnectedSpace (sp2)) :=
  have _h312 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h313 : Nonempty (ℕ → Bool) := condition123
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact128 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic89 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact129 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact127 fact128 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact130 : ¬(DiscreteTopology (sp2)) :=
  propLogic91 _ _ _ Shared00.fact52 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact131 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact127 fact130 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact132 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h323 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h324 : Nonempty (ℕ → Bool) := condition123
  propLogic93 _ _ _ _ Shared00.fact268 Shared00.fact95 Shared00.fact280 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact133 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic89 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact134 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h329 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h330 : Nonempty (ℕ → Bool) := condition123
  propLogic94 _ _ _ _ Shared00.fact268 Shared00.fact95 Shared00.fact283 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact135 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic89 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact136 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h335 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h336 : Nonempty (ℕ → Bool) := condition123
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact273 Shared00.fact90 Shared00.fact268 Shared00.fact95 Shared00.fact274 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact137 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact126 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact138 : T1Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact278 Shared00.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact139 : T2Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact264 Shared00.fact59 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact140 : CompactSpace (sp2) :=
  propLogic95 _ _ _ Shared00.fact263 Shared00.fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact141 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic95 _ _ _ Shared00.fact284 Shared00.fact81 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact142 : ¬(Finite (sp2)) :=
  propLogic91 _ _ _ Shared00.fact70 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact143 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared00.fact286 Shared00.fact50 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.noncomm
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h353 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h352 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact144 h353
  exact h352
private theorem fact146 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h355 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h354 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h355
  exact h354
private theorem fact148 : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.countable
private theorem fact149 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h357 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h356 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic14 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 fact149 h357
  exact h356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h361 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h360 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic7 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 h361
  exact h360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h362 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h359 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 h362
  exact h359
private theorem fact153 : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h365 : (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h364 : ¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h365
  exact h364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h366 : (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h363 : ¬(R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic225 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 fact153 fact154 h366
  exact h363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h367 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) → (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h358 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic32 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (R0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 fact155 h367
  exact h358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h369 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h368 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic15 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact144 h369
  exact h368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h371 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h370 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact157 h371
  exact h370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h373 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h372 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic7 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 h373
  exact h372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h376 : (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h375 : ¬(Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) fact144 h376
  exact h375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h377 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h374 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic47 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact160 h377
  exact h374
private theorem fact162 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h380 : (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h379 : ¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic2 (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h380
  exact h379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h381 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h378 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic49 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact162 fact163 h381
  exact h378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h383 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h382 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic29 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 fact163 h383
  exact h382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact166 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h385 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h384 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic47 (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact149 fact146 h385
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact167 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h387 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h386 : ¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic32 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact153 fact163 h387
  exact h386
private theorem fact168 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact169 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h389 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h388 : ¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic32 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 fact160 h389
  exact h388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact170 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h391 : (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h390 : ¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic35 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact162 fact152 fact167 h391
  exact h390
private theorem fact171 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact172 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h394 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h393 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic7 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact171 h394
  exact h393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact173 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h395 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h392 : PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic7 (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact172 h395
  exact h392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact174 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h397 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h396 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T2Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact169 h397
  exact h396
private theorem fact175 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact176 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact177 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact178 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact179 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact178 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact180 : ¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan) :=
  propLogic31 _ _ _ fact176 fact179 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact181 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic22 _ _ _ fact176 fact179 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact182 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact183 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact184 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact185 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact186 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic56 _ _ _ _ fact184 fact185 fact179 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact187 : R0Space TopologyByExample.SequentialFan :=
  propLogic7 _ _ fact184 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact188 : T0Space TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact189 : T1Space TopologyByExample.SequentialFan :=
  propLogic39 _ _ _ fact187 fact188 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact190 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic56 _ _ _ _ fact185 fact189 fact179 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact191 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan) :=
  propLogic62 _ _ _ _ fact184 fact185 fact179 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact192 : FrechetUrysohnSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instFrechetUrysohnSpace
private theorem fact193 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact194 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact195 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic13 _ _ _ fact184 fact194 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact196 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic40 _ _ _ fact195 fact177 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact197 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan) :=
  propLogic77 _ _ _ _ _ fact185 fact184 fact192 fact196 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact198 : ¬(DiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic61 _ _ fact175 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact199 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic22 _ _ _ fact185 fact198 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact200 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact199 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact201 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact202 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.SequentialFan)))
private theorem fact203 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan) :=
  propLogic61 _ _ fact175 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact204 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.SequentialFan)))
private theorem fact205 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.SequentialFan)))
private theorem fact206 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan) :=
  propLogic29 _ _ _ fact193 fact198 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SequentialFan)) (h2 := h2))
private theorem fact207 : ¬(Subsingleton TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact198 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact208 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan) :=
  propLogic24 _ _ _ fact204 fact207 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.SequentialFan)))
private theorem fact209 : T25Space TopologyByExample.SequentialFan :=
  propLogic23 _ _ _ fact188 fact184 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact210 : T2Space TopologyByExample.SequentialFan :=
  propLogic7 _ _ fact209 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact211 : ¬(CountablyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic30 _ _ _ fact195 fact177 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact212 : ¬(CompactSpace TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact213 : ¬(IndiscreteTopology TopologyByExample.SequentialFan) :=
  propLogic9 _ _ fact178 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact214 : ¬(PreconnectedSpace TopologyByExample.SequentialFan) :=
  propLogic30 _ _ _ fact182 fact213 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.SequentialFan)))
private theorem fact215 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact216 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic102 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact217 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact218 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact219 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact220 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic102 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact221 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  propLogic110 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact222 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic40 _ _ _ Shared01.fact267 Shared01.fact238 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
private theorem fact223 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact222 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition224 : Nonempty (Topology.WithUpper ℝ) := by
  have h489 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h489
  have h490 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h489
    exact (inferInstance))
  let : Nonempty ℝ := h490
  have h488 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h489
    let h_nonempty := h490
    exact (inferInstance))
  exact h488
private theorem fact225 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h487 : Nonempty ℕ := condition6
  have _h491 : Nonempty (Topology.WithUpper ℝ) := condition224
  propLogic215 _ _ _ _ _ Shared03.fact54 fact223 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact226 : T0Space (sp7) :=
  propLogic105 _ _ _ Shared03.fact48 Shared01.fact236 («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact227 : ¬(T1Space (sp7)) :=
  propLogic113 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact228 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic5 _ _ _ fact226 fact227 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact229 : ¬(PreconnectedSpace (sp7)) :=
  have _h501 : Nonempty ℕ := condition6
  have _h502 : Nonempty (Topology.WithUpper ℝ) := condition224
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact230 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic113 _ _ _ Shared01.fact274 («conditional_rule.sum-totally-separated» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact231 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact229 fact230 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact232 : ¬(DiscreteTopology (sp7)) :=
  propLogic113 _ _ _ Shared01.fact238 («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact233 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact229 fact232 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact234 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic80 _ _ _ Shared03.fact38 Shared01.fact260 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact235 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic105 _ _ _ Shared03.fact43 Shared01.fact254 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact236 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic106 _ _ _ Shared03.fact39 Shared01.fact262 («conditional_rule.sum-hfpp-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact237 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic105 _ _ _ Shared03.fact42 Shared01.fact235 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact238 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ Shared01.fact245 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpper ℝ)))
private theorem fact239 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℝ))) :=
  have h524 : NoMaxOrder ℝ := inferInstance
  let : NoMaxOrder ℝ := h524
  have h525 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h526 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℝ
    let h_no_top := h524
    let h_embeds_in_reals := h525
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_no_top := h524
    let h_embeds_in_reals := h525
    let h_countable_cofinal := h526
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
private theorem fact240 : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact239 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (Topology.WithUpper ℝ)))
private theorem fact241 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact47 fact238 Shared03.fact22 fact240 Shared01.fact243 («conditional_rule.sum-discrete-crowded-symmetry» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact242 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic113 _ _ _ Shared01.fact250 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact243 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact242 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact244 : ¬(T2Space (sp7)) :=
  propLogic113 _ _ _ Shared01.fact273 («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact245 : ¬(CompactSpace (sp7)) :=
  propLogic104 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact246 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic113 _ _ _ Shared01.fact269 («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact247 : ¬(Finite (sp7)) :=
  propLogic104 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℝ)))
private theorem fact248 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic110 _ _ _ Shared01.fact270 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact249 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic110 _ _ _ Shared01.fact259 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact250 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic110 _ _ _ Shared01.fact256 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact251 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic110 _ _ _ Shared01.fact239 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact252 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic110 _ _ _ Shared01.fact258 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact253 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6)) :=
  propLogic110 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact254 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h554 : Nonempty Unit := condition87
  have _h555 : Nonempty (Topology.WithUpper ℝ) := condition224
  propLogic215 _ _ _ _ _ Shared03.fact218 fact223 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact255 : T0Space (sp6) :=
  propLogic105 _ _ _ Shared03.fact214 Shared01.fact236 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact256 : ¬(T1Space (sp6)) :=
  propLogic113 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact257 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic5 _ _ _ fact255 fact256 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact258 : ¬(PreconnectedSpace (sp6)) :=
  have _h565 : Nonempty Unit := condition87
  have _h566 : Nonempty (Topology.WithUpper ℝ) := condition224
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact259 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact274 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact260 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact258 fact259 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact261 : ¬(DiscreteTopology (sp6)) :=
  propLogic113 _ _ _ Shared01.fact238 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact262 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact258 fact261 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact263 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic80 _ _ _ Shared03.fact205 Shared01.fact260 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact264 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic105 _ _ _ Shared03.fact209 Shared01.fact254 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact265 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h580 : Nonempty Unit := condition87
  have _h581 : Nonempty (Topology.WithUpper ℝ) := condition224
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 fact240 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact266 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp6) :=
  propLogic105 _ _ _ Shared03.fact213 Shared01.fact235 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact267 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic222 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact212 fact238 Shared03.fact199 fact240 Shared01.fact243 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact268 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact250 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact269 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact268 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact270 : ¬(T2Space (sp6)) :=
  propLogic113 _ _ _ Shared01.fact273 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact271 : ¬(CompactSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact242 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact272 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic113 _ _ _ Shared01.fact269 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact273 : ¬(Finite (sp6)) :=
  propLogic113 _ _ _ Shared01.fact257 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h600 : ((TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp0)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h599 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic53 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact145 h600
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact275 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h602 : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp0)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h601 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic53 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact147 h602
  exact h601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact276 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h604 : ((TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp0)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h603 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic27 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 h604
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact277 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := by
  have h606 : ((TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp0)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h605 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) := propLogic53 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact144 h606
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact278 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h608 : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp0)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h607 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic53 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact156 h608
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact279 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h610 : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp0)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h609 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic53 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h610
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact280 : TopologyByExample.HasIsolatedPoint (sp0) := by
  have h613 : (((TopologyByExample.HasIsolatedPoint (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (sp0))))
  have h612 : TopologyByExample.HasIsolatedPoint (sp0) := propLogic54 (TopologyByExample.HasIsolatedPoint (sp0)) h613
  exact h612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact281 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h617 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.homogeneous-scattered-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h616 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic31 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact151 fact163 h617
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact282 : ¬(TopologyByExample.ScatteredSpace (sp0)) := by
  have h618 : ((TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp0)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h615 : ¬(TopologyByExample.ScatteredSpace (sp0)) := propLogic53 (TopologyByExample.ScatteredSpace (sp0)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact281 h618
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact283 : ¬(DiscreteTopology (sp0)) := by
  have h619 : (DiscreteTopology (sp0)) → (TopologyByExample.ScatteredSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : DiscreteTopology (sp0) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp0))
  have h614 : ¬(DiscreteTopology (sp0)) := propLogic9 (DiscreteTopology (sp0)) (TopologyByExample.ScatteredSpace (sp0)) fact282 h619
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact284 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h620 : (TopologyByExample.HomogeneousSpace (sp0)) → (TopologyByExample.HasIsolatedPoint (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp0) := h1
    let : TopologyByExample.HasIsolatedPoint (sp0) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h611 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic40 (DiscreteTopology (sp0)) (TopologyByExample.HasIsolatedPoint (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact280 fact283 h620
  exact h611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact285 : T0Space (sp0) := by
  have h623 : ((T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (sp0)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h622 : T0Space (sp0) := propLogic27 (T0Space (sp0)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact162 h623
  exact h622
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact286 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h627 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h626 : ∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic7 (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact171 h627
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact287 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h628 : (((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-limit-point-compact» (X := X) : ((∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s))))
  have h625 : ∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogic177 (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.Spaces.SharpLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) fact286 h628
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact288 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h632 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h631 : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 h632
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact289 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h633 : (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h630 : ¬(CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic15 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact288 fact170 h633
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact290 : ¬(CountablyCompactSpace (sp0)) := by
  have h634 : ((CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countably-compact» (X := X) : (CountablyCompactSpace (sp0)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h629 : ¬(CountablyCompactSpace (sp0)) := propLogic53 (CountablyCompactSpace (sp0)) (CountablyCompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact289 h634
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact291 : ¬(T1Space (sp0)) := by
  have h635 : (T1Space (sp0)) → (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T1Space (sp0) := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace (sp0))
  have h624 : ¬(T1Space (sp0)) := propLogic40 (CountablyCompactSpace (sp0)) (∀ s : Set (sp0), s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space (sp0)) fact287 fact290 h635
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact292 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h636 : (T0Space (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) → (T1Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp0))
  have h621 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic5 (TopologyByExample.BihomogeneousSpace (sp0)) (T0Space (sp0)) (T1Space (sp0)) fact285 fact291 h636
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact293 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h638 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (TopologyByExample.BihomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp0))
  have h637 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) fact292 h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact294 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := by
  have h641 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0))))
  have h640 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := propLogic54 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) h641
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact295 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h647 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-normal» (X := X) : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h646 : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic7 (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact171 h647
  exact h646
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact296 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h649 : (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h648 : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 h649
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact297 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h650 : (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) → (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3 h4
    let : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    let : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X := h3
    let : LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h4
    exact («conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h645 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic33 (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (NormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact162 fact295 fact296 fact281 h650
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact298 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h651 : (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (¬(TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X)) → (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := X) (h1 := h1) (h3 := h3) : Finite TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h644 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic34 (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact167 fact297 fact154 h651
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact299 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := by
  have h652 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp0)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h643 : ¬(TopologyByExample.BiconnectedSpace (sp0)) := propLogic153 (TopologyByExample.BiconnectedSpace (sp0)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact173 fact298 h652
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact300 : ¬(Subsingleton (sp0)) := by
  have h653 : (Subsingleton (sp0)) → (TopologyByExample.BiconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : Subsingleton (sp0) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp0))
  have h642 : ¬(Subsingleton (sp0)) := propLogic2 (TopologyByExample.BiconnectedSpace (sp0)) (Subsingleton (sp0)) fact299 h653
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact301 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h654 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (Subsingleton (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp0) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp0))
  have h639 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic76 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (Subsingleton (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact294 fact300 h654
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact302 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h656 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h655 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic27 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact159 h656
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact303 : Countable (sp0) := by
  have h659 : ((Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (sp0)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h658 : Countable (sp0) := propLogic27 (Countable (sp0)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 h659
  exact h658
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact304 : BaireSpace (sp0) := by
  have h661 : (((BaireSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (sp0))))
  have h660 : BaireSpace (sp0) := propLogic54 (BaireSpace (sp0)) h661
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact305 : AlexandrovDiscrete (sp0) := by
  have h664 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (AlexandrovDiscrete (sp0)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.closed-extension-alexandrov» (X := X) : AlexandrovDiscrete (sp0))
  have h663 : AlexandrovDiscrete (sp0) := propLogic7 (AlexandrovDiscrete (sp0)) (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) fact153 h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact306 : ¬(Finite (sp0)) := by
  have h666 : ((Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (sp0)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h665 : ¬(Finite (sp0)) := propLogic53 (Finite (sp0)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h666
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact307 : ¬(R0Space (sp0)) := by
  have h667 : (TopologyByExample.CountableHomeomorphismGroup (sp0)) → (AlexandrovDiscrete (sp0)) → (R0Space (sp0)) → (Finite (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.CountableHomeomorphismGroup (sp0) := h1
    let : AlexandrovDiscrete (sp0) := h2
    let : R0Space (sp0) := h3
    exact («conditional_rule.countable-homeo-alexandrov-r0-implies-finite» (X := X) : Finite (sp0))
  have h662 : ¬(R0Space (sp0)) := propLogic225 (AlexandrovDiscrete (sp0)) (TopologyByExample.CountableHomeomorphismGroup (sp0)) (Finite (sp0)) (R0Space (sp0)) fact276 fact305 fact306 h667
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact308 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := by
  have h668 : (Countable (sp0)) → (BaireSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) → (R0Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : Countable (sp0) := h1
    let : BaireSpace (sp0) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp0) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-r0» (X := X) : R0Space (sp0))
  have h657 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) := propLogic226 (BaireSpace (sp0)) (Countable (sp0)) (TopologyByExample.OpenOrbitsSpace (sp0)) (R0Space (sp0)) fact303 fact304 fact307 h668
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact309 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h670 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.OpenOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp0))
  have h669 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic2 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) fact308 h670
  exact h669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact310 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h672 : (Countable (sp0)) → (¬(DiscreteTopology (sp0))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0))) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : Countable (sp0) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)))
  have h671 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic29 (Countable (sp0)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology (sp0)) fact303 fact283 h672
  exact h671
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact311 : TopologyByExample.PathPreconnectedSpace (sp0) := by
  have h676 : (((TopologyByExample.PathPreconnectedSpace (sp0)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (sp0))))
  have h675 : TopologyByExample.PathPreconnectedSpace (sp0) := propLogic54 (TopologyByExample.PathPreconnectedSpace (sp0)) h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact312 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := by
  have h680 : (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h679 : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := propLogic0 (AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact153 h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact313 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h681 : (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h678 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic40 (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact312 fact163 h681
  exact h678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact314 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := by
  have h682 : (((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := X) : ((TopologyByExample.ArcConnectedSpace (sp0)) → (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h677 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) := propLogic55 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact313 h682
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact315 : ¬(T2Space (sp0)) := by
  have h683 : (T2Space (sp0)) → (TopologyByExample.PathPreconnectedSpace (sp0)) → (TopologyByExample.ArcConnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T2Space (sp0) := h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h2
    exact («conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace (sp0))
  have h674 : ¬(T2Space (sp0)) := propLogic40 (TopologyByExample.ArcConnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) (T2Space (sp0)) fact311 fact314 h683
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h684 : (T0Space (sp0)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : T0Space (sp0) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp0))
  have h673 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (T0Space (sp0)) (T2Space (sp0)) fact285 fact315 h684
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact317 : ¬(CompactSpace (sp0)) := by
  have h686 : ((CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (sp0)) ↔ (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h685 : ¬(CompactSpace (sp0)) := propLogic53 (CompactSpace (sp0)) (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact170 h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact318 : PreconnectedSpace (sp0) := by
  have h688 : (TopologyByExample.PathPreconnectedSpace (sp0)) → (PreconnectedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (sp0) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (sp0))
  have h687 : PreconnectedSpace (sp0) := propLogic7 (PreconnectedSpace (sp0)) (TopologyByExample.PathPreconnectedSpace (sp0)) fact311 h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact319 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h690 : (TopologicalSpace.MetrizableSpace (sp0)) → (T2Space (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp0) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp0))
  have h689 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic9 (TopologicalSpace.MetrizableSpace (sp0)) (T2Space (sp0)) fact315 h690
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact320 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h692 : ((TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (sp1)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h691 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic53 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact145 h692
  exact h691
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact321 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h694 : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (sp1)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h693 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic53 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact147 h694
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact322 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h696 : ((TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (sp1)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h695 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic27 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact150 h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact323 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := by
  have h698 : ((TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (sp1)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h697 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) := propLogic53 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact144 h698
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact324 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h700 : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (sp1)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h699 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic53 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact156 h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact325 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h702 : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (sp1)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h701 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic53 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) fact146 h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact326 : CompactSpace (sp1) := by
  have h706 : (((CompactSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (sp1))))
  have h705 : CompactSpace (sp1) := propLogic54 (CompactSpace (sp1)) h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact327 : T0Space (sp1) := by
  have h708 : ((T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (sp1)) ↔ (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h707 : T0Space (sp1) := propLogic27 (T0Space (sp1)) (T0Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact162 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact328 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h712 : (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h711 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic24 (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (T1Space TopologyByExample.Spaces.SharpLayeredSpace.X) fact152 fact167 h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact329 : ¬(TopologyByExample.DSpace (sp1)) := by
  have h713 : ((TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (sp1)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h710 : ¬(TopologyByExample.DSpace (sp1)) := propLogic53 (TopologyByExample.DSpace (sp1)) (TopologyByExample.DSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact328 h713
  exact h710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact330 : ¬(T1Space (sp1)) := by
  have h714 : (T1Space (sp1)) → (TopologyByExample.DSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : T1Space (sp1) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (sp1))
  have h709 : ¬(T1Space (sp1)) := propLogic2 (TopologyByExample.DSpace (sp1)) (T1Space (sp1)) fact329 h714
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact331 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := by
  have h715 : (CompactSpace (sp1)) → (T0Space (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : CompactSpace (sp1) := h1
    let : T0Space (sp1) := h2
    let : TopologyByExample.OpenOrbitsSpace (sp1) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (sp1))
  have h704 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) := propLogic25 (CompactSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact326 fact327 fact330 h715
  exact h704
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact332 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h716 : (TopologyByExample.HomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.HomogeneousSpace (sp1) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h703 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic9 (TopologyByExample.HomogeneousSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp1)) fact331 h716
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h718 : (T0Space (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) → (T1Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (sp1))
  have h717 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic5 (TopologyByExample.BihomogeneousSpace (sp1)) (T0Space (sp1)) (T1Space (sp1)) fact327 fact330 h718
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact334 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h720 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (TopologyByExample.BihomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp1))
  have h719 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) fact333 h720
  exact h719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact335 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h723 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h722 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic54 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) h723
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact336 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := by
  have h726 : (((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-biconnected-reflection» (X := X) : ((PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.BiconnectedSpace (sp1)) → (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h725 : ¬(TopologyByExample.BiconnectedSpace (sp1)) := propLogic153 (TopologyByExample.BiconnectedSpace (sp1)) (TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact173 fact298 h726
  exact h725
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact337 : ¬(Subsingleton (sp1)) := by
  have h727 : (Subsingleton (sp1)) → (TopologyByExample.BiconnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : Subsingleton (sp1) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (sp1))
  have h724 : ¬(Subsingleton (sp1)) := propLogic2 (TopologyByExample.BiconnectedSpace (sp1)) (Subsingleton (sp1)) fact336 h727
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact338 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h728 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) → (Subsingleton (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (sp1))
  have h721 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic76 (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (Subsingleton (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact335 fact337 h728
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact339 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h730 : ((TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h729 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic27 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact159 h730
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact340 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h732 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.OpenOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp1))
  have h731 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic2 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) fact331 h732
  exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact341 : Countable (sp1) := by
  have h735 : ((Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (sp1)) ↔ (Countable TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h734 : Countable (sp1) := propLogic27 (Countable (sp1)) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 h735
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact342 : ¬(TopologyByExample.ScatteredSpace (sp1)) := by
  have h738 : ((TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (sp1)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h737 : ¬(TopologyByExample.ScatteredSpace (sp1)) := propLogic53 (TopologyByExample.ScatteredSpace (sp1)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact281 h738
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact343 : ¬(DiscreteTopology (sp1)) := by
  have h739 : (DiscreteTopology (sp1)) → (TopologyByExample.ScatteredSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : DiscreteTopology (sp1) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (sp1))
  have h736 : ¬(DiscreteTopology (sp1)) := propLogic9 (DiscreteTopology (sp1)) (TopologyByExample.ScatteredSpace (sp1)) fact342 h739
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact344 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h740 : (Countable (sp1)) → (¬(DiscreteTopology (sp1))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1))) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : Countable (sp1) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)))
  have h733 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic29 (Countable (sp1)) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp1)) fact341 fact343 h740
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact345 : LocallyPathConnectedSpace (sp1) := by
  have h744 : ((LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (sp1)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h743 : LocallyPathConnectedSpace (sp1) := propLogic27 (LocallyPathConnectedSpace (sp1)) (LocallyPathConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact312 h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact346 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := by
  have h748 : (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-cardinality-less-than-c» (X := X) : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum)
  have h747 : Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum := propLogic7 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (Countable TopologyByExample.Spaces.SharpLayeredSpace.X) fact148 h748
  exact h747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact347 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h749 : (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) → (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h746 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic76 (Cardinal.mk TopologyByExample.Spaces.SharpLayeredSpace.X < Cardinal.continuum) (DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact346 fact163 h749
  exact h746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
  have h750 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (sp1)) → (TopologyByExample.ArcConnectedSpace (sp1))))
  have h745 : ¬(TopologyByExample.LocallyArcConnectedSpace (sp1)) := propLogic227 (TopologyByExample.ArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace (sp1)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact347 h750
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact349 : ¬(T2Space (sp1)) := by
  have h751 : (T2Space (sp1)) → (LocallyPathConnectedSpace (sp1)) → (TopologyByExample.LocallyArcConnectedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T2Space (sp1) := h1
    let : LocallyPathConnectedSpace (sp1) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (sp1))
  have h742 : ¬(T2Space (sp1)) := propLogic40 (TopologyByExample.LocallyArcConnectedSpace (sp1)) (LocallyPathConnectedSpace (sp1)) (T2Space (sp1)) fact345 fact348 h751
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact350 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h752 : (T0Space (sp1)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (T2Space (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : T0Space (sp1) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp1))
  have h741 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic5 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (T0Space (sp1)) (T2Space (sp1)) fact327 fact349 h752
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact351 : PreconnectedSpace (sp1) := by
  have h754 : (((PreconnectedSpace (sp1)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (sp1))))
  have h753 : PreconnectedSpace (sp1) := propLogic54 (PreconnectedSpace (sp1)) h754
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact352 : ¬(ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h759 : (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h758 : ¬(ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic40 (CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact168 fact170 h759
  exact h758
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact353 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
  have h760 : (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) → (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    intro h1
    let : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X := h1
    exact («conditional_rule.hereditarily-paracompact-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)
  have h757 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) := propLogic9 (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) (ParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact352 h760
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact354 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
  have h761 : (((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-hereditarily-paracompact-reflection» (X := X) : ((TopologyByExample.HereditarilyParacompactSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)))
  have h756 : ¬(TopologyByExample.HereditarilyParacompactSpace (sp1)) := propLogic55 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) fact353 h761
  exact h756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact355 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h762 : (TopologicalSpace.MetrizableSpace (sp1)) → (TopologyByExample.HereditarilyParacompactSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp1) := h1
    exact («conditional_rule.metrizable-implies-hereditarily-paracompact» (X := X) : TopologyByExample.HereditarilyParacompactSpace (sp1))
  have h755 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic2 (TopologyByExample.HereditarilyParacompactSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp1)) fact354 h762
  exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact356 : ¬(Finite (sp1)) := by
  have h764 : ((Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SharpLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (sp1)) ↔ (Finite TopologyByExample.Spaces.SharpLayeredSpace.X))
  have h763 : ¬(Finite (sp1)) := propLogic53 (Finite (sp1)) (Finite TopologyByExample.Spaces.SharpLayeredSpace.X) fact154 h764
  exact h763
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
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact28, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact39, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact37, fact51, fact40, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact28) (dec_true fact30) (dec_true fact31) (dec_true fact32) (dec_true fact33) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact39) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_false fact37) (dec_true fact51) (dec_false fact40) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact53, realises44⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact65, fact66, fact67, fact71, fact72, fact73, fact74, fact78, fact79, fact64, fact80, fact69, fact84, fact85, fact86, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_true fact59) (dec_false fact61) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_false fact74) (dec_false fact78) (dec_false fact79) (dec_false fact64) (dec_false fact80) (dec_false fact69) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, fact62, realises48⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact98, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact96, fact110, fact99, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact98) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_false fact96) (dec_true fact110) (dec_false fact99) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact112, realises52⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared00.fact261, Shared00.fact275, Shared00.fact276, Shared00.fact262, Shared00.fact288, Shared00.fact265, fact113, fact114, fact115, fact116, Shared00.fact280, Shared00.fact285, Shared00.fact283, Shared00.fact287, Shared00.fact274, fact117, Shared00.fact278, Shared00.fact264, Shared00.fact263, Shared00.fact268, Shared00.fact284, Shared00.fact277, Shared00.fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared00.fact261) (dec_true Shared00.fact275) (dec_true Shared00.fact276) (dec_true Shared00.fact262) (dec_true Shared00.fact288) (dec_true Shared00.fact265) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false Shared00.fact280) (dec_false Shared00.fact285) (dec_true Shared00.fact283) (dec_false Shared00.fact287) (dec_false Shared00.fact274) (dec_false fact117) (dec_true Shared00.fact278) (dec_true Shared00.fact264) (dec_true Shared00.fact263) (dec_true Shared00.fact268) (dec_true Shared00.fact284) (dec_false Shared00.fact277) (dec_false Shared00.fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared00.fact286, realises53⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact118, fact119, fact120, fact121, fact122, fact124, fact125, fact126, fact129, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact127, fact141, fact130, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact129) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_true fact139) (dec_true fact140) (dec_false fact127) (dec_true fact141) (dec_false fact130) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact143, realises62⟩
-- 00100010011100000001000: sharp-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SharpLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.SharpLayeredSpace.X)) := ⟨fact145, fact147, fact150, fact144, fact156, fact146, fact151, fact157, fact158, fact149, fact159, fact152, fact161, fact164, fact165, fact166, fact167, fact169, fact170, fact173, fact174, fact163, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.Spaces.SharpLayeredSpace.X) = (fun i ↦ (527940 : Nat).testBit i.val) :=
  Core.mk_realises 527940 (dec_false fact145) (dec_false fact147) (dec_true fact150) (dec_false fact144) (dec_false fact156) (dec_false fact146) (dec_true fact151) (dec_false fact157) (dec_false fact158) (dec_true fact149) (dec_true fact159) (dec_true fact152) (dec_false fact161) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_false fact170) (dec_true fact173) (dec_false fact174) (dec_false fact163) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527940 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SharpLayeredSpace.X), inferInstance, fact162, realises78⟩
-- 00000000001010001100000: sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (¬(TopologyByExample.RigidSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SequentialFan)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SequentialFan) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SequentialFan)) ∧ (T1Space TopologyByExample.SequentialFan) ∧ (T2Space TopologyByExample.SequentialFan) ∧ (¬(CompactSpace TopologyByExample.SequentialFan)) ∧ (¬(PreconnectedSpace TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.SequentialFan)) ∧ (¬(DiscreteTopology TopologyByExample.SequentialFan)) ∧ (¬(Finite TopologyByExample.SequentialFan)) := ⟨fact180, fact181, fact186, fact190, fact191, fact197, fact199, fact200, fact201, fact202, fact176, fact203, fact204, fact205, fact206, fact208, fact189, fact210, fact212, fact214, fact215, fact198, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow (TopologyByExample.SequentialFan) = (fun i ↦ (201728 : Nat).testBit i.val) :=
  Core.mk_realises 201728 (dec_false fact180) (dec_false fact181) (dec_false fact186) (dec_false fact190) (dec_false fact191) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact176) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_true fact189) (dec_true fact210) (dec_false fact212) (dec_false fact214) (dec_false fact215) (dec_false fact198) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SequentialFan), inferInstance, fact188, realises102⟩
-- 00000000001101000000000: sum(discrete-naturals, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact216, fact217, fact218, fact219, fact220, fact221, fact225, fact228, fact231, fact233, fact234, fact235, fact236, fact237, fact241, fact243, fact227, fact244, fact245, fact229, fact246, fact232, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact225) (dec_false fact228) (dec_false fact231) (dec_false fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_false fact241) (dec_false fact243) (dec_false fact227) (dec_false fact244) (dec_false fact245) (dec_false fact229) (dec_false fact246) (dec_false fact232) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact226, realises107⟩
-- 00000000001111000000000: sum(one-point-space, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℝ)))) := ⟨fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact257, fact260, fact262, fact263, fact264, fact265, fact266, fact267, fact269, fact256, fact270, fact271, fact258, fact272, fact261, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact257) (dec_false fact260) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_false fact269) (dec_false fact256) (dec_false fact270) (dec_false fact271) (dec_false fact258) (dec_false fact272) (dec_false fact261) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact255, realises115⟩
-- 00100000001010000001000: closed-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact284, fact292, fact293, fact301, fact302, fact308, fact294, fact309, fact310, fact316, fact291, fact315, fact317, fact318, fact319, fact283, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (529412 : Nat).testBit i.val) :=
  Core.mk_realises 529412 (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact284) (dec_false fact292) (dec_false fact293) (dec_false fact301) (dec_true fact302) (dec_false fact308) (dec_true fact294) (dec_false fact309) (dec_false fact310) (dec_false fact316) (dec_false fact291) (dec_false fact315) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact283) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529412 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact285, realises166⟩
-- 00100000001010000011000: open-extension(sharp-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact332, fact333, fact334, fact338, fact339, fact331, fact335, fact340, fact344, fact350, fact330, fact349, fact326, fact351, fact355, fact343, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)) = (fun i ↦ (791556 : Nat).testBit i.val) :=
  Core.mk_realises 791556 (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact338) (dec_true fact339) (dec_false fact331) (dec_true fact335) (dec_false fact340) (dec_false fact344) (dec_false fact350) (dec_false fact330) (dec_false fact349) (dec_true fact326) (dec_true fact351) (dec_false fact355) (dec_false fact343) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791556 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.SharpLayeredSpace.X)), inferInstance, fact327, realises167⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
