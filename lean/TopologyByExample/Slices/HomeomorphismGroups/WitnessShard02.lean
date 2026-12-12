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
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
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
import TopologyByExample.Theorems.UniqueSequentialLimits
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
private noncomputable abbrev sp0 := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)
private noncomputable abbrev sp1 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)
private noncomputable abbrev sp3 := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private noncomputable abbrev sp4 := (ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)
private noncomputable abbrev sp5 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic81 _ _ _ Shared02.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic81 _ _ _ Shared02.fact18 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic81 _ _ _ Shared02.fact16 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic81 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic81 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic28 _ _ _ Shared02.fact5 Shared02.fact33 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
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
  propLogic123 _ _ _ _ _ Shared03.fact35 Shared02.fact56 fact5 Shared02.fact20 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nontrivial Circle := by
  have h22 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h22
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h21 : Nonempty Bool := condition6
  have _h23 : Nontrivial Circle := condition9
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact76 Shared02.fact7 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic13 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact12 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h29 : Nonempty Bool := condition6
  have _h30 : Nonempty Circle := condition7
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic84 _ _ _ Shared02.fact36 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact14 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic85 _ _ _ fact12 fact13 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact15 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic84 _ _ _ Shared02.fact10 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic79 _ _ _ fact12 fact15 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared02.fact64 Shared02.fact15 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic89 _ _ _ Shared02.fact70 Shared02.fact27 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic88 _ _ _ Shared03.fact57 Shared02.fact23 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared02.fact69 Shared02.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic29 _ _ _ Shared03.fact75 Shared02.fact11 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic13 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact23 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic89 _ _ _ Shared03.fact72 Shared02.fact34 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic89 _ _ _ Shared03.fact71 Shared02.fact33 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact25 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic89 _ _ _ Shared03.fact43 Shared02.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic89 _ _ _ Shared03.fact62 Shared02.fact25 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic84 _ _ _ Shared02.fact17 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic89 _ _ _ Shared03.fact37 Shared02.fact32 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic102 _ _ _ Shared02.fact29 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact30 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic102 _ _ _ Shared02.fact18 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic102 _ _ _ Shared02.fact16 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic102 _ _ _ Shared02.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic102 _ _ _ Shared02.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty Unit := by
  have h74 : Nonempty Unit := inferInstance
  exact h74
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h75 : Nonempty Unit := condition34
  have _h76 : Nonempty Circle := condition7
  propLogic126 _ _ _ _ _ Shared00.fact164 Shared00.fact162 fact5 Shared02.fact20 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h79 : Nonempty Unit := condition34
  have _h80 : Nontrivial Circle := condition9
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact183 Shared02.fact7 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic13 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact38 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h86 : Nonempty Unit := condition34
  have _h87 : Nonempty Circle := condition7
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact39 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic105 _ _ _ Shared02.fact36 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic85 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic105 _ _ _ Shared02.fact10 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic79 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic38 _ _ _ Shared00.fact170 Shared02.fact15 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared00.fact174 Shared02.fact27 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h101 : Nonempty Unit := condition34
  have _h102 : Nonempty Circle := condition7
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 Shared02.fact20 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic38 _ _ _ Shared00.fact178 Shared02.fact26 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic38 _ _ _ Shared00.fact165 Shared02.fact11 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic13 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact49 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared00.fact181 Shared02.fact34 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared00.fact180 Shared02.fact33 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared00.fact161 Shared02.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared00.fact173 Shared02.fact25 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic105 _ _ _ Shared02.fact17 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic95 _ _ _ Shared00.fact179 Shared02.fact32 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h123 : Nonempty Bool := condition6
  have _h124 : Nonempty Circle := condition7
  propLogic81 _ _ _ Shared02.fact29 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h127 : Nonempty Bool := condition6
  have _h128 : Nonempty Circle := condition7
  propLogic81 _ _ _ Shared02.fact18 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h131 : Nonempty Bool := condition6
  have _h132 : Nonempty Circle := condition7
  propLogic81 _ _ _ Shared02.fact16 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h135 : Nonempty Bool := condition6
  have _h136 : Nonempty Circle := condition7
  propLogic81 _ _ _ Shared02.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h139 : Nonempty Bool := condition6
  have _h140 : Nonempty Circle := condition7
  propLogic81 _ _ _ Shared02.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : CompactSpace ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact43 Shared02.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : T2Space ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact71 Shared02.fact33 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic28 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact63 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact50 Shared02.fact19 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact49 Shared02.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact65 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h154 : Nonempty Bool := condition6
  have _h155 : Nonempty Circle := condition7
  propLogic86 _ _ _ Shared02.fact59 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact66 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h158 : Nonempty Bool := condition6
  have _h159 : Nonempty Circle := condition7
  propLogic84 _ _ _ Shared02.fact36 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic85 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic72 _ _ _ _ Shared02.fact5 Shared02.fact25 Shared02.fact10 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h165 : Nonempty Bool := condition6
  have _h166 : Nonempty Circle := condition7
  propLogic127 _ _ _ _ _ Shared02.fact19 fact68 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared02.fact64 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact71 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared02.fact70 Shared02.fact27 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h173 : Nonempty Bool := condition6
  have _h174 : Nonempty Circle := condition7
  propLogic81 _ _ _ Shared02.fact23 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic128 _ _ _ _ _ Shared03.fact35 Shared02.fact26 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic129 _ _ _ _ _ Shared03.fact35 Shared02.fact11 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact48 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : T1Space ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact72 Shared02.fact34 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact62 Shared02.fact25 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h187 : Nonempty Bool := condition6
  propLogic25 _ _ Shared02.fact10 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : ¬(Finite ((Bool) × (Circle))) :=
  have _h190 : Nonempty Bool := condition6
  have _h191 : Nonempty Circle := condition7
  propLogic84 _ _ _ Shared02.fact17 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact80 : T0Space ((Bool) × (Circle)) :=
  propLogic29 _ _ _ Shared03.fact37 Shared02.fact32 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic28 _ _ _ Shared03.fact44 Shared03.fact74 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact82 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact83 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact84 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact85 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic3 _ _ Shared02.fact59 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact86 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic79 _ _ _ fact85 Shared03.fact40 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact87 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic34 _ _ _ Shared03.fact51 Shared03.fact40 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nonempty (ℕ → Bool) := by
  have h206 : Nonempty (ℕ → Bool) := inferInstance
  exact h206
private theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h207 : Nonempty (ℕ → Bool) := condition88
  propLogic130 _ _ _ _ _ _ Shared03.fact44 Shared03.fact66 Shared03.fact69 Shared03.fact73 fact87 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact90 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic13 _ _ Shared01.fact77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact92 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact93 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ Shared01.fact77 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact94 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic7 _ _ Shared01.fact79 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
private theorem fact95 : CountablyCompactSpace Circle :=
  propLogic1 _ _ Shared02.fact5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
private theorem fact96 : RegularSpace Circle :=
  propLogic1 _ _ Shared02.fact25 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
private theorem fact97 : BaireSpace Circle :=
  propLogic29 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
private theorem fact98 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact99 : LocallyCompactSpace unitInterval :=
  propLogic48 _ _ _ fact98 Shared02.fact222 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact100 : TopologyByExample.KCSpace unitInterval :=
  propLogic14 _ _ Shared02.fact224 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
private theorem fact101 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition102 : Nonempty unitInterval := by
  have h232 : Nonempty unitInterval := inferInstance
  exact h232
private theorem fact103 : BaireSpace (Circle × unitInterval) :=
  have _h231 : Nonempty Circle := condition7
  have _h233 : Nonempty unitInterval := condition102
  propLogic131 _ _ _ _ _ _ _ fact97 fact99 fact101 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (unitInterval)))
private theorem fact104 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic132 _ _ _ _ _ Shared01.fact57 Shared01.fact86 fact103 Shared01.fact77 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic13 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact106 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic81 _ _ _ Shared03.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact107 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared03.fact55 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact108 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact109 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared03.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact110 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ Shared03.fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition111 : Nontrivial TopologyByExample.RigidDendrite := by
  have h249 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h249
private theorem fact112 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h250 : Nontrivial TopologyByExample.RigidDendrite := condition111
  have _h251 : Nonempty (ℕ → Bool) := condition88
  propLogic98 _ _ _ _ _ Shared01.fact235 Shared03.fact77 Shared01.fact232 fact81 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact113 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h254 : Nontrivial TopologyByExample.RigidDendrite := condition111
  have _h255 : Nonempty (ℕ → Bool) := condition88
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact235 Shared03.fact77 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact114 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ fact113 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition115 : Nonempty TopologyByExample.RigidDendrite := by
  have h261 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h261
private theorem fact116 : ¬(PreconnectedSpace (sp3)) :=
  have _h262 : Nonempty TopologyByExample.RigidDendrite := condition115
  have _h263 : Nonempty (ℕ → Bool) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact117 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact118 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact116 fact117 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact119 : ¬(DiscreteTopology (sp3)) :=
  propLogic84 _ _ _ Shared03.fact40 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact120 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact116 fact119 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact121 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h273 : Nontrivial TopologyByExample.RigidDendrite := condition111
  have _h274 : Nonempty (ℕ → Bool) := condition88
  propLogic108 _ _ _ _ Shared01.fact235 Shared03.fact77 Shared01.fact247 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact122 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact123 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h279 : Nontrivial TopologyByExample.RigidDendrite := condition111
  have _h280 : Nonempty (ℕ → Bool) := condition88
  propLogic100 _ _ _ _ Shared01.fact235 Shared03.fact77 Shared01.fact250 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact124 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact122 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact125 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic4 _ _ Shared02.fact74 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact126 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h287 : Nontrivial TopologyByExample.RigidDendrite := condition111
  have _h288 : Nonempty (ℕ → Bool) := condition88
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact240 fact125 Shared01.fact235 Shared03.fact77 Shared01.fact241 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact127 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact114 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact128 : T1Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact245 Shared03.fact73 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact129 : T2Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact231 Shared03.fact74 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact130 : CompactSpace (sp3) :=
  propLogic89 _ _ _ Shared01.fact230 Shared03.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact131 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic89 _ _ _ Shared01.fact251 Shared03.fact63 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact132 : ¬(Finite (sp3)) :=
  propLogic84 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact133 : T0Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact253 Shared03.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact134 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact135 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared03.fact55 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact136 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact137 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared03.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact138 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared03.fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact139 : CompactSpace (sp5) :=
  propLogic95 _ _ _ Shared03.fact44 Shared01.fact45 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact140 : T2Space (sp5) :=
  propLogic95 _ _ _ Shared03.fact74 Shared01.fact50 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact141 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic28 _ _ _ fact139 fact140 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact142 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic17 _ _ _ Shared02.fact59 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact143 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact144 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic28 _ _ _ Shared02.fact24 fact143 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition145 : Nonempty (Circle × unitInterval) := by
  have h329 : Nonempty Circle := condition7
  let : Nonempty Circle := h329
  have h330 : Nonempty unitInterval := condition102
  let : Nonempty unitInterval := h330
  have h328 : Nonempty (Circle × unitInterval) := inferInstance
  exact h328
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h327 : Nonempty (ℕ → Bool) := condition88
  have _h331 : Nonempty (Circle × unitInterval) := condition145
  propLogic93 _ _ _ fact142 fact144 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact148 : ¬(PreconnectedSpace (sp5)) :=
  have _h337 : Nonempty (ℕ → Bool) := condition88
  have _h338 : Nonempty (Circle × unitInterval) := condition145
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact149 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic105 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact150 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact148 fact149 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact151 : ¬(DiscreteTopology (sp5)) :=
  propLogic94 _ _ _ Shared03.fact40 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact152 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact148 fact151 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact153 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic38 _ _ _ Shared03.fact56 Shared01.fact72 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact154 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ Shared01.fact79 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact155 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic106 _ _ _ Shared03.fact58 Shared01.fact76 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact156 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact157 : SecondCountableTopology (sp5) :=
  propLogic95 _ _ _ Shared03.fact69 Shared01.fact86 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact158 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic62 _ _ _ fact157 fact154 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp5)))
private theorem fact159 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact147 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact160 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared03.fact73 Shared01.fact92 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact161 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic95 _ _ _ Shared03.fact63 Shared01.fact78 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact162 : ¬(Finite (sp5)) :=
  propLogic94 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact163 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared03.fact38 Shared01.fact90 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact164 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic92 _ _ _ Shared01.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact165 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact166 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact167 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic92 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact168 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ _ Shared01.fact93 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact169 : CompactSpace (sp0) :=
  propLogic95 _ _ _ Shared01.fact1 Shared01.fact45 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact170 : T2Space (sp0) :=
  propLogic95 _ _ _ Shared01.fact2 Shared01.fact50 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact171 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic28 _ _ _ fact169 fact170 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact172 : ¬(LocallyConnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic53 _ _ _ Shared01.fact13 Shared01.fact27 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h388 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h388
private theorem fact174 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h389 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition173
  have _h390 : Nonempty (Circle × unitInterval) := condition145
  propLogic93 _ _ _ fact172 fact144 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact175 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic13 _ _ fact174 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact176 : ¬(PreconnectedSpace (sp0)) :=
  have _h396 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition173
  have _h397 : Nonempty (Circle × unitInterval) := condition145
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact177 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic105 _ _ _ Shared01.fact97 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact178 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact176 fact177 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact179 : ¬(DiscreteTopology (sp0)) :=
  propLogic94 _ _ _ Shared01.fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact180 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact176 fact179 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact181 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic38 _ _ _ Shared01.fact25 Shared01.fact72 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact182 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic105 _ _ _ Shared01.fact79 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact183 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic106 _ _ _ Shared01.fact26 Shared01.fact76 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact184 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact185 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic94 _ _ _ Shared01.fact20 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact186 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact185 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact188 : T1Space (sp0) :=
  propLogic95 _ _ _ Shared01.fact32 Shared01.fact92 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact189 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic94 _ _ _ Shared01.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact190 : ¬(Finite (sp0)) :=
  propLogic94 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact191 : T0Space (sp0) :=
  propLogic95 _ _ _ Shared01.fact33 Shared01.fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle × unitInterval)))
private theorem fact192 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact193 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact194 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact195 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact196 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact197 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic92 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h441 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h441
private theorem fact199 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h442 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition198
  have _h443 : Nonempty (ℕ → Bool) := condition88
  propLogic117 _ _ _ _ _ Shared00.fact37 Shared03.fact61 («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact200 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact199 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact201 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact200 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact202 : ¬(PreconnectedSpace (sp4)) :=
  have _h451 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition198
  have _h452 : Nonempty (ℕ → Bool) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact203 : ¬(DiscreteTopology (sp4)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact204 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact202 fact203 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact205 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact34 Shared03.fact56 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact206 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic95 _ _ _ Shared00.fact40 Shared03.fact64 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact207 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic106 _ _ _ Shared00.fact36 Shared03.fact58 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact208 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact42 Shared03.fact34 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact209 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic38 _ _ _ Shared00.fact26 fact89 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact210 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact200 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact211 : T1Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact46 Shared03.fact73 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact212 : T2Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact11 Shared03.fact74 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact213 : ¬(CompactSpace (sp4)) :=
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact214 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic95 _ _ _ Shared00.fact39 Shared03.fact63 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact215 : ¬(Finite (sp4)) :=
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact216 : T0Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact44 Shared03.fact38 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic81 _ _ _ Shared01.fact30 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact218 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic81 _ _ _ Shared01.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact219 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic81 _ _ _ Shared01.fact22 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact220 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic81 _ _ _ Shared01.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact221 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition222 : Nontrivial (CofiniteTopology ℕ) := by
  have h493 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h493
  have h492 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h493
    exact (inferInstance))
  exact h492
private theorem fact223 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h494 : Nontrivial (CofiniteTopology ℕ) := condition222
  have _h495 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition173
  propLogic98 _ _ _ _ _ Shared01.fact112 Shared01.fact35 Shared01.fact105 Shared01.fact10 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact224 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h498 : Nontrivial (CofiniteTopology ℕ) := condition222
  have _h499 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition173
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 Shared01.fact35 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact225 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition226 : Nonempty (CofiniteTopology ℕ) := by
  have h506 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h506
  have h505 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h506
    exact (inferInstance))
  exact h505
private theorem fact227 : ¬(PreconnectedSpace (sp1)) :=
  have _h507 : Nonempty (CofiniteTopology ℕ) := condition226
  have _h508 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition173
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact228 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact229 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact227 fact228 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact230 : ¬(DiscreteTopology (sp1)) :=
  propLogic84 _ _ _ Shared01.fact23 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact231 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact227 fact230 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact232 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact117 Shared01.fact25 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact233 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic89 _ _ _ Shared01.fact116 Shared01.fact29 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact234 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic88 _ _ _ Shared01.fact118 Shared01.fact26 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact235 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact98 Shared01.fact31 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact236 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact20 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact237 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact236 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact238 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact239 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact238 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact240 : T1Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact99 Shared01.fact32 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact241 : ¬(T2Space (sp1)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact242 : CompactSpace (sp1) :=
  propLogic89 _ _ _ Shared01.fact104 Shared01.fact1 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact243 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact28 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact244 : ¬(Finite (sp1)) :=
  propLogic84 _ _ _ Shared01.fact8 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact245 : T0Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact100 Shared01.fact33 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact246 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic81 _ _ _ Shared03.fact70 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact247 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ Shared03.fact55 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact248 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact249 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ Shared03.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact250 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ Shared03.fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition251 : Nontrivial TopologyByExample.FourPointCrown := by
  have h556 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h556
private theorem fact252 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h557 : Nontrivial TopologyByExample.FourPointCrown := condition251
  have _h558 : Nonempty (ℕ → Bool) := condition88
  propLogic98 _ _ _ _ _ Shared03.fact169 Shared03.fact77 Shared03.fact163 fact81 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact253 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h561 : Nontrivial TopologyByExample.FourPointCrown := condition251
  have _h562 : Nonempty (ℕ → Bool) := condition88
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 Shared03.fact77 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact254 : T0Space (sp2) :=
  propLogic89 _ _ _ Shared03.fact164 Shared03.fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact255 : ¬(T1Space (sp2)) :=
  propLogic86 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact256 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition257 : Nonempty TopologyByExample.FourPointCrown := by
  have h572 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h572
private theorem fact258 : ¬(PreconnectedSpace (sp2)) :=
  have _h573 : Nonempty TopologyByExample.FourPointCrown := condition257
  have _h574 : Nonempty (ℕ → Bool) := condition88
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact259 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic86 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact260 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact258 fact259 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact261 : ¬(DiscreteTopology (sp2)) :=
  propLogic84 _ _ _ Shared03.fact40 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact262 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact258 fact261 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact263 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic29 _ _ _ Shared03.fact175 Shared03.fact56 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact264 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic86 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact265 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic88 _ _ _ Shared03.fact176 Shared03.fact58 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact266 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact264 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact267 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic133 _ _ _ _ _ _ _ Shared03.fact180 Shared03.fact69 Shared03.fact179 Shared03.fact174 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact268 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic86 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact269 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact268 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact270 : ¬(T2Space (sp2)) :=
  propLogic86 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact271 : CompactSpace (sp2) :=
  propLogic89 _ _ _ Shared03.fact162 Shared03.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact272 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic86 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact273 : ¬(Finite (sp2)) :=
  propLogic84 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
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
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared03.fact70, Shared03.fact55, Shared03.fact52, Shared03.fact41, Shared03.fact54, fact81, Shared03.fact51, fact83, fact84, fact86, Shared03.fact56, Shared03.fact64, Shared03.fact58, Shared03.fact34, fact89, fact82, Shared03.fact73, Shared03.fact74, Shared03.fact44, fact85, Shared03.fact63, Shared03.fact40, Shared03.fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared03.fact70) (dec_false Shared03.fact55) (dec_false Shared03.fact52) (dec_false Shared03.fact41) (dec_false Shared03.fact54) (dec_true fact81) (dec_true Shared03.fact51) (dec_true fact83) (dec_true fact84) (dec_false fact86) (dec_true Shared03.fact56) (dec_true Shared03.fact64) (dec_false Shared03.fact58) (dec_true Shared03.fact34) (dec_true fact89) (dec_true fact82) (dec_true Shared03.fact73) (dec_true Shared03.fact74) (dec_true Shared03.fact44) (dec_false fact85) (dec_true Shared03.fact63) (dec_false Shared03.fact40) (dec_false Shared03.fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared03.fact38, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared02.fact29, Shared02.fact18, Shared02.fact16, Shared02.fact3, Shared02.fact2, fact5, Shared02.fact19, Shared02.fact1, fact90, fact68, Shared02.fact15, Shared02.fact27, Shared02.fact23, Shared02.fact26, Shared02.fact11, Shared02.fact0, Shared02.fact34, Shared02.fact33, Shared02.fact5, Shared02.fact7, Shared02.fact25, Shared02.fact10, Shared02.fact17⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared02.fact29) (dec_false Shared02.fact18) (dec_false Shared02.fact16) (dec_false Shared02.fact3) (dec_false Shared02.fact2) (dec_true fact5) (dec_true Shared02.fact19) (dec_true Shared02.fact1) (dec_true fact90) (dec_false fact68) (dec_true Shared02.fact15) (dec_true Shared02.fact27) (dec_false Shared02.fact23) (dec_true Shared02.fact26) (dec_true Shared02.fact11) (dec_true Shared02.fact0) (dec_true Shared02.fact34) (dec_true Shared02.fact33) (dec_true Shared02.fact5) (dec_true Shared02.fact7) (dec_true Shared02.fact25) (dec_false Shared02.fact10) (dec_false Shared02.fact17)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared02.fact32, realises29⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨Shared01.fact81, Shared01.fact71, Shared01.fact66, Shared01.fact42, Shared01.fact93, Shared01.fact51, Shared01.fact77, fact91, fact92, fact93, Shared01.fact72, Shared01.fact79, Shared01.fact76, fact94, fact104, fact105, Shared01.fact92, Shared01.fact50, Shared01.fact45, Shared01.fact57, Shared01.fact78, Shared01.fact67, Shared01.fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false Shared01.fact81) (dec_false Shared01.fact71) (dec_false Shared01.fact66) (dec_false Shared01.fact42) (dec_false Shared01.fact93) (dec_true Shared01.fact51) (dec_false Shared01.fact77) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true Shared01.fact72) (dec_false Shared01.fact79) (dec_false Shared01.fact76) (dec_false fact94) (dec_false fact104) (dec_false fact105) (dec_true Shared01.fact92) (dec_true Shared01.fact50) (dec_true Shared01.fact45) (dec_true Shared01.fact57) (dec_true Shared01.fact78) (dec_false Shared01.fact67) (dec_false Shared01.fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, Shared01.fact90, realises57⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact106, fact107, fact108, fact109, fact110, fact112, fact113, fact114, fact118, fact120, fact121, fact122, fact123, fact124, fact126, fact127, fact128, fact129, fact130, fact116, fact131, fact119, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact118) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_true fact123) (dec_false fact124) (dec_false fact126) (dec_false fact127) (dec_true fact128) (dec_true fact129) (dec_true fact130) (dec_false fact116) (dec_true fact131) (dec_false fact119) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact133, realises62⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness63 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact134, fact135, fact136, fact137, fact138, fact141, fact146, fact147, fact150, fact152, fact153, fact154, fact155, fact156, fact158, fact159, fact160, fact140, fact139, fact148, fact161, fact151, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises63 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_true fact141) (dec_false fact146) (dec_false fact147) (dec_false fact150) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_true fact140) (dec_true fact139) (dec_false fact148) (dec_true fact161) (dec_false fact151) (dec_false fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow63 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact163, realises63⟩
-- 00000100001000101110000: sum(cantor-cube-two-to-c, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)))) := ⟨fact164, fact165, fact166, fact167, fact168, fact171, fact174, fact175, fact178, fact180, fact181, fact182, fact183, fact184, fact186, fact187, fact188, fact170, fact169, fact176, fact189, fact179, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)) = (fun i ↦ (476192 : Nat).testBit i.val) :=
  Core.mk_realises 476192 (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact171) (dec_false fact174) (dec_false fact175) (dec_false fact178) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact186) (dec_false fact187) (dec_true fact188) (dec_true fact170) (dec_true fact169) (dec_false fact176) (dec_false fact189) (dec_false fact179) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (476192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle × unitInterval)), inferInstance, fact191, realises71⟩
-- 00000000001101101100100: sum(baire-metric-c, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact199, fact200, fact201, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact202, fact214, fact203, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1272832 : Nat).testBit i.val) :=
  Core.mk_realises 1272832 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_false fact207) (dec_true fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213) (dec_false fact202) (dec_true fact214) (dec_false fact203) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272832 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)), inferInstance, fact216, realises116⟩
-- 00000100001101101010000: sum(cofinite-naturals, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact217, fact218, fact219, fact220, fact221, fact223, fact224, fact225, fact229, fact231, fact232, fact233, fact234, fact235, fact237, fact239, fact240, fact241, fact242, fact227, fact243, fact230, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (355360 : Nat).testBit i.val) :=
  Core.mk_realises 355360 (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact229) (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_true fact237) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_true fact242) (dec_false fact227) (dec_false fact243) (dec_false fact230) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (355360 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact245, realises137⟩
-- 00000100001000000010000: sum(four-point-crown, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) := ⟨fact246, fact247, fact248, fact249, fact250, fact252, fact253, fact256, fact260, fact262, fact263, fact264, fact265, fact266, fact267, fact269, fact255, fact270, fact271, fact258, fact272, fact261, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)) = (fun i ↦ (263200 : Nat).testBit i.val) :=
  Core.mk_realises 263200 (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact252) (dec_false fact253) (dec_false fact256) (dec_false fact260) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact269) (dec_false fact255) (dec_false fact270) (dec_true fact271) (dec_false fact258) (dec_false fact272) (dec_false fact261) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)), inferInstance, fact254, realises162⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
