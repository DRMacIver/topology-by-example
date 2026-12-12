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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.UniqueSequentialLimits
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
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic49 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic49 _ _ _ Shared01.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic49 _ _ _ Shared01.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic49 _ _ _ Shared01.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic49 _ _ _ Shared01.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic11 _ _ _ Shared01.fact25 Shared01.fact13 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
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
  propLogic60 _ _ _ _ _ Shared03.fact5 Shared03.fact6 Shared01.fact8 fact5 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nontrivial Circle := by
  have h22 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h22
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h21 : Nonempty Bool := condition6
  have _h23 : Nontrivial Circle := condition9
  propLogic61 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact28 Shared01.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic12 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact12 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h29 : Nonempty Bool := condition6
  have _h30 : Nonempty Circle := condition7
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared01.fact35 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact14 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic54 _ _ _ fact12 fact13 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact15 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared01.fact13 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic45 _ _ _ fact12 fact15 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact14 Shared01.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic59 _ _ _ Shared03.fact19 Shared01.fact27 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic63 _ _ _ Shared03.fact15 Shared01.fact24 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact18 Shared01.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact10 Shared01.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic12 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact23 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic59 _ _ _ Shared03.fact26 Shared01.fact33 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic59 _ _ _ Shared03.fact25 Shared01.fact7 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact25 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic59 _ _ _ Shared03.fact4 Shared01.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic59 _ _ _ Shared03.fact17 Shared01.fact6 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic55 _ _ _ Shared01.fact20 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic59 _ _ _ Shared03.fact24 Shared01.fact32 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic64 _ _ _ Shared01.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact30 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic64 _ _ _ Shared01.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic64 _ _ _ Shared01.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic64 _ _ _ Shared01.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic64 _ _ _ Shared01.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty Unit := by
  have h74 : Nonempty Unit := inferInstance
  exact h74
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h75 : Nonempty Unit := condition34
  have _h76 : Nonempty Circle := condition7
  propLogic65 _ _ _ _ _ Shared01.fact65 Shared01.fact63 Shared01.fact8 fact5 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h79 : Nonempty Unit := condition34
  have _h80 : Nontrivial Circle := condition9
  propLogic66 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact83 Shared01.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic12 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact38 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h86 : Nonempty Unit := condition34
  have _h87 : Nonempty Circle := condition7
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact39 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic67 _ _ _ Shared01.fact35 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic54 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic67 _ _ _ Shared01.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic45 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared01.fact71 Shared01.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic68 _ _ _ Shared01.fact74 Shared01.fact27 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h101 : Nonempty Unit := condition34
  have _h102 : Nonempty Circle := condition7
  propLogic69 _ _ _ _ Shared01.fact65 Shared01.fact72 fact5 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared01.fact78 Shared01.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic26 _ _ _ Shared01.fact66 Shared01.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic12 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact49 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic68 _ _ _ Shared01.fact81 Shared01.fact33 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic68 _ _ _ Shared01.fact80 Shared01.fact7 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic68 _ _ _ Shared01.fact62 Shared01.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic68 _ _ _ Shared01.fact73 Shared01.fact6 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic67 _ _ _ Shared01.fact20 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic68 _ _ _ Shared01.fact79 Shared01.fact32 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h123 : Nonempty Bool := condition6
  have _h124 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact29 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h127 : Nonempty Bool := condition6
  have _h128 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h131 : Nonempty Bool := condition6
  have _h132 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h135 : Nonempty Bool := condition6
  have _h136 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h139 : Nonempty Bool := condition6
  have _h140 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : CompactSpace ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact4 Shared01.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : T2Space ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact25 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic16 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact63 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact16 Shared01.fact25 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact2 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact65 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h154 : Nonempty Bool := condition6
  have _h155 : Nonempty Circle := condition7
  propLogic53 _ _ _ Shared03.fact9 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact66 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h158 : Nonempty Bool := condition6
  have _h159 : Nonempty Circle := condition7
  propLogic55 _ _ _ Shared01.fact35 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic54 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h163 : Nonempty Bool := condition6
  have _h164 : Nonempty Circle := condition7
  propLogic70 _ _ _ _ _ Shared01.fact25 Shared01.fact36 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact14 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact19 Shared01.fact27 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact71 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h171 : Nonempty Bool := condition6
  have _h172 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact24 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic71 _ _ _ _ _ Shared03.fact5 Shared01.fact26 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic72 _ _ _ _ _ Shared03.fact5 Shared01.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact1 Shared01.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : T1Space ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact26 Shared01.fact33 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact17 Shared01.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h185 : Nonempty Bool := condition6
  propLogic73 _ _ Shared01.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : ¬(Finite ((Bool) × (Circle))) :=
  have _h188 : Nonempty Bool := condition6
  have _h189 : Nonempty Circle := condition7
  propLogic55 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : T0Space ((Bool) × (Circle)) :=
  propLogic62 _ _ _ Shared03.fact24 Shared01.fact32 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty unitInterval := by
  have h195 : Nonempty unitInterval := inferInstance
  exact h195
private theorem fact81 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h194 : Nonempty Circle := condition7
  have _h196 : Nonempty unitInterval := condition80
  propLogic25 _ _ _ Shared01.fact29 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h199 : Nonempty Circle := condition7
  have _h200 : Nonempty unitInterval := condition80
  propLogic25 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact83 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h203 : Nonempty Circle := condition7
  have _h204 : Nonempty unitInterval := condition80
  propLogic25 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact84 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h207 : Nonempty Circle := condition7
  have _h208 : Nonempty unitInterval := condition80
  propLogic25 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact85 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h211 : Nonempty Circle := condition7
  have _h212 : Nonempty unitInterval := condition80
  propLogic25 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact86 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic16 _ _ _ Shared01.fact38 Shared01.fact57 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact87 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic12 _ _ Shared01.fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact88 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact89 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ Shared01.fact45 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact90 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ Shared01.fact48 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact91 : CountablyCompactSpace Circle :=
  propLogic0 _ _ Shared01.fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact92 : RegularSpace Circle :=
  propLogic0 _ _ Shared01.fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
private theorem fact93 : BaireSpace Circle :=
  propLogic62 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact94 : LocallyCompactSpace unitInterval :=
  propLogic23 _ _ _ Shared00.fact82 Shared01.fact37 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact95 : TopologyByExample.KCSpace unitInterval :=
  propLogic1 _ _ Shared01.fact52 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact96 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact97 : BaireSpace (Circle × unitInterval) :=
  have _h238 : Nonempty Circle := condition7
  have _h239 : Nonempty unitInterval := condition80
  propLogic74 _ _ _ _ _ _ _ fact93 fact94 fact96 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact98 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic75 _ _ _ _ _ Shared01.fact41 Shared01.fact51 fact97 Shared01.fact45 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact99 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic12 _ _ fact87 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact100 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h245 : Nonempty unitInterval := condition80
  propLogic4 _ _ Shared01.fact13 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact101 : ¬(Finite (Circle × unitInterval)) :=
  have _h248 : Nonempty Circle := condition7
  have _h249 : Nonempty unitInterval := condition80
  propLogic76 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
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
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact55, fact56, fact57, fact58, fact59, fact62, fact63, fact64, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact61, fact60, fact65, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact62) (dec_true fact63) (dec_true fact64) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_true fact70) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_true fact61) (dec_true fact60) (dec_false fact65) (dec_true fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact79, realises23⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact81, fact82, fact83, fact84, fact85, fact86, Shared01.fact45, fact87, fact88, fact89, Shared01.fact42, Shared01.fact48, Shared01.fact44, fact90, fact98, fact99, Shared01.fact56, Shared01.fact57, Shared01.fact38, Shared01.fact41, Shared01.fact47, fact100, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false Shared01.fact45) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true Shared01.fact42) (dec_false Shared01.fact48) (dec_false Shared01.fact44) (dec_false fact90) (dec_false fact98) (dec_false fact99) (dec_true Shared01.fact56) (dec_true Shared01.fact57) (dec_true Shared01.fact38) (dec_true Shared01.fact41) (dec_true Shared01.fact47) (dec_false fact100) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, Shared01.fact55, realises57⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
