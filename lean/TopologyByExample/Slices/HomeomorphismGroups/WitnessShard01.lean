/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact59 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact57 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact44 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact43 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic0 _ _ _ Shared01.fact46 Shared01.fact69 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
private theorem fact6 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic1 _ _ Shared01.fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
private theorem fact7 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic11 _ _ _ fact6 Shared01.fact51 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty Bool := by
  have h19 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h19
  have h18 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h19
    exact (inferInstance))
  exact h18
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty Circle := by
  have h21 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h21
private theorem fact10 : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have _h20 : Nonempty Bool := condition8
  have _h22 : Nonempty Circle := condition9
  propLogic75 _ _ _ _ _ Shared03.fact5 Shared03.fact6 fact5 fact7 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nontrivial Circle := by
  have h26 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h26
private theorem fact12 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h25 : Nonempty Bool := condition8
  have _h27 : Nontrivial Circle := condition11
  propLogic76 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact28 Shared01.fact48 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic12 _ _ fact12 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact14 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h33 : Nonempty Bool := condition8
  have _h34 : Nonempty Circle := condition9
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact15 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic77 _ _ _ Shared01.fact72 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic59 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact17 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic77 _ _ _ Shared01.fact51 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic45 _ _ _ fact14 fact17 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic78 _ _ _ Shared03.fact14 Shared01.fact56 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
private theorem fact21 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
private theorem fact22 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact19 fact21 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic79 _ _ _ Shared03.fact15 Shared01.fact62 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic78 _ _ _ Shared03.fact18 fact20 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic78 _ _ _ Shared03.fact10 Shared01.fact52 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic12 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact27 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact26 Shared01.fact70 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact25 Shared01.fact69 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact4 Shared01.fact46 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact30 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact17 Shared01.fact64 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact31 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic77 _ _ _ Shared01.fact58 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact32 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic54 _ _ _ Shared03.fact24 Shared01.fact68 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic68 _ _ _ Shared01.fact66 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic68 _ _ _ Shared01.fact59 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic68 _ _ _ Shared01.fact57 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic68 _ _ _ Shared01.fact44 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic68 _ _ _ Shared01.fact43 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty Unit := by
  have h80 : Nonempty Unit := inferInstance
  exact h80
private theorem fact39 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h81 : Nonempty Unit := condition38
  have _h82 : Nonempty Circle := condition9
  propLogic80 _ _ _ _ _ Shared01.fact80 Shared01.fact78 fact5 fact7 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h85 : Nonempty Unit := condition38
  have _h86 : Nontrivial Circle := condition11
  propLogic81 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact98 Shared01.fact48 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact42 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h92 : Nonempty Unit := condition38
  have _h93 : Nonempty Circle := condition9
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact43 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic71 _ _ _ Shared01.fact72 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic59 _ _ _ fact42 fact43 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact45 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic71 _ _ _ Shared01.fact51 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic45 _ _ _ fact42 fact45 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact47 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic27 _ _ _ Shared01.fact86 Shared01.fact56 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic69 _ _ _ Shared01.fact89 fact21 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h107 : Nonempty Unit := condition38
  have _h108 : Nonempty Circle := condition9
  propLogic82 _ _ _ _ Shared01.fact80 Shared01.fact87 fact7 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic27 _ _ _ Shared01.fact93 fact20 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic27 _ _ _ Shared01.fact81 Shared01.fact52 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic12 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact53 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic69 _ _ _ Shared01.fact96 Shared01.fact70 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic69 _ _ _ Shared01.fact95 Shared01.fact69 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic69 _ _ _ Shared01.fact77 Shared01.fact46 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact56 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic69 _ _ _ Shared01.fact88 Shared01.fact64 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact57 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic71 _ _ _ Shared01.fact58 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact58 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic69 _ _ _ Shared01.fact94 Shared01.fact68 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h129 : Nonempty Bool := condition8
  have _h130 : Nonempty Circle := condition9
  propLogic53 _ _ _ Shared01.fact66 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h133 : Nonempty Bool := condition8
  have _h134 : Nonempty Circle := condition9
  propLogic53 _ _ _ Shared01.fact59 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h137 : Nonempty Bool := condition8
  have _h138 : Nonempty Circle := condition9
  propLogic53 _ _ _ Shared01.fact57 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h141 : Nonempty Bool := condition8
  have _h142 : Nonempty Circle := condition9
  propLogic53 _ _ _ Shared01.fact44 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact63 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h145 : Nonempty Bool := condition8
  have _h146 : Nonempty Circle := condition9
  propLogic53 _ _ _ Shared01.fact43 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : CompactSpace ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact4 Shared01.fact46 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact65 : T2Space ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact25 Shared01.fact69 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact66 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic0 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact67 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact16 fact6 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact68 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact2 Shared01.fact42 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact69 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h160 : Nonempty Bool := condition8
  have _h161 : Nonempty Circle := condition9
  propLogic62 _ _ _ Shared03.fact9 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h164 : Nonempty Bool := condition8
  have _h165 : Nonempty Circle := condition9
  propLogic77 _ _ _ Shared01.fact72 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact71 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic59 _ _ _ fact69 fact70 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact72 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic83 _ _ _ _ Shared01.fact67 Shared01.fact52 Shared01.fact51 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact73 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h171 : Nonempty Bool := condition8
  have _h172 : Nonempty Circle := condition9
  propLogic84 _ _ _ _ _ fact6 fact72 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact14 Shared01.fact56 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact19 fact21 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h179 : Nonempty Bool := condition8
  have _h180 : Nonempty Circle := condition9
  propLogic53 _ _ _ Shared01.fact62 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic85 _ _ _ _ _ Shared03.fact5 fact20 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic86 _ _ _ _ _ Shared03.fact5 Shared01.fact52 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact1 Shared01.fact41 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact80 : T1Space ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact26 Shared01.fact70 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact17 Shared01.fact64 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact82 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h193 : Nonempty Bool := condition8
  propLogic87 _ _ Shared01.fact51 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact83 : ¬(Finite ((Bool) × (Circle))) :=
  have _h196 : Nonempty Bool := condition8
  have _h197 : Nonempty Circle := condition9
  propLogic77 _ _ _ Shared01.fact58 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact84 : T0Space ((Bool) × (Circle)) :=
  propLogic78 _ _ _ Shared03.fact24 Shared01.fact68 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact85 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact86 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ _ Shared01.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact87 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared01.fact25 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact88 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared01.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact89 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared01.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact90 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ _ Shared01.fact24 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nontrivial TopologyByExample.RigidDendrite := by
  have h212 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty (ℕ → Bool) := by
  have h214 : Nonempty (ℕ → Bool) := inferInstance
  exact h214
private theorem fact93 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h213 : Nontrivial TopologyByExample.RigidDendrite := condition91
  have _h215 : Nonempty (ℕ → Bool) := condition92
  propLogic88 _ _ _ _ _ Shared03.fact76 Shared01.fact40 Shared03.fact73 Shared01.fact14 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h218 : Nontrivial TopologyByExample.RigidDendrite := condition91
  have _h219 : Nonempty (ℕ → Bool) := condition92
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared01.fact40 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact95 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic12 _ _ fact94 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition96 : Nonempty TopologyByExample.RigidDendrite := by
  have h225 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h225
private theorem fact97 : ¬(PreconnectedSpace (sp0)) :=
  have _h226 : Nonempty TopologyByExample.RigidDendrite := condition96
  have _h227 : Nonempty (ℕ → Bool) := condition92
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact98 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic62 _ _ _ Shared03.fact97 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact99 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic59 _ _ _ fact97 fact98 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact100 : ¬(DiscreteTopology (sp0)) :=
  propLogic77 _ _ _ Shared01.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact101 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic45 _ _ _ fact97 fact100 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact102 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h237 : Nontrivial TopologyByExample.RigidDendrite := condition91
  have _h238 : Nonempty (ℕ → Bool) := condition92
  propLogic60 _ _ _ _ Shared03.fact76 Shared01.fact40 Shared03.fact88 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact103 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic62 _ _ _ Shared03.fact93 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact104 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h243 : Nontrivial TopologyByExample.RigidDendrite := condition91
  have _h244 : Nonempty (ℕ → Bool) := condition92
  propLogic61 _ _ _ _ Shared03.fact76 Shared01.fact40 Shared03.fact91 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact105 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact106 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic18 _ _ Shared03.fact23 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact107 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h251 : Nontrivial TopologyByExample.RigidDendrite := condition91
  have _h252 : Nonempty (ℕ → Bool) := condition92
  propLogic90 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact81 fact106 Shared03.fact76 Shared01.fact40 Shared03.fact82 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact108 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic12 _ _ fact95 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact109 : T1Space (sp0) :=
  propLogic54 _ _ _ Shared03.fact86 Shared01.fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact110 : T2Space (sp0) :=
  propLogic54 _ _ _ Shared03.fact72 Shared01.fact13 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact111 : CompactSpace (sp0) :=
  propLogic54 _ _ _ Shared03.fact71 Shared01.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact112 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic54 _ _ _ Shared03.fact92 Shared01.fact29 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact113 : ¬(Finite (sp0)) :=
  propLogic77 _ _ _ Shared01.fact23 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact114 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared03.fact94 Shared01.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact10, fact12, fact13, fact16, fact18, fact19, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact14, fact30, fact17, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact10) (dec_false fact12) (dec_false fact13) (dec_false fact16) (dec_false fact18) (dec_true fact19) (dec_true fact22) (dec_false fact23) (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_true fact27) (dec_true fact28) (dec_true fact29) (dec_false fact14) (dec_true fact30) (dec_false fact17) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact32, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact33, fact34, fact35, fact36, fact37, fact39, fact40, fact41, fact44, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact42, fact56, fact45, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact44) (dec_false fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_true fact53) (dec_true fact54) (dec_true fact55) (dec_false fact42) (dec_true fact56) (dec_false fact45) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact58, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact59, fact60, fact61, fact62, fact63, fact66, fact67, fact68, fact71, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact65, fact64, fact69, fact81, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_false fact71) (dec_false fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_true fact77) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_true fact65) (dec_true fact64) (dec_false fact69) (dec_true fact81) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact84, realises23⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared01.fact66, Shared01.fact59, Shared01.fact57, Shared01.fact44, Shared01.fact43, fact5, fact6, Shared01.fact42, fact85, fact72, Shared01.fact56, fact21, Shared01.fact62, fact20, Shared01.fact52, Shared01.fact41, Shared01.fact70, Shared01.fact69, Shared01.fact46, Shared01.fact48, Shared01.fact64, Shared01.fact51, Shared01.fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared01.fact66) (dec_false Shared01.fact59) (dec_false Shared01.fact57) (dec_false Shared01.fact44) (dec_false Shared01.fact43) (dec_true fact5) (dec_true fact6) (dec_true Shared01.fact42) (dec_true fact85) (dec_false fact72) (dec_true Shared01.fact56) (dec_true fact21) (dec_false Shared01.fact62) (dec_true fact20) (dec_true Shared01.fact52) (dec_true Shared01.fact41) (dec_true Shared01.fact70) (dec_true Shared01.fact69) (dec_true Shared01.fact46) (dec_true Shared01.fact48) (dec_true Shared01.fact64) (dec_false Shared01.fact51) (dec_false Shared01.fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared01.fact68, realises29⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact86, fact87, fact88, fact89, fact90, fact93, fact94, fact95, fact99, fact101, fact102, fact103, fact104, fact105, fact107, fact108, fact109, fact110, fact111, fact97, fact112, fact100, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact99) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_true fact111) (dec_false fact97) (dec_true fact112) (dec_false fact100) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact114, realises62⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
