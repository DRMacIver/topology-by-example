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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp1 := TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic46 _ _ _ Shared02.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (sp1)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic46 _ _ _ Shared02.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic46 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic46 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic46 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic116 _ _ Shared03.fact62 Shared03.fact62 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have h15 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h15
  have _h14 : Nonempty (sp1) := inferInstance
  have h17 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h17
  have _h16 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h17
    exact (inferInstance))
  propLogic47 _ _ _ _ _ Shared02.fact0 Shared02.fact76 Shared02.fact6 fact5 («conditional_rule.sum-nd-compact-open» (X := (sp1)) (Y := (ℕ)))
private theorem fact7 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic27 _ _ Shared03.fact67 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h23 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h23
  have _h22 : Nonempty (sp1) := inferInstance
  have h25 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h25
  have _h24 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h25
    exact (inferInstance))
  propLogic117 _ _ _ _ _ fact7 Shared02.fact28 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp1)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact10 : ¬(PreconnectedSpace (sp0)) :=
  have h32 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h32
  have _h31 : Nonempty (sp1) := inferInstance
  have h34 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h34
  have _h33 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h34
    exact (inferInstance))
  propLogic49 _ («conditional_rule.sum-not-connected» (X := (sp1)) (Y := (ℕ)))
private theorem fact11 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic27 _ _ Shared03.fact68 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic60 _ _ _ fact11 («conditional_rule.sum-totally-separated» (X := (sp1)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic51 _ _ _ fact10 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact15 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have h45 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h45
  have _h44 : Nonempty (sp1) := inferInstance
  have h47 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h47
  have _h46 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h47
    exact (inferInstance))
  propLogic71 _ _ _ _ Shared02.fact0 fact5 Shared02.fact79 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp1)) (Y := (ℕ)))
private theorem fact16 : ¬(DiscreteTopology (sp1)) :=
  propLogic27 _ _ Shared03.fact56 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic31 _ _ _ _ Shared02.fact75 Shared02.fact84 fact16 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (sp1)))
private theorem fact18 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have h55 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h55
  have _h54 : Nonempty (sp1) := inferInstance
  have h57 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h57
  have _h56 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h57
    exact (inferInstance))
  propLogic72 _ _ _ _ Shared02.fact0 fact5 fact17 («conditional_rule.sum-nd-open-orbits-left» (X := (sp1)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact20 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic52 _ _ _ fact19 Shared02.fact15 («conditional_rule.sum-hfpp-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact22 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic30 _ _ _ _ _ Shared02.fact65 Shared02.fact84 Shared02.fact86 fact16 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (sp1)))
private theorem fact23 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic118 _ _ _ _ _ _ _ _ _ _ Shared02.fact65 Shared02.fact21 fact5 Shared02.fact0 fact22 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp1)) (Y := (ℕ)))
private theorem fact24 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact25 : T1Space (sp0) :=
  propLogic53 _ _ _ Shared02.fact84 Shared02.fact24 («conditional_rule.sum-t1» (X := (sp1)) (Y := (ℕ)))
private theorem fact26 : T2Space (sp0) :=
  propLogic53 _ _ _ Shared02.fact85 Shared02.fact23 («conditional_rule.sum-t2» (X := (sp1)) (Y := (ℕ)))
private theorem fact27 : ¬(CompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (sp1)) (Y := (ℕ)))
private theorem fact28 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic53 _ _ _ Shared02.fact82 Shared02.fact16 («conditional_rule.sum-metrizable» (X := (sp1)) (Y := (ℕ)))
private theorem fact29 : ¬(DiscreteTopology (sp0)) :=
  propLogic60 _ _ _ fact16 («conditional_rule.sum-discrete» (X := (sp1)) (Y := (ℕ)))
private theorem fact30 : ¬(Finite (sp0)) :=
  propLogic50 _ _ _ Shared02.fact1 («conditional_rule.sum-finite» (X := (sp1)) (Y := (ℕ)))
private theorem fact31 : T0Space (sp0) :=
  propLogic53 _ _ _ Shared02.fact69 Shared02.fact22 («conditional_rule.sum-t0» (X := (sp1)) (Y := (ℕ)))
private theorem fact32 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic3 _ _ Shared00.fact49 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact33 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ fact32 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact36 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ fact35 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact37 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact38 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ Shared00.fact49 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact39 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact40 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ fact39 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact41 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h98 : Nonempty Unit := inferInstance
  have _h99 : Nonempty unitInterval := inferInstance
  propLogic47 _ _ _ _ _ Shared01.fact37 Shared01.fact35 Shared00.fact53 Shared00.fact61 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact42 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h102 : Nonempty Unit := inferInstance
  have _h103 : Nonempty unitInterval := inferInstance
  propLogic119 _ _ _ _ _ Shared01.fact55 Shared00.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact43 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact44 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h109 : Nonempty Unit := inferInstance
  have _h110 : Nonempty unitInterval := inferInstance
  propLogic49 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact45 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic50 _ _ _ Shared00.fact69 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact46 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic51 _ _ _ fact44 fact45 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact47 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact48 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic28 _ _ _ Shared01.fact42 Shared00.fact58 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact49 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  have _h120 : Nonempty Unit := inferInstance
  have _h121 : Nonempty unitInterval := inferInstance
  propLogic72 _ _ _ _ Shared01.fact37 Shared00.fact61 Shared00.fact64 («conditional_rule.sum-dn-open-orbits-right» (X := (Unit)) (Y := (unitInterval)))
private theorem fact50 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h124 : Nonempty Unit := inferInstance
  have _h125 : Nonempty unitInterval := inferInstance
  propLogic58 _ _ _ _ Shared01.fact37 Shared01.fact43 Shared00.fact61 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact51 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact52 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.fact48 Shared00.fact66 Shared01.fact37 Shared00.fact61 Shared00.fact56 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact54 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic53 _ _ _ Shared01.fact52 Shared00.fact59 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact55 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic53 _ _ _ Shared01.fact51 Shared00.fact52 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact56 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic53 _ _ _ Shared01.fact34 Shared00.fact50 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact57 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic53 _ _ _ Shared01.fact44 Shared00.fact51 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact58 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic50 _ _ _ Shared00.fact57 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact59 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact60 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic50 _ _ _ fact59 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact61 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic53 _ _ _ Shared01.fact50 Shared00.fact67 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic6 _ _ Shared00.fact63 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact64 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic3 _ _ Shared00.fact63 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact65 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic3 _ _ Shared00.fact64 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact67 : ¬(Countable (sp1)) :=
  propLogic27 _ _ Shared03.fact51 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact68 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic105 _ _ _ Shared02.fact77 fact67 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp1)))
private theorem fact69 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact70 : ¬(PreconnectedSpace (sp1)) :=
  have _h165 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h166 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic49 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact71 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic51 _ _ _ fact70 fact11 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact72 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact73 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic77 _ _ _ _ Shared02.fact72 Shared02.fact69 fact16 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact74 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact6, fact8, fact9, fact13, fact14, fact15, fact18, fact20, fact21, fact23, fact24, fact25, fact26, fact27, fact10, fact28, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact6) (dec_false fact8) (dec_false fact9) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_true fact26) (dec_false fact27) (dec_false fact10) (dec_true fact28) (dec_false fact29) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact31, realises6⟩
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨fact33, fact36, fact37, fact38, fact40, fact41, fact42, fact43, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact44, fact57, fact58, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false fact33) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact40) (dec_true fact41) (dec_false fact42) (dec_false fact43) (dec_false fact46) (dec_false fact47) (dec_true fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_false fact44) (dec_true fact57) (dec_false fact58) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, fact61, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact32, fact35, fact34, Shared00.fact49, fact39, Shared00.fact53, Shared00.fact63, fact62, fact63, fact64, Shared00.fact58, Shared00.fact64, Shared00.fact62, fact65, Shared00.fact56, fact66, Shared00.fact59, Shared00.fact52, Shared00.fact50, Shared00.fact55, Shared00.fact51, Shared00.fact57, fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact32) (dec_false fact35) (dec_false fact34) (dec_false Shared00.fact49) (dec_false fact39) (dec_true Shared00.fact53) (dec_false Shared00.fact63) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true Shared00.fact58) (dec_false Shared00.fact64) (dec_true Shared00.fact62) (dec_false fact65) (dec_false Shared00.fact56) (dec_false fact66) (dec_true Shared00.fact59) (dec_true Shared00.fact52) (dec_true Shared00.fact50) (dec_true Shared00.fact55) (dec_true Shared00.fact51) (dec_false Shared00.fact57) (dec_false fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared00.fact67, realises16⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨Shared02.fact83, Shared02.fact75, Shared02.fact77, Shared02.fact72, Shared02.fact86, Shared02.fact76, fact68, fact69, fact71, fact72, Shared02.fact79, fact17, fact19, fact73, fact22, fact74, Shared02.fact84, Shared02.fact85, Shared02.fact74, fact70, Shared02.fact82, fact16, Shared02.fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false Shared02.fact83) (dec_true Shared02.fact75) (dec_true Shared02.fact77) (dec_true Shared02.fact72) (dec_true Shared02.fact86) (dec_true Shared02.fact76) (dec_false fact68) (dec_false fact69) (dec_false fact71) (dec_false fact72) (dec_false Shared02.fact79) (dec_false fact17) (dec_false fact19) (dec_false fact73) (dec_false fact22) (dec_false fact74) (dec_true Shared02.fact84) (dec_true Shared02.fact85) (dec_true Shared02.fact74) (dec_false fact70) (dec_true Shared02.fact82) (dec_false fact16) (dec_false Shared02.fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, Shared02.fact69, realises41⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
