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
  propLogic34 _ _ _ Shared00.fact34 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic34 _ _ _ Shared00.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic34 _ _ _ Shared00.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic34 _ _ _ Shared00.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic34 _ _ _ Shared00.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogic12 _ _ _ Shared00.fact5 Shared00.fact27 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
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
  propLogic120 _ _ _ _ _ Shared03.fact131 Shared03.fact132 fact5 Shared00.fact23 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nontrivial Circle := by
  have h22 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h22
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h21 : Nonempty Bool := condition6
  have _h23 : Nontrivial Circle := condition9
  propLogic97 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact156 Shared00.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact12 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h29 : Nonempty Bool := condition6
  have _h30 : Nonempty Circle := condition7
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic37 _ _ _ Shared00.fact40 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact14 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic92 _ _ _ fact12 fact13 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact15 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic37 _ _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic93 _ _ _ fact12 fact15 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact17 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic2 _ _ _ Shared03.fact140 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact146 Shared00.fact31 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic99 _ _ _ Shared03.fact141 Shared00.fact26 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact145 Shared00.fact30 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic2 _ _ _ Shared03.fact136 Shared00.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact22 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact23 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact154 Shared00.fact38 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact153 Shared00.fact27 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact25 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact130 Shared00.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact144 Shared00.fact6 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic37 _ _ _ Shared00.fact20 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic39 _ _ _ Shared03.fact152 Shared00.fact37 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogic109 _ _ _ Shared00.fact34 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem fact30 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic109 _ _ _ Shared00.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic109 _ _ _ Shared00.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic109 _ _ _ Shared00.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact33 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogic109 _ _ _ Shared00.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty Unit := by
  have h74 : Nonempty Unit := inferInstance
  exact h74
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h75 : Nonempty Unit := condition34
  have _h76 : Nonempty Circle := condition7
  propLogic132 _ _ _ _ _ Shared00.fact161 Shared00.fact159 fact5 Shared00.fact23 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h79 : Nonempty Unit := condition34
  have _h80 : Nontrivial Circle := condition9
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact180 Shared00.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact38 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h86 : Nonempty Unit := condition34
  have _h87 : Nonempty Circle := condition7
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact39 : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogic112 _ _ _ Shared00.fact40 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic92 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact41 : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogic112 _ _ _ Shared00.fact13 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogic93 _ _ _ fact38 fact41 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic24 _ _ _ Shared00.fact167 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact171 Shared00.fact31 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem fact45 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h101 : Nonempty Unit := condition34
  have _h102 : Nonempty Circle := condition7
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 Shared00.fact23 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact175 Shared00.fact30 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogic24 _ _ _ Shared00.fact162 Shared00.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact49 : T1Space ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact178 Shared00.fact38 («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem fact50 : T2Space ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact177 Shared00.fact27 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem fact51 : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact158 Shared00.fact5 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact52 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact170 Shared00.fact6 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem fact53 : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogic112 _ _ _ Shared00.fact20 («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem fact54 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogic104 _ _ _ Shared00.fact176 Shared00.fact37 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
private theorem fact55 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h123 : Nonempty Bool := condition6
  have _h124 : Nonempty Circle := condition7
  propLogic34 _ _ _ Shared00.fact34 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h127 : Nonempty Bool := condition6
  have _h128 : Nonempty Circle := condition7
  propLogic34 _ _ _ Shared00.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact57 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h131 : Nonempty Bool := condition6
  have _h132 : Nonempty Circle := condition7
  propLogic34 _ _ _ Shared00.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h135 : Nonempty Bool := condition6
  have _h136 : Nonempty Circle := condition7
  propLogic34 _ _ _ Shared00.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h139 : Nonempty Bool := condition6
  have _h140 : Nonempty Circle := condition7
  propLogic34 _ _ _ Shared00.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : CompactSpace ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact130 Shared00.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact61 : T2Space ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact153 Shared00.fact27 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic12 _ _ _ fact60 fact61 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact63 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact142 Shared00.fact22 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact64 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact129 Shared00.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact65 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h154 : Nonempty Bool := condition6
  have _h155 : Nonempty Circle := condition7
  propLogic91 _ _ _ Shared03.fact135 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact66 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h158 : Nonempty Bool := condition6
  have _h159 : Nonempty Circle := condition7
  propLogic37 _ _ _ Shared00.fact40 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact67 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic92 _ _ _ fact65 fact66 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact68 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic62 _ _ _ _ Shared00.fact5 Shared00.fact6 Shared00.fact13 (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact69 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h165 : Nonempty Bool := condition6
  have _h166 : Nonempty Circle := condition7
  propLogic115 _ _ _ _ _ Shared00.fact22 fact68 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact70 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact140 Shared00.fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact71 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact146 Shared00.fact31 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact72 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h173 : Nonempty Bool := condition6
  have _h174 : Nonempty Circle := condition7
  propLogic34 _ _ _ Shared00.fact26 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact73 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic133 _ _ _ _ _ Shared03.fact131 Shared00.fact30 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact74 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic134 _ _ _ _ _ Shared03.fact131 Shared00.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact75 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact126 Shared00.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact76 : T1Space ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact154 Shared00.fact38 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact77 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact144 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact78 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h187 : Nonempty Bool := condition6
  propLogic80 _ _ Shared00.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact79 : ¬(Finite ((Bool) × (Circle))) :=
  have _h190 : Nonempty Bool := condition6
  have _h191 : Nonempty Circle := condition7
  propLogic37 _ _ _ Shared00.fact20 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact80 : T0Space ((Bool) × (Circle)) :=
  propLogic2 _ _ _ Shared03.fact152 Shared00.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact81 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact82 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact83 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact84 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic41 _ _ Shared03.fact135 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact85 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic93 _ _ _ fact84 Shared02.fact110 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact86 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact87 : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogic4 _ _ Shared00.fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact88 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ fact87 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact89 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic9 _ _ Shared00.fact59 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem fact90 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ Shared01.fact290 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
private theorem fact91 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic2 _ _ _ Shared01.fact291 fact90 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
private theorem fact92 : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared00.fact8 fact91 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem fact93 : TopologicalSpace.SeparableSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared00.fact35 Shared01.fact309 (fun _ _ ↦ «conditional_rule.product-separable» (X := (Circle)) (Y := (unitInterval)))
private theorem fact94 : LocallyCompactSpace unitInterval :=
  propLogic11 _ _ _ Shared01.fact297 Shared01.fact290 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact95 : LocallyCompactSpace (Circle × unitInterval) :=
  propLogic12 _ _ _ Shared00.fact29 fact94 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem fact96 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval)) :=
  propLogic135 _ _ _ _ _ _ fact92 fact93 Shared00.fact52 fact95 fact87 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact97 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem fact98 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic95 _ _ _ Shared02.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact99 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic136 _ _ _ fact98 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact100 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic95 _ _ _ Shared02.fact92 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact101 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic136 _ _ _ fact100 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic95 _ _ _ Shared02.fact90 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact103 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic136 _ _ _ fact102 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact104 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic95 _ _ _ Shared02.fact77 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact105 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic136 _ _ _ fact104 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact106 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic34 _ _ _ Shared02.fact129 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact107 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic136 _ _ _ fact106 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact108 : TotallyDisconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic39 _ _ _ Shared02.fact103 Shared02.fact153 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact109 : CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic39 _ _ _ Shared02.fact69 Shared02.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact110 : T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic39 _ _ _ Shared02.fact70 Shared02.fact117 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact111 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic12 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition112 : Nontrivial TopologyByExample.RigidDendrite := by
  have h252 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h255 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition114 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := by
  have h256 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition113
  let : Nonempty TopologyByExample.CantorCubeTwoToC.Space := h256
  have h254 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := inferInstance
  exact h254
private theorem fact115 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h253 : Nontrivial TopologyByExample.RigidDendrite := condition112
  have _h257 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition114
  propLogic137 _ _ _ _ _ Shared03.fact249 fact108 Shared03.fact246 fact111 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact116 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h260 : Nontrivial TopologyByExample.RigidDendrite := condition112
  have _h261 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition114
  propLogic138 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact249 fact108 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact117 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact116 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty TopologyByExample.RigidDendrite := by
  have h267 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h267
private theorem fact119 : ¬(PreconnectedSpace (sp0)) :=
  have _h268 : Nonempty TopologyByExample.RigidDendrite := condition118
  have _h269 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition114
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact120 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic139 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact121 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact119 fact120 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact122 : ¬(DiscreteTopology (sp0)) :=
  propLogic139 _ _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact123 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic93 _ _ _ fact119 fact122 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact124 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h279 : Nontrivial TopologyByExample.RigidDendrite := condition112
  have _h280 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition114
  propLogic38 _ _ _ _ Shared03.fact249 fact108 Shared03.fact261 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact125 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic139 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h285 : Nontrivial TopologyByExample.RigidDendrite := condition112
  have _h286 : Nonempty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) := condition114
  propLogic94 _ _ _ _ Shared03.fact249 fact108 Shared03.fact264 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact127 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic139 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact128 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic91 _ _ _ Shared02.fact88 («conditional_rule.sum-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact129 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic140 _ _ _ fact128 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact130 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic45 _ _ fact129 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact132 : T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic39 _ _ _ Shared02.fact100 Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact133 : T1Space (sp0) :=
  propLogic141 _ _ _ Shared03.fact259 fact132 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact134 : T2Space (sp0) :=
  propLogic141 _ _ _ Shared03.fact245 fact110 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact135 : CompactSpace (sp0) :=
  propLogic141 _ _ _ Shared03.fact244 fact109 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact136 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) :=
  propLogic91 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic140 _ _ _ fact136 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact138 : ¬(Finite (sp0)) :=
  propLogic139 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact139 : T0Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)) :=
  propLogic39 _ _ _ Shared02.fact101 Shared02.fact108 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (ℕ → Bool)))
private theorem fact140 : T0Space (sp0) :=
  propLogic141 _ _ _ Shared03.fact267 fact139 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))
private theorem fact141 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic101 _ _ _ Shared02.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact142 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic101 _ _ _ Shared02.fact92 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact143 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic101 _ _ _ Shared02.fact90 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact144 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic101 _ _ _ Shared02.fact77 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact145 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic109 _ _ _ Shared00.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact146 : CompactSpace (sp2) :=
  propLogic104 _ _ _ Shared02.fact69 Shared00.fact5 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact147 : T2Space (sp2) :=
  propLogic104 _ _ _ Shared02.fact70 Shared00.fact27 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact148 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic12 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact149 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h333 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition113
  have _h334 : Nontrivial Circle := condition9
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact103 Shared00.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact150 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact151 : ¬(PreconnectedSpace (sp2)) :=
  have _h340 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition113
  have _h341 : Nonempty Circle := condition7
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact152 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic112 _ _ _ Shared00.fact40 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact153 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact151 fact152 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact154 : ¬(DiscreteTopology (sp2)) :=
  propLogic103 _ _ _ Shared02.fact91 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact155 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact151 fact154 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact156 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic24 _ _ _ Shared02.fact93 Shared00.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact157 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic104 _ _ _ Shared02.fact97 Shared00.fact31 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact158 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic105 _ _ _ Shared02.fact94 Shared00.fact26 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact159 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic104 _ _ _ Shared02.fact99 Shared00.fact30 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact160 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic24 _ _ _ Shared02.fact89 Shared00.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact161 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact162 : T1Space (sp2) :=
  propLogic104 _ _ _ Shared02.fact100 Shared00.fact38 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact163 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic103 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact164 : ¬(Finite (sp2)) :=
  propLogic103 _ _ _ Shared02.fact76 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact165 : T0Space (sp2) :=
  propLogic104 _ _ _ Shared02.fact101 Shared00.fact37 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact166 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic95 _ _ _ Shared02.fact63 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact167 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic95 _ _ _ Shared02.fact53 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact168 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic95 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact169 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic95 _ _ _ Shared02.fact42 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact170 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic34 _ _ _ Shared03.fact241 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact171 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic34 _ _ _ Shared03.fact223 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition172 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h383 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition173 : Nonempty ℚ := by
  have h385 : Nonempty ℚ := inferInstance
  exact h385
private theorem fact174 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h384 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition172
  have _h386 : Nonempty ℚ := condition173
  propLogic142 _ _ _ _ _ Shared02.fact58 Shared03.fact233 («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact175 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact174 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact176 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact175 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact177 : ¬(PreconnectedSpace (sp3)) :=
  have _h394 : Nonempty TopologyByExample.CantorCubeContinuum.Space := condition172
  have _h395 : Nonempty ℚ := condition173
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact178 : ¬(DiscreteTopology (sp3)) :=
  propLogic91 _ _ _ Shared02.fact52 («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact179 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic93 _ _ _ fact177 fact178 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact180 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic2 _ _ _ Shared02.fact54 Shared03.fact228 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact181 : TopologyByExample.OpenOrbitsSpace (sp3) :=
  propLogic39 _ _ _ Shared02.fact61 Shared03.fact236 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact182 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic99 _ _ _ Shared02.fact55 Shared03.fact232 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact183 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp3) :=
  propLogic39 _ _ _ Shared02.fact65 Shared03.fact235 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact184 : TopologyByExample.NowhereLocallyCompactSpace ℚ :=
  propLogic143 _ _ _ Shared03.fact227 Shared03.fact221 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (ℚ)) (h2 := h2))
private theorem fact185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ Shared02.fact64 Shared03.fact237 Shared02.fact58 fact184 Shared03.fact226 («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact186 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact187 : T1Space (sp3) :=
  propLogic39 _ _ _ Shared02.fact66 Shared03.fact239 («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact188 : T2Space (sp3) :=
  propLogic39 _ _ _ Shared02.fact36 Shared03.fact238 («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact189 : ¬(CompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared03.fact222 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact190 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic91 _ _ _ Shared02.fact60 («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact191 : ¬(Finite (sp3)) :=
  propLogic91 _ _ _ Shared02.fact41 («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact192 : T0Space (sp3) :=
  propLogic39 _ _ _ Shared02.fact67 Shared03.fact240 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic34 _ _ _ Shared02.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact194 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared02.fact130 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact195 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared02.fact127 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact196 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared02.fact111 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact197 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared02.fact129 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nontrivial TopologyByExample.FourPointCrown := by
  have h437 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty (ℕ → Bool) := by
  have h439 : Nonempty (ℕ → Bool) := inferInstance
  exact h439
private theorem fact200 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h438 : Nontrivial TopologyByExample.FourPointCrown := condition198
  have _h440 : Nonempty (ℕ → Bool) := condition199
  propLogic36 _ _ _ _ _ Shared03.fact167 Shared02.fact153 Shared03.fact161 Shared02.fact118 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact201 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h443 : Nontrivial TopologyByExample.FourPointCrown := condition198
  have _h444 : Nonempty (ℕ → Bool) := condition199
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact167 Shared02.fact153 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact202 : T0Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact162 Shared02.fact108 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact203 : ¬(T1Space (sp4)) :=
  propLogic91 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic1 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty TopologyByExample.FourPointCrown := by
  have h454 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h454
private theorem fact206 : ¬(PreconnectedSpace (sp4)) :=
  have _h455 : Nonempty TopologyByExample.FourPointCrown := condition205
  have _h456 : Nonempty (ℕ → Bool) := condition199
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact207 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact181 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact208 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact206 fact207 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact209 : ¬(DiscreteTopology (sp4)) :=
  propLogic37 _ _ _ Shared02.fact110 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact210 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ fact206 fact209 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact211 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic2 _ _ _ Shared03.fact173 Shared02.fact131 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact212 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact175 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact213 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic99 _ _ _ Shared03.fact174 Shared02.fact133 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact214 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact179 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact215 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic145 _ _ _ _ _ _ _ Shared03.fact178 Shared02.fact145 Shared03.fact177 Shared03.fact172 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact216 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact217 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact216 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact218 : ¬(T2Space (sp4)) :=
  propLogic91 _ _ _ Shared03.fact170 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact219 : CompactSpace (sp4) :=
  propLogic39 _ _ _ Shared03.fact160 Shared02.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact220 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact221 : ¬(Finite (sp4)) :=
  propLogic37 _ _ _ Shared02.fact128 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact222 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic34 _ _ _ Shared02.fact98 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact223 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact92 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact224 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact90 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact225 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic34 _ _ _ Shared02.fact77 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact226 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic95 _ _ _ Shared03.fact52 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition227 : Nontrivial (CofiniteTopology ℕ) := by
  have h499 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h499
  have h498 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h499
    exact (inferInstance))
  exact h498
private theorem fact228 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h500 : Nontrivial (CofiniteTopology ℕ) := condition227
  have _h501 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition113
  propLogic36 _ _ _ _ _ Shared03.fact41 Shared02.fact103 Shared03.fact34 Shared02.fact78 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact229 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h504 : Nontrivial (CofiniteTopology ℕ) := condition227
  have _h505 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition113
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact41 Shared02.fact103 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact230 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition231 : Nonempty (CofiniteTopology ℕ) := by
  have h512 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h512
  have h511 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h512
    exact (inferInstance))
  exact h511
private theorem fact232 : ¬(PreconnectedSpace (sp1)) :=
  have _h513 : Nonempty (CofiniteTopology ℕ) := condition231
  have _h514 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := condition113
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact233 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic91 _ _ _ Shared03.fact53 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact234 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact232 fact233 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact235 : ¬(DiscreteTopology (sp1)) :=
  propLogic37 _ _ _ Shared02.fact91 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact236 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic93 _ _ _ fact232 fact235 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact237 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic2 _ _ _ Shared03.fact46 Shared02.fact93 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact238 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic39 _ _ _ Shared03.fact45 Shared02.fact97 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact239 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic99 _ _ _ Shared03.fact47 Shared02.fact94 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact240 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic39 _ _ _ Shared03.fact27 Shared02.fact99 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact241 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic37 _ _ _ Shared02.fact88 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact242 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic45 _ _ fact241 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact243 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic91 _ _ _ Shared03.fact40 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact244 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact245 : T1Space (sp1) :=
  propLogic39 _ _ _ Shared03.fact28 Shared02.fact100 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact246 : ¬(T2Space (sp1)) :=
  propLogic91 _ _ _ Shared03.fact48 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact247 : CompactSpace (sp1) :=
  propLogic39 _ _ _ Shared03.fact33 Shared02.fact69 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact248 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact249 : ¬(Finite (sp1)) :=
  propLogic37 _ _ _ Shared02.fact76 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact250 : T0Space (sp1) :=
  propLogic39 _ _ _ Shared03.fact29 Shared02.fact101 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition251 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := by
  have h552 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nontrivial
  exact h552
private theorem fact252 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h553 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition251
  propLogic49 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact253 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h557 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition251
  propLogic46 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact254 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic9 _ _ fact253 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp5)))
private theorem fact255 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h561 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition251
  propLogic40 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact256 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h564 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition251
  propLogic50 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact257 : CompactSpace (sp5) :=
  propLogic42 _ _ Shared02.fact69 («conditional_rule.countable-power-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact258 : T2Space (sp5) :=
  propLogic42 _ _ Shared02.fact70 («conditional_rule.countable-power-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact259 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  propLogic12 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp5)))
private theorem fact260 : TopologyByExample.HomogeneousSpace (sp5) :=
  propLogic0 _ _ Shared02.fact73 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact261 : TopologyByExample.BihomogeneousSpace (sp5) :=
  propLogic0 _ _ Shared02.fact72 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact262 : TotallySeparatedSpace (sp5) :=
  propLogic42 _ _ Shared02.fact102 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact263 : TopologyByExample.StronglyTwoHomogeneousSpace (sp5) :=
  propLogic18 _ _ _ fact262 fact260 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp5)))
private theorem fact264 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  have _h581 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space := condition251
  propLogic51 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact265 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (sp5)))
private theorem fact266 : TopologyByExample.OpenOrbitsSpace (sp5) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp5)))
private theorem fact267 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  propLogic14 _ _ Shared02.fact94 («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact268 : ZeroDimensionalSpace (sp5) :=
  propLogic42 _ _ Shared02.fact81 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact269 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp5) :=
  propLogic18 _ _ _ fact268 fact266 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp5)))
private theorem fact270 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  propLogic41 _ _ Shared02.fact88 («conditional_rule.countable-power-separable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact271 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic45 _ _ fact270 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact272 : TopologyByExample.AdmitsTopologicalGroupStructure (sp5) :=
  propLogic146 _ _ Shared02.fact71 («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact273 : T1Space (sp5) :=
  propLogic42 _ _ Shared02.fact100 («conditional_rule.countable-power-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact274 : ¬(PreconnectedSpace (sp5)) :=
  propLogic41 _ _ Shared02.fact84 («conditional_rule.countable-power-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact275 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic41 _ _ Shared02.fact96 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact276 : ¬(Subsingleton TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ Shared02.fact91 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact277 : ¬(DiscreteTopology (sp5)) :=
  propLogic47 _ _ fact276 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact278 : ¬(SecondCountableTopology (sp5)) :=
  propLogic41 _ _ Shared02.fact75 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact279 : ¬(Finite (sp5)) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp5)))
private theorem fact280 : T0Space (sp5) :=
  propLogic42 _ _ Shared02.fact101 («conditional_rule.countable-power-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle))) :=
  have _h616 : Nonempty (ℕ → Bool) := condition199
  have _h617 : Nonempty Circle := condition7
  propLogic101 _ _ _ Shared02.fact146 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact282 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h620 : Nonempty (ℕ → Bool) := condition199
  have _h621 : Nonempty Circle := condition7
  propLogic101 _ _ _ Shared02.fact130 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact283 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h624 : Nonempty (ℕ → Bool) := condition199
  have _h625 : Nonempty Circle := condition7
  propLogic101 _ _ _ Shared02.fact127 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact284 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h628 : Nonempty (ℕ → Bool) := condition199
  have _h629 : Nonempty Circle := condition7
  propLogic101 _ _ _ Shared02.fact111 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact285 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h632 : Nonempty (ℕ → Bool) := condition199
  have _h633 : Nonempty Circle := condition7
  propLogic101 _ _ _ Shared02.fact129 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact286 : CompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact114 Shared00.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact287 : T2Space ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact117 Shared00.fact27 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact288 : TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × (Circle)) :=
  propLogic12 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((ℕ → Bool) × (Circle))))
private theorem fact289 : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact126 Shared00.fact22 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact290 : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ fact82 Shared00.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact291 : ¬(PreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h647 : Nonempty (ℕ → Bool) := condition199
  have _h648 : Nonempty Circle := condition7
  propLogic103 _ _ _ fact84 («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact292 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle))) :=
  have _h651 : Nonempty (ℕ → Bool) := condition199
  have _h652 : Nonempty Circle := condition7
  propLogic112 _ _ _ Shared00.fact40 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact293 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic92 _ _ _ fact291 fact292 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → Bool) × (Circle))) (h2 := h2))
private theorem fact294 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  have _h656 : Nonempty (ℕ → Bool) := condition199
  have _h657 : Nonempty Circle := condition7
  propLogic122 _ _ _ _ _ Shared02.fact126 fact85 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact295 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact131 Shared00.fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact296 : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact140 Shared00.fact31 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact297 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × (Circle))) :=
  have _h664 : Nonempty (ℕ → Bool) := condition199
  have _h665 : Nonempty Circle := condition7
  propLogic101 _ _ _ Shared02.fact133 («conditional_rule.product-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact298 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact120 Shared00.fact8 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact299 : SecondCountableTopology ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact145 Shared00.fact36 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact300 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ Shared03.fact126 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
private theorem fact301 : RegularSpace Bool :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
private theorem fact302 : RegularSpace (ℕ → Bool) :=
  propLogic42 _ _ fact301 («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact303 : RegularSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ fact302 Shared00.fact33 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact304 : BaireSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared02.fact120 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem fact305 : BaireSpace ((ℕ → Bool) × (Circle)) :=
  have _h684 : Nonempty (ℕ → Bool) := condition199
  have _h685 : Nonempty Circle := condition7
  propLogic123 _ _ _ _ _ _ _ fact304 Shared00.fact29 Shared00.fact41 («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact306 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle))) :=
  have _h688 : Nonempty (ℕ → Bool) := condition199
  have _h689 : Nonempty Circle := condition7
  propLogic109 _ _ _ Shared00.fact32 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact307 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h692 : Nonempty (ℕ → Bool) := condition199
  have _h693 : Nonempty Circle := condition7
  propLogic103 _ _ _ Shared02.fact138 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact308 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic124 _ _ _ _ _ _ _ _ fact287 fact299 fact289 fact303 fact305 fact306 fact307 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → Bool) × (Circle))) (h7 := h7))
private theorem fact309 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic17 _ _ _ fact298 fact308 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := ((ℕ → Bool) × (Circle))))
private theorem fact310 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ fact81 Shared00.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact311 : T1Space ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact150 Shared00.fact38 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact312 : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact139 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact313 : ¬(DiscreteTopology ((ℕ → Bool) × (Circle))) :=
  have _h704 : Nonempty Circle := condition7
  propLogic80 _ _ Shared02.fact110 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact314 : ¬(Finite ((ℕ → Bool) × (Circle))) :=
  have _h707 : Nonempty (ℕ → Bool) := condition199
  have _h708 : Nonempty Circle := condition7
  propLogic103 _ _ _ Shared02.fact128 («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact315 : T0Space ((ℕ → Bool) × (Circle)) :=
  propLogic24 _ _ _ Shared02.fact108 Shared00.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (Circle)))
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
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared02.fact146, Shared02.fact130, Shared02.fact127, Shared02.fact111, Shared02.fact129, Shared02.fact118, Shared02.fact126, fact82, fact83, fact85, Shared02.fact131, Shared02.fact140, Shared02.fact133, Shared02.fact104, Shared02.fact122, fact81, Shared02.fact150, Shared02.fact117, Shared02.fact114, fact84, Shared02.fact139, Shared02.fact110, Shared02.fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared02.fact146) (dec_false Shared02.fact130) (dec_false Shared02.fact127) (dec_false Shared02.fact111) (dec_false Shared02.fact129) (dec_true Shared02.fact118) (dec_true Shared02.fact126) (dec_true fact82) (dec_true fact83) (dec_false fact85) (dec_true Shared02.fact131) (dec_true Shared02.fact140) (dec_false Shared02.fact133) (dec_true Shared02.fact104) (dec_true Shared02.fact122) (dec_true fact81) (dec_true Shared02.fact150) (dec_true Shared02.fact117) (dec_true Shared02.fact114) (dec_false fact84) (dec_true Shared02.fact139) (dec_false Shared02.fact110) (dec_false Shared02.fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared02.fact108, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared00.fact34, Shared00.fact21, Shared00.fact19, Shared00.fact3, Shared00.fact2, fact5, Shared00.fact22, Shared00.fact1, fact86, fact68, Shared00.fact18, Shared00.fact31, Shared00.fact26, Shared00.fact30, Shared00.fact14, Shared00.fact0, Shared00.fact38, Shared00.fact27, Shared00.fact5, Shared00.fact10, Shared00.fact6, Shared00.fact13, Shared00.fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared00.fact34) (dec_false Shared00.fact21) (dec_false Shared00.fact19) (dec_false Shared00.fact3) (dec_false Shared00.fact2) (dec_true fact5) (dec_true Shared00.fact22) (dec_true Shared00.fact1) (dec_true fact86) (dec_false fact68) (dec_true Shared00.fact18) (dec_true Shared00.fact31) (dec_false Shared00.fact26) (dec_true Shared00.fact30) (dec_true Shared00.fact14) (dec_true Shared00.fact0) (dec_true Shared00.fact38) (dec_true Shared00.fact27) (dec_true Shared00.fact5) (dec_true Shared00.fact10) (dec_true Shared00.fact6) (dec_false Shared00.fact13) (dec_false Shared00.fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared00.fact37, realises29⟩
-- 00000100001000001111100: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (T1Space (Circle × unitInterval)) ∧ (T2Space (Circle × unitInterval)) ∧ (CompactSpace (Circle × unitInterval)) ∧ (PreconnectedSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (¬(DiscreteTopology (Circle × unitInterval))) ∧ (¬(Finite (Circle × unitInterval))) := ⟨Shared00.fact62, Shared00.fact56, Shared00.fact53, Shared00.fact43, Shared00.fact71, Shared00.fact49, Shared00.fact59, fact87, fact88, fact89, Shared00.fact57, Shared00.fact61, Shared00.fact58, Shared00.fact66, fact96, fact97, Shared00.fact70, Shared00.fact48, Shared00.fact45, Shared00.fact52, Shared00.fact60, Shared00.fact54, Shared00.fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  Core.mk_realises 2032672 (dec_false Shared00.fact62) (dec_false Shared00.fact56) (dec_false Shared00.fact53) (dec_false Shared00.fact43) (dec_false Shared00.fact71) (dec_true Shared00.fact49) (dec_false Shared00.fact59) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true Shared00.fact57) (dec_false Shared00.fact61) (dec_false Shared00.fact58) (dec_false Shared00.fact66) (dec_false fact96) (dec_false fact97) (dec_true Shared00.fact70) (dec_true Shared00.fact48) (dec_true Shared00.fact45) (dec_true Shared00.fact52) (dec_true Shared00.fact60) (dec_false Shared00.fact54) (dec_false Shared00.fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2032672 : Nat).testBit i.val) :=
  ⟨(Circle × unitInterval), inferInstance, Shared00.fact69, realises57⟩
-- 00000100000010101110000: sum(rigid-dendrite, sum(cantor-cube-two-to-c, cantor-set))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))))) := ⟨fact99, fact101, fact103, fact105, fact107, fact115, fact116, fact117, fact121, fact123, fact124, fact125, fact126, fact127, fact130, fact131, fact133, fact134, fact135, fact119, fact137, fact122, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))) = (fun i ↦ (479264 : Nat).testBit i.val) :=
  Core.mk_realises 479264 (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact121) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_true fact130) (dec_false fact131) (dec_true fact133) (dec_true fact134) (dec_true fact135) (dec_false fact119) (dec_false fact137) (dec_false fact122) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (479264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (ℕ → Bool))), inferInstance, fact140, realises70⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨fact141, fact142, fact143, fact144, fact145, fact148, fact149, fact150, fact153, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact147, fact146, fact151, fact163, fact154, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact153) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_true fact162) (dec_true fact147) (dec_true fact146) (dec_false fact151) (dec_false fact163) (dec_false fact154) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact165, realises72⟩
-- 00000000001101001100000: sum(cantor-cube-continuum, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) := ⟨fact166, fact167, fact168, fact169, fact170, fact171, fact174, fact175, fact176, fact179, fact180, fact181, fact182, fact183, fact185, fact186, fact187, fact188, fact189, fact177, fact190, fact178, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)) = (fun i ↦ (207872 : Nat).testBit i.val) :=
  Core.mk_realises 207872 (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_false fact182) (dec_true fact183) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact177) (dec_false fact190) (dec_false fact178) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (207872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)), inferInstance, fact192, realises109⟩
-- 00000100001000000010000: sum(four-point-crown, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) := ⟨fact193, fact194, fact195, fact196, fact197, fact200, fact201, fact204, fact208, fact210, fact211, fact212, fact213, fact214, fact215, fact217, fact203, fact218, fact219, fact206, fact220, fact209, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)) = (fun i ↦ (263200 : Nat).testBit i.val) :=
  Core.mk_realises 263200 (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact200) (dec_false fact201) (dec_false fact204) (dec_false fact208) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact217) (dec_false fact203) (dec_false fact218) (dec_true fact219) (dec_false fact206) (dec_false fact220) (dec_false fact209) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)), inferInstance, fact202, realises137⟩
-- 00000100001101101010000: sum(cofinite-naturals, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact222, fact223, fact224, fact225, fact226, fact228, fact229, fact230, fact234, fact236, fact237, fact238, fact239, fact240, fact242, fact244, fact245, fact246, fact247, fact232, fact248, fact235, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (355360 : Nat).testBit i.val) :=
  Core.mk_realises 355360 (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_true fact228) (dec_false fact229) (dec_false fact230) (dec_false fact234) (dec_false fact236) (dec_true fact237) (dec_true fact238) (dec_false fact239) (dec_true fact240) (dec_true fact242) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_true fact247) (dec_false fact232) (dec_false fact248) (dec_false fact235) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (355360 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact250, realises158⟩
-- 00000111101101111110000: countable-power(cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T1Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (T2Space (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (CompactSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨fact252, fact254, fact253, fact255, fact256, fact259, fact260, fact261, fact263, fact264, fact265, fact266, fact267, fact269, fact271, fact272, fact273, fact258, fact257, fact274, fact275, fact277, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow (ℕ → (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (519648 : Nat).testBit i.val) :=
  Core.mk_realises 519648 (dec_false fact252) (dec_false fact254) (dec_false fact253) (dec_false fact255) (dec_false fact256) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_true fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_true fact269) (dec_true fact271) (dec_true fact272) (dec_true fact273) (dec_true fact258) (dec_true fact257) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (519648 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, fact280, realises161⟩
-- 00000111001100011110100: product(cantor-set, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle))) ∧ (T1Space ((ℕ → Bool) × (Circle))) ∧ (T2Space ((ℕ → Bool) × (Circle))) ∧ (CompactSpace ((ℕ → Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (Circle))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle)))) ∧ (¬(Finite ((ℕ → Bool) × (Circle)))) := ⟨fact281, fact282, fact283, fact284, fact285, fact288, fact289, fact290, fact293, fact294, fact295, fact296, fact297, fact309, fact308, fact310, fact311, fact287, fact286, fact291, fact312, fact313, fact314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((ℕ → Bool) × (Circle)) = (fun i ↦ (1543392 : Nat).testBit i.val) :=
  Core.mk_realises 1543392 (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact309) (dec_false fact308) (dec_true fact310) (dec_true fact311) (dec_true fact287) (dec_true fact286) (dec_false fact291) (dec_true fact312) (dec_false fact313) (dec_false fact314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1543392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle)), inferInstance, fact315, realises193⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
