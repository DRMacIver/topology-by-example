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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))
private noncomputable abbrev sp1 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp2 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)
private noncomputable abbrev sp3 := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)
private noncomputable abbrev sp4 := (TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)
private noncomputable abbrev sp5 := ℕ → (TopologyByExample.CantorCubeTwoToC.Space)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic86 _ _ _ Shared02.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic86 _ _ _ Shared02.fact183 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic86 _ _ _ Shared02.fact178 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic86 _ _ _ Shared02.fact160 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic86 _ _ _ Shared02.fact159 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic14 _ _ _ Shared02.fact171 Shared02.fact207 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty Bool := by
  have h15 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h15
  have h14 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h15
    exact (inferInstance))
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty Circle := by
  have h17 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h17
private theorem fact8 : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have _h16 : Nonempty Bool := condition6
  have _h18 : Nonempty Circle := condition7
  propLogic122 _ _ _ _ _ Shared03.fact93 Shared03.fact94 fact5 Shared00.fact119 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nontrivial Circle := by
  have h22 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h22
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h21 : Nonempty Bool := condition6
  have _h23 : Nontrivial Circle := condition9
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact118 Shared02.fact166 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact12 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h29 : Nonempty Bool := condition6
  have _h30 : Nonempty Circle := condition7
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic91 _ _ _ Shared02.fact213 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact14 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic90 _ _ _ fact12 fact13 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact15 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic91 _ _ _ Shared02.fact175 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic92 _ _ _ fact12 fact15 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic19 _ _ _ Shared03.fact102 Shared02.fact173 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact108 Shared00.fact127 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic100 _ _ _ Shared03.fact103 Shared02.fact188 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact107 Shared00.fact126 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic19 _ _ _ Shared03.fact98 Shared02.fact176 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact23 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact116 Shared02.fact208 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact115 Shared02.fact207 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact25 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact92 Shared02.fact171 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact106 Shared02.fact194 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic91 _ _ _ Shared02.fact181 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared03.fact114 Shared02.fact201 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic110 _ _ _ Shared02.fact192 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact30 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic110 _ _ _ Shared02.fact183 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic110 _ _ _ Shared02.fact178 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic110 _ _ _ Shared02.fact160 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic110 _ _ _ Shared02.fact159 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty Unit := by
  have h74 : Nonempty Unit := inferInstance
  exact h74
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h75 : Nonempty Unit := condition34
  have _h76 : Nonempty Circle := condition7
  propLogic134 _ _ _ _ _ Shared03.fact199 Shared03.fact197 fact5 Shared00.fact119 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h79 : Nonempty Unit := condition34
  have _h80 : Nontrivial Circle := condition9
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact218 Shared02.fact166 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic9 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact38 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h86 : Nonempty Unit := condition34
  have _h87 : Nonempty Circle := condition7
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact39 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic113 _ _ _ Shared02.fact213 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic90 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic113 _ _ _ Shared02.fact175 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic92 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic80 _ _ _ Shared03.fact205 Shared02.fact173 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact209 Shared00.fact127 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h101 : Nonempty Unit := condition34
  have _h102 : Nonempty Circle := condition7
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 Shared00.fact119 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact213 Shared00.fact126 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic80 _ _ _ Shared03.fact200 Shared02.fact176 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic9 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact49 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact216 Shared02.fact208 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact215 Shared02.fact207 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact196 Shared02.fact171 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact208 Shared02.fact194 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic113 _ _ _ Shared02.fact181 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic105 _ _ _ Shared03.fact214 Shared02.fact201 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h123 : Nonempty Bool := condition6
  have _h124 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact192 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h127 : Nonempty Bool := condition6
  have _h128 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact183 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h131 : Nonempty Bool := condition6
  have _h132 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact178 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h135 : Nonempty Bool := condition6
  have _h136 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact160 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h139 : Nonempty Bool := condition6
  have _h140 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact159 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : CompactSpace ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact92 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : T2Space ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact115 Shared02.fact207 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic14 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact63 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact104 Shared00.fact118 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact91 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact65 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h154 : Nonempty Bool := condition6
  have _h155 : Nonempty Circle := condition7
  propLogic89 _ _ _ Shared03.fact97 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact66 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h158 : Nonempty Bool := condition6
  have _h159 : Nonempty Circle := condition7
  propLogic91 _ _ _ Shared02.fact213 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic90 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic57 _ _ _ _ Shared02.fact171 Shared02.fact194 Shared02.fact175 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h165 : Nonempty Bool := condition6
  have _h166 : Nonempty Circle := condition7
  propLogic117 _ _ _ _ _ Shared00.fact118 fact68 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact102 Shared02.fact173 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact71 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact108 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h173 : Nonempty Bool := condition6
  have _h174 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact188 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic135 _ _ _ _ _ Shared03.fact93 Shared00.fact126 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic136 _ _ _ _ _ Shared03.fact93 Shared02.fact176 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact88 Shared02.fact157 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : T1Space ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact116 Shared02.fact208 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact106 Shared02.fact194 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h187 : Nonempty Bool := condition6
  propLogic55 _ _ Shared02.fact175 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : ¬(Finite ((Bool) × (Circle))) :=
  have _h190 : Nonempty Bool := condition6
  have _h191 : Nonempty Circle := condition7
  propLogic91 _ _ _ Shared02.fact181 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact80 : T0Space ((Bool) × (Circle)) :=
  propLogic19 _ _ _ Shared03.fact114 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact82 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact83 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact84 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic6 _ _ Shared03.fact97 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact85 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic92 _ _ _ fact84 Shared00.fact52 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact86 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact87 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic96 _ _ _ Shared02.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact88 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic137 _ _ _ fact87 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact89 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic96 _ _ _ Shared02.fact145 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact90 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic137 _ _ _ fact89 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact91 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic96 _ _ _ Shared02.fact143 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact92 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic137 _ _ _ fact91 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact93 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic96 _ _ _ Shared02.fact130 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact94 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic137 _ _ _ fact93 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact95 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic86 _ _ _ Shared00.fact71 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact96 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic137 _ _ _ fact95 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact97 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic95 _ _ _ Shared02.fact156 Shared00.fact95 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact98 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic95 _ _ _ Shared02.fact122 Shared00.fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact99 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic95 _ _ _ Shared02.fact123 Shared00.fact59 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact100 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic14 _ _ _ fact98 fact99 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition101 : Nontrivial TopologyByExample.RigidDendrite := by
  have h230 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h233 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition103 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h234 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition102
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h234
  have h232 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h232
private theorem fact104 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h231 : Nontrivial TopologyByExample.RigidDendrite := condition101
  have _h235 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition103
  propLogic138 _ _ _ _ _ Shared00.fact268 fact97 Shared00.fact265 fact100 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact105 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h238 : Nontrivial TopologyByExample.RigidDendrite := condition101
  have _h239 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition103
  propLogic139 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact268 fact97 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact106 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty TopologyByExample.RigidDendrite := by
  have h245 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h245
private theorem fact108 : ¬(PreconnectedSpace (sp0)) :=
  have _h246 : Nonempty TopologyByExample.RigidDendrite := condition107
  have _h247 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition103
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact109 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic140 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact110 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact108 fact109 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact111 : ¬(DiscreteTopology (sp0)) :=
  propLogic140 _ _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact112 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact108 fact111 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact113 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h257 : Nontrivial TopologyByExample.RigidDendrite := condition101
  have _h258 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition103
  propLogic93 _ _ _ _ Shared00.fact268 fact97 Shared00.fact280 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact114 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic140 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact115 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h263 : Nontrivial TopologyByExample.RigidDendrite := condition101
  have _h264 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition103
  propLogic94 _ _ _ _ Shared00.fact268 fact97 Shared00.fact283 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact116 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic140 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact117 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic89 _ _ _ Shared02.fact141 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact118 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic141 _ _ _ fact117 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact119 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic66 _ _ fact118 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact120 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact106 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact121 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic95 _ _ _ Shared02.fact153 Shared00.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact122 : T1Space (sp0) :=
  propLogic142 _ _ _ Shared00.fact278 fact121 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact123 : T2Space (sp0) :=
  propLogic142 _ _ _ Shared00.fact264 fact99 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact124 : CompactSpace (sp0) :=
  propLogic142 _ _ _ Shared00.fact263 fact98 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact125 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic89 _ _ _ Shared02.fact149 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact126 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic141 _ _ _ fact125 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact127 : ¬(Finite (sp0)) :=
  propLogic140 _ _ _ Shared00.fact279 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact128 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic95 _ _ _ Shared02.fact154 Shared00.fact50 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact129 : T0Space (sp0) :=
  propLogic142 _ _ _ Shared00.fact286 fact128 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact130 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic102 _ _ _ Shared02.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact131 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared02.fact145 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact132 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared02.fact143 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact133 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ Shared02.fact130 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact134 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic110 _ _ _ Shared02.fact159 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact135 : CompactSpace (sp2) :=
  propLogic105 _ _ _ Shared02.fact122 Shared02.fact171 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact136 : T2Space (sp2) :=
  propLogic105 _ _ _ Shared02.fact123 Shared02.fact207 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact137 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic14 _ _ _ fact135 fact136 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h311 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition102
  have _h312 : Nontrivial Circle := condition9
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact156 Shared02.fact166 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact139 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact138 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact140 : ¬(PreconnectedSpace (sp2)) :=
  have _h318 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition102
  have _h319 : Nonempty Circle := condition7
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact141 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic113 _ _ _ Shared02.fact213 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact142 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact140 fact141 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact143 : ¬(DiscreteTopology (sp2)) :=
  propLogic104 _ _ _ Shared02.fact144 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact144 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact140 fact143 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact145 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic80 _ _ _ Shared02.fact146 Shared02.fact173 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact146 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic105 _ _ _ Shared02.fact150 Shared00.fact127 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact147 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic106 _ _ _ Shared02.fact147 Shared02.fact188 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact148 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic105 _ _ _ Shared02.fact152 Shared00.fact126 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact149 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic80 _ _ _ Shared02.fact142 Shared02.fact176 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact150 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact139 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact151 : T1Space (sp2) :=
  propLogic105 _ _ _ Shared02.fact153 Shared02.fact208 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact152 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic104 _ _ _ Shared02.fact149 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact153 : ¬(Finite (sp2)) :=
  propLogic104 _ _ _ Shared02.fact129 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact154 : T0Space (sp2) :=
  propLogic105 _ _ _ Shared02.fact154 Shared02.fact201 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact155 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic96 _ _ _ Shared02.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact156 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic96 _ _ _ Shared02.fact106 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact157 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic96 _ _ _ Shared02.fact104 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact158 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic96 _ _ _ Shared02.fact95 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact159 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic86 _ _ _ Shared00.fact192 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact160 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic86 _ _ _ Shared00.fact174 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition161 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h361 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition162 : Nonempty ℚ := by
  have h363 : Nonempty ℚ := inferInstance
  exact h363
private theorem fact163 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h362 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition161
  have _h364 : Nonempty ℚ := condition162
  propLogic143 _ _ _ _ _ Shared02.fact111 Shared00.fact184 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact164 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact163 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact165 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact166 : ¬(PreconnectedSpace (sp3)) :=
  have _h372 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition161
  have _h373 : Nonempty ℚ := condition162
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact167 : ¬(DiscreteTopology (sp3)) :=
  propLogic89 _ _ _ Shared02.fact105 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact168 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact166 fact167 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact169 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic19 _ _ _ Shared02.fact107 Shared00.fact179 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact170 : TopologyByExample.OpenOrbitsSpace (sp3) :=
  propLogic95 _ _ _ Shared02.fact114 Shared00.fact187 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact171 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic100 _ _ _ Shared02.fact108 Shared00.fact183 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact172 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) :=
  propLogic95 _ _ _ Shared02.fact118 Shared00.fact186 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact173 : TopologyByExample.NowhereLocallyCompactSpace ℚ :=
  propLogic144 _ _ _ Shared00.fact178 Shared00.fact172 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (ℚ)) (h2 := h2))
private theorem fact174 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic145 _ _ _ _ _ _ _ _ _ _ Shared02.fact117 Shared00.fact188 Shared02.fact111 fact173 Shared00.fact177 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact175 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact164 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact176 : T1Space (sp3) :=
  propLogic95 _ _ _ Shared02.fact119 Shared00.fact190 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact177 : T2Space (sp3) :=
  propLogic95 _ _ _ Shared02.fact89 Shared00.fact189 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact178 : ¬(CompactSpace (sp3)) :=
  propLogic91 _ _ _ Shared00.fact173 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact179 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic89 _ _ _ Shared02.fact113 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact180 : ¬(Finite (sp3)) :=
  propLogic89 _ _ _ Shared02.fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact181 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared02.fact120 Shared00.fact191 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact182 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic86 _ _ _ Shared00.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact183 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared00.fact72 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact184 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared00.fact69 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact185 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared00.fact53 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact186 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ Shared00.fact71 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition187 : Nontrivial TopologyByExample.FourPointCrown := by
  have h415 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition188 : Nonempty (ℕ → Bool) := by
  have h417 : Nonempty (ℕ → Bool) := inferInstance
  exact h417
private theorem fact189 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h416 : Nontrivial TopologyByExample.FourPointCrown := condition187
  have _h418 : Nonempty (ℕ → Bool) := condition188
  propLogic115 _ _ _ _ _ Shared00.fact147 Shared00.fact95 Shared00.fact141 Shared00.fact60 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h421 : Nontrivial TopologyByExample.FourPointCrown := condition187
  have _h422 : Nonempty (ℕ → Bool) := condition188
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact147 Shared00.fact95 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact191 : T0Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact142 Shared00.fact50 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact192 : ¬(T1Space (sp4)) :=
  propLogic89 _ _ _ Shared00.fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ _ fact191 fact192 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition194 : Nonempty TopologyByExample.FourPointCrown := by
  have h432 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h432
private theorem fact195 : ¬(PreconnectedSpace (sp4)) :=
  have _h433 : Nonempty TopologyByExample.FourPointCrown := condition194
  have _h434 : Nonempty (ℕ → Bool) := condition188
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact161 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact197 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact195 fact196 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact198 : ¬(DiscreteTopology (sp4)) :=
  propLogic91 _ _ _ Shared00.fact52 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact199 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact195 fact198 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact200 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic19 _ _ _ Shared00.fact153 Shared00.fact73 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact201 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact155 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact202 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic100 _ _ _ Shared00.fact154 Shared00.fact75 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact203 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact159 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact204 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic146 _ _ _ _ _ _ _ Shared00.fact158 Shared00.fact87 Shared00.fact157 Shared00.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact205 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact146 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact206 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact205 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact207 : ¬(T2Space (sp4)) :=
  propLogic89 _ _ _ Shared00.fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact208 : CompactSpace (sp4) :=
  propLogic95 _ _ _ Shared00.fact140 Shared00.fact56 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact209 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact151 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact210 : ¬(Finite (sp4)) :=
  propLogic91 _ _ _ Shared00.fact70 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact211 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic86 _ _ _ Shared02.fact151 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact212 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic86 _ _ _ Shared02.fact145 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact213 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic86 _ _ _ Shared02.fact143 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact214 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic86 _ _ _ Shared02.fact130 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact215 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition216 : Nontrivial (CofiniteTopology ℕ) := by
  have h477 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h477
  have h476 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h477
    exact (inferInstance))
  exact h476
private theorem fact217 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h478 : Nontrivial (CofiniteTopology ℕ) := condition216
  have _h479 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition102
  propLogic115 _ _ _ _ _ Shared01.fact14 Shared02.fact156 Shared01.fact7 Shared02.fact131 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact218 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h482 : Nontrivial (CofiniteTopology ℕ) := condition216
  have _h483 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition102
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 Shared02.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact219 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact218 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty (CofiniteTopology ℕ) := by
  have h490 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h490
  have h489 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h490
    exact (inferInstance))
  exact h489
private theorem fact221 : ¬(PreconnectedSpace (sp1)) :=
  have _h491 : Nonempty (CofiniteTopology ℕ) := condition220
  have _h492 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition102
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact222 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact223 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact221 fact222 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact224 : ¬(DiscreteTopology (sp1)) :=
  propLogic91 _ _ _ Shared02.fact144 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact225 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact221 fact224 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact226 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic19 _ _ _ Shared01.fact19 Shared02.fact146 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact227 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic95 _ _ _ Shared01.fact18 Shared02.fact150 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact228 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic100 _ _ _ Shared01.fact20 Shared02.fact147 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact229 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic95 _ _ _ Shared01.fact0 Shared02.fact152 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact230 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic91 _ _ _ Shared02.fact141 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact231 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic66 _ _ fact230 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact232 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact233 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact232 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact234 : T1Space (sp1) :=
  propLogic95 _ _ _ Shared01.fact1 Shared02.fact153 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact235 : ¬(T2Space (sp1)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact236 : CompactSpace (sp1) :=
  propLogic95 _ _ _ Shared01.fact6 Shared02.fact122 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact237 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic91 _ _ _ Shared02.fact149 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact238 : ¬(Finite (sp1)) :=
  propLogic91 _ _ _ Shared02.fact129 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact239 : T0Space (sp1) :=
  propLogic95 _ _ _ Shared01.fact2 Shared02.fact154 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition240 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := by
  have h530 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nontrivial
  exact h530
private theorem fact241 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h531 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition240
  propLogic68 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact242 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h535 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition240
  propLogic67 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact243 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp5)))
private theorem fact244 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h539 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition240
  propLogic63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact245 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h542 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition240
  propLogic69 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact246 : CompactSpace (sp5) :=
  propLogic1 _ _ Shared02.fact122 («conditional_rule.countable-power-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact247 : T2Space (sp5) :=
  propLogic1 _ _ Shared02.fact123 («conditional_rule.countable-power-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact248 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic14 _ _ _ fact246 fact247 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact249 : TopologyByExample.HomogeneousSpace (sp5) :=
  propLogic0 _ _ Shared02.fact126 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact250 : TopologyByExample.BihomogeneousSpace (sp5) :=
  propLogic0 _ _ Shared02.fact125 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact251 : TotallySeparatedSpace (sp5) :=
  propLogic1 _ _ Shared02.fact155 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact252 : TopologyByExample.StronglyTwoHomogeneousSpace (sp5) :=
  propLogic13 _ _ _ fact251 fact249 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp5)))
private theorem fact253 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  have _h559 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition240
  propLogic70 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact254 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic7 _ _ fact249 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp5)))
private theorem fact255 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp5)))
private theorem fact256 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic11 _ _ Shared02.fact147 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact257 : ZeroDimensionalSpace (sp5) :=
  propLogic1 _ _ Shared02.fact134 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact258 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic13 _ _ _ fact257 fact255 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp5)))
private theorem fact259 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic6 _ _ Shared02.fact141 («conditional_rule.countable-power-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact260 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic66 _ _ fact259 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact261 : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) :=
  propLogic147 _ _ Shared02.fact124 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact262 : T1Space (sp5) :=
  propLogic1 _ _ Shared02.fact153 («conditional_rule.countable-power-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact263 : ¬(PreconnectedSpace (sp5)) :=
  propLogic6 _ _ Shared02.fact137 («conditional_rule.countable-power-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact264 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic6 _ _ Shared02.fact149 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact265 : ¬(Subsingleton TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ Shared02.fact144 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact266 : ¬(DiscreteTopology (sp5)) :=
  propLogic3 _ _ fact265 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact267 : ¬(SecondCountableTopology (sp5)) :=
  propLogic6 _ _ Shared02.fact128 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact268 : ¬(Finite (sp5)) :=
  propLogic9 _ _ fact267 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact269 : T0Space (sp5) :=
  propLogic1 _ _ Shared02.fact154 («conditional_rule.countable-power-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact270 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle))) :=
  have _h594 : Nonempty (ℕ → Bool) := condition188
  have _h595 : Nonempty Circle := condition7
  propLogic102 _ _ _ Shared00.fact88 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact271 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h598 : Nonempty (ℕ → Bool) := condition188
  have _h599 : Nonempty Circle := condition7
  propLogic102 _ _ _ Shared00.fact72 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact272 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h602 : Nonempty (ℕ → Bool) := condition188
  have _h603 : Nonempty Circle := condition7
  propLogic102 _ _ _ Shared00.fact69 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact273 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h606 : Nonempty (ℕ → Bool) := condition188
  have _h607 : Nonempty Circle := condition7
  propLogic102 _ _ _ Shared00.fact53 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact274 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h610 : Nonempty (ℕ → Bool) := condition188
  have _h611 : Nonempty Circle := condition7
  propLogic102 _ _ _ Shared00.fact71 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact275 : CompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact56 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact276 : T2Space ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact59 Shared02.fact207 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact277 : TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × (Circle)) :=
  propLogic14 _ _ _ fact275 fact276 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((ℕ → Bool) × (Circle))))
private theorem fact278 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact68 Shared00.fact118 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact279 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ fact82 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact280 : ¬(PreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h625 : Nonempty (ℕ → Bool) := condition188
  have _h626 : Nonempty Circle := condition7
  propLogic104 _ _ _ fact84 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact281 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle))) :=
  have _h629 : Nonempty (ℕ → Bool) := condition188
  have _h630 : Nonempty Circle := condition7
  propLogic113 _ _ _ Shared02.fact213 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact282 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic90 _ _ _ fact280 fact281 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → Bool) × (Circle))) (h2 := h2))
private theorem fact283 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  have _h634 : Nonempty (ℕ → Bool) := condition188
  have _h635 : Nonempty Circle := condition7
  propLogic124 _ _ _ _ _ Shared00.fact68 fact85 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact284 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact73 Shared02.fact173 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact285 : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact82 Shared00.fact127 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact286 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × (Circle))) :=
  have _h642 : Nonempty (ℕ → Bool) := condition188
  have _h643 : Nonempty Circle := condition7
  propLogic102 _ _ _ Shared00.fact75 («conditional_rule.product-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact287 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact62 Shared00.fact104 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact288 : SecondCountableTopology ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact87 Shared02.fact196 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact289 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ Shared03.fact88 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
private theorem fact290 : RegularSpace Bool :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
private theorem fact291 : RegularSpace (ℕ → Bool) :=
  propLogic1 _ _ fact290 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact292 : RegularSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ fact291 Shared00.fact129 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact293 : BaireSpace (ℕ → Bool) :=
  propLogic7 _ _ Shared00.fact62 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact294 : BaireSpace ((ℕ → Bool) × (Circle)) :=
  have _h662 : Nonempty (ℕ → Bool) := condition188
  have _h663 : Nonempty Circle := condition7
  propLogic125 _ _ _ _ _ _ _ fact293 Shared00.fact125 Shared00.fact137 («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact295 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle))) :=
  have _h666 : Nonempty (ℕ → Bool) := condition188
  have _h667 : Nonempty Circle := condition7
  propLogic110 _ _ _ Shared02.fact211 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact296 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h670 : Nonempty (ℕ → Bool) := condition188
  have _h671 : Nonempty Circle := condition7
  propLogic104 _ _ _ Shared00.fact80 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact297 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic126 _ _ _ _ _ _ _ _ fact276 fact288 fact278 fact292 fact294 fact295 fact296 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → Bool) × (Circle))) (h7 := h7))
private theorem fact298 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic32 _ _ _ fact287 fact297 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := ((ℕ → Bool) × (Circle))))
private theorem fact299 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ fact81 Shared02.fact157 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact300 : T1Space ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact92 Shared02.fact208 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact301 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact81 Shared02.fact194 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact302 : ¬(DiscreteTopology ((ℕ → Bool) × (Circle))) :=
  have _h682 : Nonempty Circle := condition7
  propLogic55 _ _ Shared00.fact52 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact303 : ¬(Finite ((ℕ → Bool) × (Circle))) :=
  have _h685 : Nonempty (ℕ → Bool) := condition188
  have _h686 : Nonempty Circle := condition7
  propLogic104 _ _ _ Shared00.fact70 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact304 : T0Space ((ℕ → Bool) × (Circle)) :=
  propLogic80 _ _ _ Shared00.fact50 Shared02.fact201 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (Circle)))
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact8, fact10, fact11, fact14, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact12, fact26, fact15, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact8) (dec_false fact10) (dec_false fact11) (dec_false fact14) (dec_false fact16) (dec_true fact17) (dec_true fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_true fact23) (dec_true fact24) (dec_true fact25) (dec_false fact12) (dec_true fact26) (dec_false fact15) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact28, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact29, fact30, fact31, fact32, fact33, fact35, fact36, fact37, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact38, fact52, fact41, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact35) (dec_false fact36) (dec_false fact37) (dec_false fact40) (dec_false fact42) (dec_true fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_false fact38) (dec_true fact52) (dec_false fact41) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact54, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact55, fact56, fact57, fact58, fact59, fact62, fact63, fact64, fact67, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact61, fact60, fact65, fact77, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_false fact67) (dec_false fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_true fact76) (dec_true fact61) (dec_true fact60) (dec_false fact65) (dec_true fact77) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact80, realises23⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared00.fact88, Shared00.fact72, Shared00.fact69, Shared00.fact53, Shared00.fact71, Shared00.fact60, Shared00.fact68, fact82, fact83, fact85, Shared00.fact73, Shared00.fact82, Shared00.fact75, Shared00.fact46, Shared00.fact64, fact81, Shared00.fact92, Shared00.fact59, Shared00.fact56, fact84, Shared00.fact81, Shared00.fact52, Shared00.fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared00.fact88) (dec_false Shared00.fact72) (dec_false Shared00.fact69) (dec_false Shared00.fact53) (dec_false Shared00.fact71) (dec_true Shared00.fact60) (dec_true Shared00.fact68) (dec_true fact82) (dec_true fact83) (dec_false fact85) (dec_true Shared00.fact73) (dec_true Shared00.fact82) (dec_false Shared00.fact75) (dec_true Shared00.fact46) (dec_true Shared00.fact64) (dec_true fact81) (dec_true Shared00.fact92) (dec_true Shared00.fact59) (dec_true Shared00.fact56) (dec_false fact84) (dec_true Shared00.fact81) (dec_false Shared00.fact52) (dec_false Shared00.fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared00.fact50, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared02.fact192, Shared02.fact183, Shared02.fact178, Shared02.fact160, Shared02.fact159, fact5, Shared00.fact118, Shared02.fact158, fact86, fact68, Shared02.fact173, Shared00.fact127, Shared02.fact188, Shared00.fact126, Shared02.fact176, Shared02.fact157, Shared02.fact208, Shared02.fact207, Shared02.fact171, Shared02.fact166, Shared02.fact194, Shared02.fact175, Shared02.fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared02.fact192) (dec_false Shared02.fact183) (dec_false Shared02.fact178) (dec_false Shared02.fact160) (dec_false Shared02.fact159) (dec_true fact5) (dec_true Shared00.fact118) (dec_true Shared02.fact158) (dec_true fact86) (dec_false fact68) (dec_true Shared02.fact173) (dec_true Shared00.fact127) (dec_false Shared02.fact188) (dec_true Shared00.fact126) (dec_true Shared02.fact176) (dec_true Shared02.fact157) (dec_true Shared02.fact208) (dec_true Shared02.fact207) (dec_true Shared02.fact171) (dec_true Shared02.fact166) (dec_true Shared02.fact194) (dec_false Shared02.fact175) (dec_false Shared02.fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared02.fact201, realises29⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact88, fact90, fact92, fact94, fact96, fact104, fact105, fact106, fact110, fact112, fact113, fact114, fact115, fact116, fact119, fact120, fact122, fact123, fact124, fact108, fact126, fact111, fact127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_false fact110) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_true fact119) (dec_false fact120) (dec_true fact122) (dec_true fact123) (dec_true fact124) (dec_false fact108) (dec_false fact126) (dec_false fact111) (dec_false fact127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact129, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact130, fact131, fact132, fact133, fact134, fact137, fact138, fact139, fact142, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact136, fact135, fact140, fact152, fact143, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact137) (dec_false fact138) (dec_false fact139) (dec_false fact142) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_true fact151) (dec_true fact136) (dec_true fact135) (dec_false fact140) (dec_false fact152) (dec_false fact143) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact154, realises72⟩
-- 00000000001101001100000: sum(cantor-cube-continuum, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact163, fact164, fact165, fact168, fact169, fact170, fact171, fact172, fact174, fact175, fact176, fact177, fact178, fact166, fact179, fact167, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)) = (fun i ↦ (207872 : Nat).testBit i.val) :=
  Core.mk_realises 207872 (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_true fact172) (dec_false fact174) (dec_false fact175) (dec_true fact176) (dec_true fact177) (dec_false fact178) (dec_false fact166) (dec_false fact179) (dec_false fact167) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (207872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)), inferInstance, fact181, realises109⟩
-- 00000100001000000010000: sum(four-point-crown, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) := ⟨fact182, fact183, fact184, fact185, fact186, fact189, fact190, fact193, fact197, fact199, fact200, fact201, fact202, fact203, fact204, fact206, fact192, fact207, fact208, fact195, fact209, fact198, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)) = (fun i ↦ (263200 : Nat).testBit i.val) :=
  Core.mk_realises 263200 (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact189) (dec_false fact190) (dec_false fact193) (dec_false fact197) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact206) (dec_false fact192) (dec_false fact207) (dec_true fact208) (dec_false fact195) (dec_false fact209) (dec_false fact198) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)), inferInstance, fact191, realises137⟩
-- 00000100001101101010000: sum(cofinite-naturals, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact211, fact212, fact213, fact214, fact215, fact217, fact218, fact219, fact223, fact225, fact226, fact227, fact228, fact229, fact231, fact233, fact234, fact235, fact236, fact221, fact237, fact224, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (355360 : Nat).testBit i.val) :=
  Core.mk_realises 355360 (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact223) (dec_false fact225) (dec_true fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_true fact231) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_true fact236) (dec_false fact221) (dec_false fact237) (dec_false fact224) (dec_false fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (355360 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact239, realises158⟩
-- 00000111101101111110000: countable-power(cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T1Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact241, fact243, fact242, fact244, fact245, fact248, fact249, fact250, fact252, fact253, fact254, fact255, fact256, fact258, fact260, fact261, fact262, fact247, fact246, fact263, fact264, fact266, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (519648 : Nat).testBit i.val) :=
  Core.mk_realises 519648 (dec_false fact241) (dec_false fact243) (dec_false fact242) (dec_false fact244) (dec_false fact245) (dec_true fact248) (dec_true fact249) (dec_true fact250) (dec_true fact252) (dec_false fact253) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_true fact258) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact247) (dec_true fact246) (dec_false fact263) (dec_false fact264) (dec_false fact266) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (519648 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact269, realises161⟩
-- 00000111001100011110100: product(cantor-set, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle))) ∧ (T1Space ((ℕ → Bool) × (Circle))) ∧ (T2Space ((ℕ → Bool) × (Circle))) ∧ (CompactSpace ((ℕ → Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (Circle))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle)))) ∧ (¬(Finite ((ℕ → Bool) × (Circle)))) := ⟨fact270, fact271, fact272, fact273, fact274, fact277, fact278, fact279, fact282, fact283, fact284, fact285, fact286, fact298, fact297, fact299, fact300, fact276, fact275, fact280, fact301, fact302, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((ℕ → Bool) × (Circle)) = (fun i ↦ (1543392 : Nat).testBit i.val) :=
  Core.mk_realises 1543392 (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_true fact277) (dec_true fact278) (dec_true fact279) (dec_false fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact298) (dec_false fact297) (dec_true fact299) (dec_true fact300) (dec_true fact276) (dec_true fact275) (dec_false fact280) (dec_true fact301) (dec_false fact302) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1543392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle)), inferInstance, fact304, realises193⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
