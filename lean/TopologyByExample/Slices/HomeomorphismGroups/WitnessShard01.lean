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
  propLogic56 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic56 _ _ _ Shared02.fact18 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic56 _ _ _ Shared02.fact16 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic56 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic56 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic5 _ _ _ Shared02.fact5 Shared02.fact29 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
private theorem fact6 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ Shared02.fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
private theorem fact7 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic6 _ _ _ fact6 Shared02.fact10 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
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
  propLogic75 _ _ _ _ _ Shared03.fact22 Shared03.fact23 fact5 fact7 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition11 : Nontrivial Circle := by
  have h26 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h26
private theorem fact12 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h25 : Nonempty Bool := condition8
  have _h27 : Nontrivial Circle := condition11
  propLogic76 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact45 Shared02.fact7 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic8 _ _ fact12 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact14 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h33 : Nonempty Bool := condition8
  have _h34 : Nonempty Circle := condition9
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact15 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic77 _ _ _ Shared02.fact32 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic62 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact17 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic77 _ _ _ Shared02.fact10 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic50 _ _ _ fact14 fact17 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact19 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic27 _ _ _ Shared03.fact31 Shared02.fact15 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic57 _ _ _ Shared03.fact36 Shared02.fact24 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic78 _ _ _ Shared03.fact32 Shared02.fact21 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact22 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic27 _ _ _ Shared03.fact35 Shared02.fact23 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact23 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic27 _ _ _ Shared03.fact27 Shared02.fact11 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic8 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact25 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic57 _ _ _ Shared03.fact43 Shared02.fact30 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic57 _ _ _ Shared03.fact42 Shared02.fact29 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic57 _ _ _ Shared03.fact21 Shared02.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic57 _ _ _ Shared03.fact34 Shared02.fact22 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic77 _ _ _ Shared02.fact17 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact30 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic57 _ _ _ Shared03.fact41 Shared02.fact28 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared02.fact26 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared02.fact18 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared02.fact16 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic69 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty Unit := by
  have h78 : Nonempty Unit := inferInstance
  exact h78
private theorem fact37 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h79 : Nonempty Unit := condition36
  have _h80 : Nonempty Circle := condition9
  propLogic79 _ _ _ _ _ Shared00.fact48 Shared00.fact46 fact5 fact7 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h83 : Nonempty Unit := condition36
  have _h84 : Nontrivial Circle := condition11
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact66 Shared02.fact7 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic8 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact40 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h90 : Nonempty Unit := condition36
  have _h91 : Nonempty Circle := condition9
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact41 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic72 _ _ _ Shared02.fact32 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic62 _ _ _ fact40 fact41 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact43 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic72 _ _ _ Shared02.fact10 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic50 _ _ _ fact40 fact43 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact45 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic13 _ _ _ Shared00.fact54 Shared02.fact15 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic70 _ _ _ Shared00.fact57 Shared02.fact24 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h105 : Nonempty Unit := condition36
  have _h106 : Nonempty Circle := condition9
  propLogic80 _ _ _ _ Shared00.fact48 Shared00.fact55 fact7 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic13 _ _ _ Shared00.fact61 Shared02.fact23 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact49 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic13 _ _ _ Shared00.fact49 Shared02.fact11 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic8 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact51 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic70 _ _ _ Shared00.fact64 Shared02.fact30 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic70 _ _ _ Shared00.fact63 Shared02.fact29 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic70 _ _ _ Shared00.fact45 Shared02.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic70 _ _ _ Shared00.fact56 Shared02.fact22 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic72 _ _ _ Shared02.fact17 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact56 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic70 _ _ _ Shared00.fact62 Shared02.fact28 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h127 : Nonempty Bool := condition8
  have _h128 : Nonempty Circle := condition9
  propLogic56 _ _ _ Shared02.fact26 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h131 : Nonempty Bool := condition8
  have _h132 : Nonempty Circle := condition9
  propLogic56 _ _ _ Shared02.fact18 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h135 : Nonempty Bool := condition8
  have _h136 : Nonempty Circle := condition9
  propLogic56 _ _ _ Shared02.fact16 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h139 : Nonempty Bool := condition8
  have _h140 : Nonempty Circle := condition9
  propLogic56 _ _ _ Shared02.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h143 : Nonempty Bool := condition8
  have _h144 : Nonempty Circle := condition9
  propLogic56 _ _ _ Shared02.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : CompactSpace ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact21 Shared02.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact63 : T2Space ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact42 Shared02.fact29 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic5 _ _ _ fact62 fact63 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact65 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact33 fact6 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact66 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact19 Shared02.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h158 : Nonempty Bool := condition8
  have _h159 : Nonempty Circle := condition9
  propLogic65 _ _ _ Shared03.fact26 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact68 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h162 : Nonempty Bool := condition8
  have _h163 : Nonempty Circle := condition9
  propLogic77 _ _ _ Shared02.fact32 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact69 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic62 _ _ _ fact67 fact68 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact70 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic81 _ _ _ _ Shared02.fact27 Shared02.fact11 Shared02.fact10 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h169 : Nonempty Bool := condition8
  have _h170 : Nonempty Circle := condition9
  propLogic82 _ _ _ _ _ fact6 fact70 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact31 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact36 Shared02.fact24 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h177 : Nonempty Bool := condition8
  have _h178 : Nonempty Circle := condition9
  propLogic56 _ _ _ Shared02.fact21 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic83 _ _ _ _ _ Shared03.fact22 Shared02.fact23 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic84 _ _ _ _ _ Shared03.fact22 Shared02.fact11 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact18 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : T1Space ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact43 Shared02.fact30 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact34 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact80 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h191 : Nonempty Bool := condition8
  propLogic85 _ _ Shared02.fact10 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : ¬(Finite ((Bool) × (Circle))) :=
  have _h194 : Nonempty Bool := condition8
  have _h195 : Nonempty Circle := condition9
  propLogic77 _ _ _ Shared02.fact17 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact82 : T0Space ((Bool) × (Circle)) :=
  propLogic27 _ _ _ Shared03.fact41 Shared02.fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact83 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic56 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic56 _ _ _ Shared00.fact25 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact86 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic56 _ _ _ Shared00.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact87 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic56 _ _ _ Shared00.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact88 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic56 _ _ _ Shared00.fact24 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition89 : Nontrivial TopologyByExample.RigidDendrite := by
  have h210 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition90 : Nonempty (ℕ → Bool) := by
  have h212 : Nonempty (ℕ → Bool) := inferInstance
  exact h212
private theorem fact91 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h211 : Nontrivial TopologyByExample.RigidDendrite := condition89
  have _h213 : Nonempty (ℕ → Bool) := condition90
  propLogic86 _ _ _ _ _ Shared01.fact61 Shared00.fact40 Shared01.fact58 Shared00.fact14 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact92 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h216 : Nontrivial TopologyByExample.RigidDendrite := condition89
  have _h217 : Nonempty (ℕ → Bool) := condition90
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact61 Shared00.fact40 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact93 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic8 _ _ fact92 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition94 : Nonempty TopologyByExample.RigidDendrite := by
  have h223 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h223
private theorem fact95 : ¬(PreconnectedSpace (sp0)) :=
  have _h224 : Nonempty TopologyByExample.RigidDendrite := condition94
  have _h225 : Nonempty (ℕ → Bool) := condition90
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact96 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic65 _ _ _ Shared01.fact82 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact97 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic62 _ _ _ fact95 fact96 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact98 : ¬(DiscreteTopology (sp0)) :=
  propLogic77 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact99 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic50 _ _ _ fact95 fact98 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact100 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h235 : Nontrivial TopologyByExample.RigidDendrite := condition89
  have _h236 : Nonempty (ℕ → Bool) := condition90
  propLogic63 _ _ _ _ Shared01.fact61 Shared00.fact40 Shared01.fact73 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact101 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic65 _ _ _ Shared01.fact78 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact102 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h241 : Nontrivial TopologyByExample.RigidDendrite := condition89
  have _h242 : Nonempty (ℕ → Bool) := condition90
  propLogic64 _ _ _ _ Shared01.fact61 Shared00.fact40 Shared01.fact76 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact103 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact104 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact40 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h249 : Nontrivial TopologyByExample.RigidDendrite := condition89
  have _h250 : Nonempty (ℕ → Bool) := condition90
  propLogic88 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact87 fact104 Shared01.fact61 Shared00.fact40 Shared01.fact67 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact93 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact107 : T1Space (sp0) :=
  propLogic57 _ _ _ Shared02.fact93 Shared00.fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact108 : T2Space (sp0) :=
  propLogic57 _ _ _ Shared02.fact92 Shared00.fact13 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact109 : CompactSpace (sp0) :=
  propLogic57 _ _ _ Shared02.fact80 Shared00.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact110 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic57 _ _ _ Shared02.fact83 Shared00.fact29 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact111 : ¬(Finite (sp0)) :=
  propLogic77 _ _ _ Shared00.fact23 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact112 : T0Space (sp0) :=
  propLogic57 _ _ _ Shared02.fact90 Shared00.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact10, fact12, fact13, fact16, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact14, fact28, fact17, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact10) (dec_false fact12) (dec_false fact13) (dec_false fact16) (dec_false fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_true fact27) (dec_false fact14) (dec_true fact28) (dec_false fact17) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact30, realises18⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact37, fact38, fact39, fact42, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact40, fact54, fact43, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_false fact38) (dec_false fact39) (dec_false fact42) (dec_false fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_true fact51) (dec_true fact52) (dec_true fact53) (dec_false fact40) (dec_true fact54) (dec_false fact43) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, fact56, realises20⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact57, fact58, fact59, fact60, fact61, fact64, fact65, fact66, fact69, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact63, fact62, fact67, fact79, fact80, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_false fact69) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_true fact77) (dec_true fact78) (dec_true fact63) (dec_true fact62) (dec_false fact67) (dec_true fact79) (dec_false fact80) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact82, realises23⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared02.fact26, Shared02.fact18, Shared02.fact16, Shared02.fact3, Shared02.fact2, fact5, fact6, Shared02.fact1, fact83, fact70, Shared02.fact15, Shared02.fact24, Shared02.fact21, Shared02.fact23, Shared02.fact11, Shared02.fact0, Shared02.fact30, Shared02.fact29, Shared02.fact5, Shared02.fact7, Shared02.fact22, Shared02.fact10, Shared02.fact17⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared02.fact26) (dec_false Shared02.fact18) (dec_false Shared02.fact16) (dec_false Shared02.fact3) (dec_false Shared02.fact2) (dec_true fact5) (dec_true fact6) (dec_true Shared02.fact1) (dec_true fact83) (dec_false fact70) (dec_true Shared02.fact15) (dec_true Shared02.fact24) (dec_false Shared02.fact21) (dec_true Shared02.fact23) (dec_true Shared02.fact11) (dec_true Shared02.fact0) (dec_true Shared02.fact30) (dec_true Shared02.fact29) (dec_true Shared02.fact5) (dec_true Shared02.fact7) (dec_true Shared02.fact22) (dec_false Shared02.fact10) (dec_false Shared02.fact17)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared02.fact28, realises29⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact84, fact85, fact86, fact87, fact88, fact91, fact92, fact93, fact97, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact107, fact108, fact109, fact95, fact110, fact98, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_true fact109) (dec_false fact95) (dec_true fact110) (dec_false fact98) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact112, realises62⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
