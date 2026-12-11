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
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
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
  propLogic49 _ _ _ Shared01.fact28 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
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
  propLogic50 _ _ _ _ _ Shared02.fact34 Shared02.fact35 Shared01.fact8 fact5 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nontrivial Circle := by
  have h22 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h22
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h21 : Nonempty Bool := condition6
  have _h23 : Nontrivial Circle := condition9
  propLogic51 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact51 Shared01.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic12 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact12 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h29 : Nonempty Bool := condition6
  have _h30 : Nonempty Circle := condition7
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
private theorem fact14 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic9 _ _ fact13 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
private theorem fact15 : ¬(TotallySeparatedSpace Circle) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
private theorem fact16 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ fact15 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact17 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic54 _ _ _ fact12 fact16 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic55 _ _ _ Shared02.fact40 Shared01.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic56 _ _ _ Shared02.fact45 Shared01.fact27 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic57 _ _ _ Shared02.fact41 Shared01.fact24 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact22 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic55 _ _ _ Shared02.fact44 Shared01.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact23 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic55 _ _ _ Shared02.fact38 Shared01.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic12 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact25 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic56 _ _ _ Shared02.fact50 Shared01.fact31 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic56 _ _ _ Shared02.fact49 Shared01.fact7 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic56 _ _ _ Shared02.fact33 Shared01.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic56 _ _ _ Shared02.fact43 Shared01.fact6 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact13 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact30 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic53 _ _ _ Shared01.fact20 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact31 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic56 _ _ _ Shared02.fact48 Shared01.fact30 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared01.fact28 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared01.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared01.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared01.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic58 _ _ _ Shared01.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty Unit := by
  have h78 : Nonempty Unit := inferInstance
  exact h78
private theorem fact38 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h79 : Nonempty Unit := condition37
  have _h80 : Nonempty Circle := condition7
  propLogic59 _ _ _ _ _ Shared03.fact7 Shared03.fact5 Shared01.fact8 fact5 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact39 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h83 : Nonempty Unit := condition37
  have _h84 : Nontrivial Circle := condition9
  propLogic60 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact24 Shared01.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic12 _ _ fact39 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact41 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h90 : Nonempty Unit := condition37
  have _h91 : Nonempty Circle := condition7
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic61 _ _ _ fact15 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact43 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic54 _ _ _ fact41 fact42 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact44 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic9 _ _ fact39 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact45 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic35 _ _ _ Shared03.fact12 Shared01.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact15 Shared01.fact27 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h103 : Nonempty Unit := condition37
  have _h104 : Nonempty Circle := condition7
  propLogic63 _ _ _ _ Shared03.fact7 Shared03.fact13 fact5 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic35 _ _ _ Shared03.fact19 Shared01.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic35 _ _ _ Shared03.fact8 Shared01.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact51 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact22 Shared01.fact31 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact21 Shared01.fact7 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact4 Shared01.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact14 Shared01.fact6 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic61 _ _ _ Shared01.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact56 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic61 _ _ _ Shared01.fact20 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact57 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic62 _ _ _ Shared03.fact20 Shared01.fact30 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h127 : Nonempty Bool := condition6
  have _h128 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact28 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h131 : Nonempty Bool := condition6
  have _h132 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h135 : Nonempty Bool := condition6
  have _h136 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h139 : Nonempty Bool := condition6
  have _h140 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h143 : Nonempty Bool := condition6
  have _h144 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact63 : CompactSpace ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact33 Shared01.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : T2Space ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact49 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact65 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic22 _ _ _ fact63 fact64 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact66 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact42 Shared01.fact25 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact31 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact68 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h158 : Nonempty Bool := condition6
  have _h159 : Nonempty Circle := condition7
  propLogic64 _ _ _ Shared02.fact37 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact69 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h162 : Nonempty Bool := condition6
  have _h163 : Nonempty Circle := condition7
  propLogic53 _ _ _ fact15 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic54 _ _ _ fact68 fact69 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h167 : Nonempty Bool := condition6
  have _h168 : Nonempty Circle := condition7
  propLogic65 _ _ _ _ _ Shared01.fact25 Shared01.fact32 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact40 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact45 Shared01.fact27 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h175 : Nonempty Bool := condition6
  have _h176 : Nonempty Circle := condition7
  propLogic49 _ _ _ Shared01.fact24 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic66 _ _ _ _ _ Shared02.fact34 Shared01.fact26 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic67 _ _ _ _ _ Shared02.fact34 Shared01.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact30 Shared01.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : T1Space ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact50 Shared01.fact31 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact43 Shared01.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact80 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h189 : Nonempty Bool := condition6
  propLogic68 _ _ Shared01.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : ¬(Finite ((Bool) × (Circle))) :=
  have _h192 : Nonempty Bool := condition6
  have _h193 : Nonempty Circle := condition7
  propLogic53 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact82 : T0Space ((Bool) × (Circle)) :=
  propLogic55 _ _ _ Shared02.fact48 Shared01.fact30 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty unitInterval := by
  have h199 : Nonempty unitInterval := inferInstance
  exact h199
private theorem fact84 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h198 : Nonempty Circle := condition7
  have _h200 : Nonempty unitInterval := condition83
  propLogic69 _ _ _ Shared01.fact28 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h203 : Nonempty Circle := condition7
  have _h204 : Nonempty unitInterval := condition83
  propLogic69 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h207 : Nonempty Circle := condition7
  have _h208 : Nonempty unitInterval := condition83
  propLogic69 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact87 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h211 : Nonempty Circle := condition7
  have _h212 : Nonempty unitInterval := condition83
  propLogic69 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact88 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h215 : Nonempty Circle := condition7
  have _h216 : Nonempty unitInterval := condition83
  propLogic69 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact89 : CompactSpace (Circle × unitInterval) :=
  propLogic22 _ _ _ Shared01.fact5 Shared00.fact81 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact90 : T2Space (Circle × unitInterval) :=
  propLogic22 _ _ _ Shared01.fact7 Shared00.fact83 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval) :=
  propLogic22 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle × unitInterval)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic12 _ _ fact92 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ fact93 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact95 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ fact92 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact96 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem fact97 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic22 _ _ _ Shared01.fact10 Shared00.fact86 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic17 _ _ _ fact97 fact92 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h235 : Nonempty Circle := condition7
  have _h236 : Nonempty unitInterval := condition83
  propLogic69 _ _ _ Shared01.fact24 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ fact98 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact101 : SecondCountableTopology Circle :=
  propLogic22 _ _ _ Shared01.fact6 Shared01.fact29 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
private theorem fact102 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem fact103 : SecondCountableTopology unitInterval :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem fact104 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic22 _ _ _ fact101 fact103 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact105 : CountablyCompactSpace Circle :=
  propLogic3 _ _ Shared01.fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact106 : RegularSpace Circle :=
  propLogic3 _ _ Shared01.fact6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
private theorem fact107 : BaireSpace Circle :=
  propLogic55 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact108 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact109 : LocallyCompactSpace unitInterval :=
  propLogic28 _ _ _ fact108 Shared00.fact81 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact110 : TopologyByExample.KCSpace unitInterval :=
  propLogic8 _ _ Shared00.fact83 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact111 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact112 : BaireSpace (Circle × unitInterval) :=
  have _h260 : Nonempty Circle := condition7
  have _h261 : Nonempty unitInterval := condition83
  propLogic70 _ _ _ _ _ _ _ fact107 fact109 fact111 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact113 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic71 _ _ _ _ _ fact97 fact104 fact112 fact92 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact114 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic12 _ _ fact93 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact115 : T1Space (Circle × unitInterval) :=
  propLogic22 _ _ _ Shared01.fact31 Shared00.fact90 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact116 : TopologicalSpace.MetrizableSpace (Circle × unitInterval) :=
  propLogic22 _ _ _ Shared01.fact6 Shared00.fact82 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact117 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h271 : Nonempty unitInterval := condition83
  propLogic1 _ _ Shared01.fact13 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact118 : ¬(Finite (Circle × unitInterval)) :=
  have _h274 : Nonempty Circle := condition7
  have _h275 : Nonempty unitInterval := condition83
  propLogic16 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
private theorem fact119 : T0Space (Circle × unitInterval) :=
  propLogic22 _ _ _ Shared01.fact30 Shared00.fact98 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact8, fact10, fact11, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact12, fact28, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact8) (dec_false fact10) (dec_false fact11) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_false fact12) (dec_true fact28) (dec_false fact29) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact31, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact32, fact33, fact34, fact35, fact36, fact38, fact39, fact40, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact41, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true fact38) (dec_false fact39) (dec_false fact40) (dec_false fact43) (dec_false fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_true fact51) (dec_true fact52) (dec_true fact53) (dec_false fact41) (dec_true fact54) (dec_false fact55) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact57, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact58, fact59, fact60, fact61, fact62, fact65, fact66, fact67, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact64, fact63, fact68, fact79, fact80, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_true fact78) (dec_true fact64) (dec_true fact63) (dec_false fact68) (dec_true fact79) (dec_false fact80) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact82, realises23⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨fact84, fact85, fact86, fact87, fact88, fact91, fact92, fact93, fact94, fact95, fact96, fact98, fact99, fact100, fact113, fact114, fact115, fact90, fact89, fact97, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_true fact90) (dec_true fact89) (dec_true fact97) (dec_true fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, fact119, realises57⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
