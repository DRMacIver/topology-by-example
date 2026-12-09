/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
  propLogic42 _ _ _ Shared02.fact19 («conditional_rule.sum-not-rigid-clauses» (X := (sp1)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic42 _ _ _ Shared02.fact12 («conditional_rule.sum-finite-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic42 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic42 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic42 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact5 : CompactSpace (sp1) :=
  propLogic82 _ _ Shared01.fact43 Shared01.fact43 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact6 : T2Space (sp1) :=
  propLogic82 _ _ Shared01.fact44 Shared01.fact44 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic14 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp1)))
private theorem fact8 : ¬(TopologyByExample.HasIsolatedPoint (sp1)) :=
  propLogic117 _ _ Shared01.fact64 Shared01.fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact9 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have h21 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h21
  have _h20 : Nonempty (sp1) := inferInstance
  have h23 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h23
  have _h22 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h23
    exact (inferInstance))
  propLogic43 _ _ _ _ _ Shared02.fact0 fact7 Shared02.fact6 fact8 («conditional_rule.sum-nd-compact-open» (X := (sp1)) (Y := (ℕ)))
private theorem fact10 : ¬(TotallyDisconnectedSpace (sp1)) :=
  propLogic83 _ _ Shared01.fact70 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact11 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have h29 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h29
  have _h28 : Nonempty (sp1) := inferInstance
  have h31 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h31
  have _h30 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h31
    exact (inferInstance))
  propLogic118 _ _ _ _ _ fact10 Shared02.fact28 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp1)) (Y := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact13 : ¬(PreconnectedSpace (sp0)) :=
  have h38 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h38
  have _h37 : Nonempty (sp1) := inferInstance
  have h40 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h40
  have _h39 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h40
    exact (inferInstance))
  propLogic45 _ («conditional_rule.sum-not-connected» (X := (sp1)) (Y := (ℕ)))
private theorem fact14 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic83 _ _ Shared01.fact71 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic56 _ _ _ fact14 («conditional_rule.sum-totally-separated» (X := (sp1)) (Y := (ℕ)))
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic47 _ _ _ fact13 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact18 : TopologyByExample.FiniteHomeomorphismGroup (sp1) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem fact19 : ¬(Finite (sp1)) :=
  propLogic83 _ _ Shared01.fact61 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic19 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (sp1)))
private theorem fact21 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have h55 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h55
  have _h54 : Nonempty (sp1) := inferInstance
  have h57 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h57
  have _h56 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h57
    exact (inferInstance))
  propLogic67 _ _ _ _ Shared02.fact0 fact8 fact20 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp1)) (Y := (ℕ)))
private theorem fact22 : T1Space (sp1) :=
  propLogic82 _ _ Shared01.fact54 Shared01.fact54 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact23 : ¬(DiscreteTopology (sp1)) :=
  propLogic83 _ _ Shared01.fact58 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic115 _ _ _ _ fact18 fact22 fact23 (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (sp1)))
private theorem fact25 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have h67 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  let : Nonempty TopologyByExample.RigidDendrite := h67
  have _h66 : Nonempty (sp1) := inferInstance
  have h69 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h69
  have _h68 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h69
    exact (inferInstance))
  propLogic68 _ _ _ _ Shared02.fact0 fact8 fact24 («conditional_rule.sum-nd-open-orbits-left» (X := (sp1)) (Y := (ℕ)))
private theorem fact26 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact27 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic48 _ _ _ fact26 Shared02.fact15 («conditional_rule.sum-hfpp-reflects» (X := (sp1)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact25 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact29 : TopologicalSpace.SeparableSpace (sp1) :=
  propLogic82 _ _ Shared01.fact53 Shared01.fact53 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact30 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp1)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic17 _ _ _ _ _ fact29 fact22 fact30 fact23 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (sp1)))
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ fact29 Shared02.fact21 fact8 Shared02.fact0 fact31 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp1)) (Y := (ℕ)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact34 : T1Space (sp0) :=
  propLogic49 _ _ _ fact22 Shared02.fact24 («conditional_rule.sum-t1» (X := (sp1)) (Y := (ℕ)))
private theorem fact35 : T2Space (sp0) :=
  propLogic49 _ _ _ fact6 Shared02.fact23 («conditional_rule.sum-t2» (X := (sp1)) (Y := (ℕ)))
private theorem fact36 : ¬(CompactSpace (sp0)) :=
  propLogic46 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (sp1)) (Y := (ℕ)))
private theorem fact37 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic82 _ _ Shared01.fact66 Shared01.fact66 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic49 _ _ _ fact37 Shared02.fact16 («conditional_rule.sum-metrizable» (X := (sp1)) (Y := (ℕ)))
private theorem fact39 : ¬(DiscreteTopology (sp0)) :=
  propLogic56 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (sp1)) (Y := (ℕ)))
private theorem fact40 : ¬(Finite (sp0)) :=
  propLogic46 _ _ _ Shared02.fact1 («conditional_rule.sum-finite» (X := (sp1)) (Y := (ℕ)))
private theorem fact41 : T0Space (sp1) :=
  propLogic82 _ _ Shared01.fact68 Shared01.fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : T0Space (sp0) :=
  propLogic49 _ _ _ fact41 Shared02.fact22 («conditional_rule.sum-t0» (X := (sp1)) (Y := (ℕ)))
private theorem fact43 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact41 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact44 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ fact43 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact46 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact47 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ fact46 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ fact45 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact49 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact50 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact51 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic42 _ _ _ fact50 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact52 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h118 : Nonempty Unit := inferInstance
  have _h119 : Nonempty unitInterval := inferInstance
  propLogic43 _ _ _ _ _ Shared03.fact35 Shared03.fact33 Shared02.fact45 Shared02.fact54 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h122 : Nonempty Unit := inferInstance
  have _h123 : Nonempty unitInterval := inferInstance
  propLogic120 _ _ _ _ _ Shared03.fact54 Shared02.fact63 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact54 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact53 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact55 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h129 : Nonempty Unit := inferInstance
  have _h130 : Nonempty unitInterval := inferInstance
  propLogic45 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact56 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ Shared02.fact64 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact57 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic47 _ _ _ fact55 fact56 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact58 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact59 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic13 _ _ _ Shared03.fact40 Shared02.fact51 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  have _h140 : Nonempty Unit := inferInstance
  have _h141 : Nonempty unitInterval := inferInstance
  propLogic68 _ _ _ _ Shared03.fact35 Shared02.fact54 Shared02.fact57 («conditional_rule.sum-dn-open-orbits-right» (X := (Unit)) (Y := (unitInterval)))
private theorem fact61 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h144 : Nonempty Unit := inferInstance
  have _h145 : Nonempty unitInterval := inferInstance
  propLogic54 _ _ _ _ Shared03.fact35 Shared03.fact41 Shared02.fact54 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact47 Shared02.fact61 Shared03.fact35 Shared02.fact54 Shared02.fact48 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic6 _ _ fact54 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact65 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic49 _ _ _ Shared03.fact51 Shared02.fact52 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact66 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic49 _ _ _ Shared03.fact52 Shared02.fact44 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic49 _ _ _ Shared03.fact32 Shared02.fact42 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact68 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic49 _ _ _ Shared03.fact42 Shared02.fact43 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact69 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ Shared02.fact50 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact70 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact71 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic46 _ _ _ fact70 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact72 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic49 _ _ _ Shared03.fact49 Shared02.fact62 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic6 _ _ Shared02.fact56 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact74 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact75 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact56 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact76 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
private theorem fact77 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic6 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact78 : ¬(TopologyByExample.RigidSpace (sp1)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact79 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp1)))
private theorem fact80 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem fact81 : ¬(Countable (sp1)) :=
  propLogic83 _ _ Shared01.fact52 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact82 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  propLogic103 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (sp1)))
private theorem fact83 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact84 : ¬(PreconnectedSpace (sp1)) :=
  have _h187 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  have _h188 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  propLogic45 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact85 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic47 _ _ _ fact84 fact14 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact86 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact87 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic73 _ _ _ _ fact80 fact41 fact23 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (sp1)))
private theorem fact88 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact9, fact11, fact12, fact16, fact17, fact21, fact25, fact27, fact28, fact32, fact33, fact34, fact35, fact36, fact13, fact38, fact39, fact40⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact9) (dec_false fact11) (dec_false fact12) (dec_false fact16) (dec_false fact17) (dec_false fact21) (dec_false fact25) (dec_false fact27) (dec_false fact28) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact13) (dec_true fact38) (dec_false fact39) (dec_false fact40)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact42, realises6⟩
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨fact44, fact47, fact48, fact49, fact51, fact52, fact53, fact54, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact55, fact68, fact69, fact71⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false fact44) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_false fact55) (dec_true fact68) (dec_false fact69) (dec_false fact71)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, fact72, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact43, fact46, fact45, Shared02.fact41, fact50, Shared02.fact45, Shared02.fact56, fact73, fact74, fact75, Shared02.fact51, Shared02.fact57, Shared02.fact55, fact76, Shared02.fact48, fact77, Shared02.fact52, Shared02.fact44, Shared02.fact42, Shared02.fact47, Shared02.fact43, Shared02.fact50, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact43) (dec_false fact46) (dec_false fact45) (dec_false Shared02.fact41) (dec_false fact50) (dec_true Shared02.fact45) (dec_false Shared02.fact56) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true Shared02.fact51) (dec_false Shared02.fact57) (dec_true Shared02.fact55) (dec_false fact76) (dec_false Shared02.fact48) (dec_false fact77) (dec_true Shared02.fact52) (dec_true Shared02.fact44) (dec_true Shared02.fact42) (dec_true Shared02.fact47) (dec_true Shared02.fact43) (dec_false Shared02.fact50) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared02.fact62, realises16⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨fact78, fact18, fact79, fact80, fact30, fact7, fact82, fact83, fact85, fact86, fact20, fact24, fact26, fact87, fact31, fact88, fact22, fact6, fact5, fact84, fact37, fact23, fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false fact78) (dec_true fact18) (dec_true fact79) (dec_true fact80) (dec_true fact30) (dec_true fact7) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact86) (dec_false fact20) (dec_false fact24) (dec_false fact26) (dec_false fact87) (dec_false fact31) (dec_false fact88) (dec_true fact22) (dec_true fact6) (dec_true fact5) (dec_false fact84) (dec_true fact37) (dec_false fact23) (dec_false fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, fact41, realises41⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
