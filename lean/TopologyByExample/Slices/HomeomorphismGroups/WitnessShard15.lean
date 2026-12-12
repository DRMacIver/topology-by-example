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
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMill.All
public import TopologyByExample.Spaces.VanMill.Construction
import TopologyByExample.Spaces.VanMill.Main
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
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev sp1 := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp2 := TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic53 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (sp2)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic53 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (sp2)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic53 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (sp2)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic53 _ _ _ Shared02.fact42 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp2)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic53 _ _ _ Shared02.fact65 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp2)) (Y := (ℕ)))
private theorem fact5 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact7 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) :=
  propLogic165 _ _ Shared02.fact113 Shared02.fact113 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.RigidDendrite := by
  have h17 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty (sp2) := by
  have h18 : Nonempty TopologyByExample.RigidDendrite := condition8
  let : Nonempty TopologyByExample.RigidDendrite := h18
  have h16 : Nonempty (sp2) := inferInstance
  exact h16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty ℕ := by
  have h21 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h21
  have h20 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h21
    exact (inferInstance))
  exact h20
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h19 : Nonempty (sp2) := condition9
  have _h22 : Nonempty ℕ := condition10
  propLogic82 _ _ _ _ _ Shared02.fact40 fact6 Shared02.fact46 fact7 («conditional_rule.sum-nd-compact-open» (X := (sp2)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp2)) :=
  propLogic149 _ _ Shared02.fact119 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h27 : Nonempty (sp2) := condition9
  have _h28 : Nonempty ℕ := condition10
  propLogic117 _ _ _ _ _ fact12 Shared02.fact68 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp2)) (Y := (ℕ)))
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact15 : ¬(PreconnectedSpace (sp1)) :=
  have _h34 : Nonempty (sp2) := condition9
  have _h35 : Nonempty ℕ := condition10
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (sp2)) (Y := (ℕ)))
private theorem fact16 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic149 _ _ Shared02.fact120 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic62 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (sp2)) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic59 _ _ _ fact15 fact17 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact19 : ¬(DiscreteTopology (sp2)) :=
  propLogic149 _ _ Shared02.fact108 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(DiscreteTopology (sp1)) :=
  propLogic62 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (sp2)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic49 _ _ _ fact15 fact20 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact22 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact23 : ¬(Countable (sp2)) :=
  propLogic149 _ _ Shared02.fact103 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic9 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact25 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h55 : Nonempty (sp2) := condition9
  have _h56 : Nonempty ℕ := condition10
  propLogic123 _ _ _ _ Shared02.fact40 fact7 fact24 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp2)) (Y := (ℕ)))
private theorem fact26 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic149 _ _ Shared02.fact116 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic62 _ _ _ fact26 («conditional_rule.sum-open-orbits» (X := (sp2)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic86 _ _ _ fact28 Shared02.fact55 («conditional_rule.sum-hfpp-reflects» (X := (sp2)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic11 _ _ fact27 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact123 fact26 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact32 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  propLogic166 _ _ _ _ _ _ _ _ _ _ Shared02.fact124 Shared02.fact61 fact7 Shared02.fact40 fact31 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp2)) (Y := (ℕ)))
private theorem fact33 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact34 : T1Space (sp1) :=
  propLogic54 _ _ _ Shared02.fact126 Shared02.fact64 («conditional_rule.sum-t1» (X := (sp2)) (Y := (ℕ)))
private theorem fact35 : T2Space (sp1) :=
  propLogic54 _ _ _ Shared02.fact127 Shared02.fact63 («conditional_rule.sum-t2» (X := (sp2)) (Y := (ℕ)))
private theorem fact36 : ¬(CompactSpace (sp1)) :=
  propLogic84 _ _ _ Shared02.fact45 («conditional_rule.sum-compact» (X := (sp2)) (Y := (ℕ)))
private theorem fact37 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic54 _ _ _ Shared02.fact122 Shared02.fact56 («conditional_rule.sum-metrizable» (X := (sp2)) (Y := (ℕ)))
private theorem fact38 : ¬(Finite (sp1)) :=
  propLogic84 _ _ _ Shared02.fact41 («conditional_rule.sum-finite» (X := (sp2)) (Y := (ℕ)))
private theorem fact39 : T0Space (sp1) :=
  propLogic54 _ _ _ Shared02.fact125 Shared02.fact62 («conditional_rule.sum-t0» (X := (sp2)) (Y := (ℕ)))
private theorem fact40 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic11 _ _ Shared01.fact89 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact41 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic53 _ _ _ fact40 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact42 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact43 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic11 _ _ fact42 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact44 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic53 _ _ _ fact43 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact45 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic53 _ _ _ fact42 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic53 _ _ _ Shared01.fact89 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact48 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic53 _ _ _ fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty Unit := by
  have h99 : Nonempty Unit := inferInstance
  exact h99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty unitInterval := by
  have h101 : Nonempty unitInterval := inferInstance
  exact h101
private theorem fact51 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h100 : Nonempty Unit := condition49
  have _h102 : Nonempty unitInterval := condition50
  propLogic82 _ _ _ _ _ Shared03.fact55 Shared03.fact53 Shared01.fact93 Shared01.fact103 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h105 : Nonempty Unit := condition49
  have _h106 : Nonempty unitInterval := condition50
  propLogic167 _ _ _ _ _ Shared03.fact73 Shared01.fact111 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact54 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h112 : Nonempty Unit := condition49
  have _h113 : Nonempty unitInterval := condition50
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact55 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ Shared01.fact112 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact56 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic59 _ _ _ fact54 fact55 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact57 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ Shared01.fact98 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic49 _ _ _ fact54 fact57 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact59 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic85 _ _ _ Shared03.fact61 Shared01.fact100 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ Shared01.fact106 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact61 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h127 : Nonempty Unit := condition49
  have _h128 : Nonempty unitInterval := condition50
  propLogic88 _ _ _ _ Shared03.fact55 Shared03.fact62 Shared01.fact103 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic11 _ _ fact60 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact63 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic168 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact67 Shared01.fact109 Shared03.fact55 Shared01.fact103 Shared01.fact96 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact64 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact65 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic54 _ _ _ Shared03.fact71 Shared02.fact31 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact66 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic54 _ _ _ Shared03.fact70 Shared02.fact30 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic54 _ _ _ Shared03.fact52 Shared02.fact1 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact68 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic54 _ _ _ Shared03.fact63 Shared02.fact19 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact69 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact70 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ fact69 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact71 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic54 _ _ _ Shared03.fact69 Shared02.fact32 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact72 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic2 _ _ Shared01.fact105 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact73 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic11 _ _ fact72 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact74 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic11 _ _ Shared01.fact105 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact75 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic11 _ _ Shared01.fact106 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact77 : ¬(TopologyByExample.RigidSpace (sp2)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact78 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem fact79 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact82 : ¬(PreconnectedSpace (sp2)) :=
  have _h166 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h167 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic57 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact83 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic59 _ _ _ fact82 fact16 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact84 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic49 _ _ _ fact82 fact19 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact85 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic11 _ _ fact26 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact87 : ¬(Finite (sp2)) :=
  propLogic149 _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact88 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic113 _ _ fact77 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact89 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact5 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact90 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact22 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact91 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact78 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact92 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact79 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact93 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic27 _ _ fact6 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
private theorem fact94 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h191 : Nonempty (sp2) := condition9
  propLogic104 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact95 : T0Space (sp0) :=
  propLogic27 _ _ Shared02.fact125 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact96 : ¬(T1Space (sp0)) :=
  have _h197 : Nonempty (sp2) := condition9
  propLogic57 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact97 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic25 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact98 : ¬(DiscreteTopology (sp0)) :=
  have _h202 : Nonempty (sp2) := condition9
  propLogic57 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact99 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic112 _ _ _ _ fact91 fact95 fact98 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp0)))
private theorem fact100 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact94 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact101 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic113 _ _ fact24 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact102 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h210 : Nonempty (sp2) := condition9
  propLogic105 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact103 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic106 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact104 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact102 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h217 : Nonempty (sp2) := condition9
  propLogic135 _ _ Shared02.fact124 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact106 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h221 : Nonempty (sp2) := condition9
  propLogic57 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact107 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact108 : ¬(T2Space (sp0)) :=
  have _h225 : Nonempty (sp2) := condition9
  propLogic57 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact109 : CompactSpace (sp0) :=
  propLogic106 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact110 : PreconnectedSpace (sp0) :=
  propLogic106 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact111 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h232 : Nonempty (sp2) := condition9
  propLogic57 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact112 : ¬(Finite (sp0)) :=
  propLogic113 _ _ fact87 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact113 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact114 : TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact115 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact116 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := TopologyByExample.VanMill.not_hasCountableDispersionSet
private theorem fact117 : ¬(Countable TopologyByExample.VanMill.Carrier) :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact118 : ¬(Finite TopologyByExample.VanMill.Carrier) :=
  propLogic11 _ _ fact117 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact119 : ¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier) :=
  propLogic9 _ _ _ fact115 fact118 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact120 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic8 _ _ _ fact114 fact117 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact121 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic11 _ _ fact120 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact122 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact123 : TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact124 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogic42 _ _ _ fact113 fact123 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact125 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogic22 _ _ _ fact123 fact124 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact126 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact127 : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact128 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact129 : T1Space TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact130 : T0Space TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact131 : SecondCountableTopology TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) :=
  propLogic8 _ _ _ fact131 fact117 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact133 : ¬(DiscreteTopology TopologyByExample.VanMill.Carrier) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact134 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic112 _ _ _ _ fact124 fact130 fact133 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact135 : TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact136 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.VanMill.Carrier) :=
  propLogic11 _ _ fact116 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.VanMill.Carrier := by
  have h274 : Nonempty TopologyByExample.VanMill.Carrier := inferInstance
  exact h274
private theorem fact138 : ¬(Subsingleton TopologyByExample.VanMill.Carrier) :=
  have _h275 : Nonempty TopologyByExample.VanMill.Carrier := condition137
  propLogic11 _ _ fact136 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact139 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier) :=
  propLogic17 _ _ _ fact122 fact138 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact140 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic112 _ _ _ _ fact124 fact130 fact133 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact141 : TopologicalSpace.SeparableSpace TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact142 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic38 _ _ _ _ fact141 fact124 fact117 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact143 : T2Space TopologyByExample.VanMill.Carrier :=
  propLogic22 _ _ _ fact130 fact122 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact144 : ¬(TotallyDisconnectedSpace TopologyByExample.VanMill.Carrier) :=
  propLogic11 _ _ fact116 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact145 : ¬(CompactSpace TopologyByExample.VanMill.Carrier) :=
  propLogic23 _ _ _ fact127 fact144 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact146 : PreconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic169 _ _ _ fact113 fact133 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)) (h2 := h2))
private theorem fact147 : CompletelyRegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact148 : RegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact149 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact150 : TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier :=
  propLogic170 _ _ _ _ fact148 fact130 fact149 (fun _ _ _ ↦ «conditional_rule.regular-t0-sigma-locally-finite-base-implies-metrizable» (X := (TopologyByExample.VanMill.Carrier)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact11, fact13, fact14, fact18, fact21, fact25, fact27, fact29, fact30, fact32, fact33, fact34, fact35, fact36, fact15, fact37, fact20, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact11) (dec_false fact13) (dec_false fact14) (dec_false fact18) (dec_false fact21) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_true fact35) (dec_false fact36) (dec_false fact15) (dec_true fact37) (dec_false fact20) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact39, realises6⟩
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨fact41, fact44, fact45, fact46, fact48, fact51, fact52, fact53, fact56, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact54, fact68, fact57, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false fact41) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact48) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact56) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_false fact54) (dec_true fact68) (dec_false fact57) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, fact71, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact40, fact43, fact42, Shared01.fact89, fact47, Shared01.fact93, Shared01.fact105, fact72, fact73, fact74, Shared01.fact100, Shared01.fact106, Shared01.fact104, fact75, Shared01.fact96, fact76, Shared02.fact31, Shared02.fact30, Shared02.fact1, Shared02.fact7, Shared02.fact19, Shared01.fact98, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact40) (dec_false fact43) (dec_false fact42) (dec_false Shared01.fact89) (dec_false fact47) (dec_true Shared01.fact93) (dec_false Shared01.fact105) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true Shared01.fact100) (dec_false Shared01.fact106) (dec_true Shared01.fact104) (dec_false fact75) (dec_false Shared01.fact96) (dec_false fact76) (dec_true Shared02.fact31) (dec_true Shared02.fact30) (dec_true Shared02.fact1) (dec_true Shared02.fact7) (dec_true Shared02.fact19) (dec_false Shared01.fact98) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared02.fact32, realises16⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨fact77, fact5, fact22, fact78, fact79, fact6, fact80, fact81, fact83, fact84, fact24, fact26, fact28, fact85, fact31, fact86, Shared02.fact126, Shared02.fact127, Shared02.fact121, fact82, Shared02.fact122, fact19, fact87⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false fact77) (dec_true fact5) (dec_true fact22) (dec_true fact78) (dec_true fact79) (dec_true fact6) (dec_false fact80) (dec_false fact81) (dec_false fact83) (dec_false fact84) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact85) (dec_false fact31) (dec_false fact86) (dec_true Shared02.fact126) (dec_true Shared02.fact127) (dec_true Shared02.fact121) (dec_false fact82) (dec_true Shared02.fact122) (dec_false fact19) (dec_false fact87)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, Shared02.fact125, realises41⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact97, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact107, fact96, fact108, fact109, fact110, fact111, fact98, fact112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_true fact93) (dec_false fact94) (dec_false fact97) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_false fact107) (dec_false fact96) (dec_false fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact98) (dec_false fact112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact95, realises43⟩
-- 00011111011100011101100: van-mill-boolean-group
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier) ∧ (T1Space TopologyByExample.VanMill.Carrier) ∧ (T2Space TopologyByExample.VanMill.Carrier) ∧ (¬(CompactSpace TopologyByExample.VanMill.Carrier)) ∧ (PreconnectedSpace TopologyByExample.VanMill.Carrier) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier) ∧ (¬(DiscreteTopology TopologyByExample.VanMill.Carrier)) ∧ (¬(Finite TopologyByExample.VanMill.Carrier)) := ⟨fact119, fact121, fact120, fact124, fact125, fact126, fact114, fact123, fact134, fact113, fact115, fact135, fact139, fact140, fact142, fact122, fact129, fact143, fact145, fact146, fact150, fact133, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow (TopologyByExample.VanMill.Carrier) = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  Core.mk_realises 1806072 (dec_false fact119) (dec_false fact121) (dec_false fact120) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_true fact114) (dec_true fact123) (dec_false fact134) (dec_true fact113) (dec_true fact115) (dec_true fact135) (dec_false fact139) (dec_false fact140) (dec_false fact142) (dec_true fact122) (dec_true fact129) (dec_true fact143) (dec_false fact145) (dec_true fact146) (dec_true fact150) (dec_false fact133) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.VanMill.Carrier), inferInstance, fact130, realises92⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
