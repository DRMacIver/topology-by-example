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
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Theorems.RightOrderTopologies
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev sp4 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)
private noncomputable abbrev sp5 := (TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp6 := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp7 := TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
private noncomputable abbrev sp8 := TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite
private noncomputable abbrev sp9 := (Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic34 _ _ _ Shared03.fact112 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic34 _ _ _ Shared03.fact104 («conditional_rule.sum-finite-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic34 _ _ _ Shared03.fact102 («conditional_rule.sum-countable-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic34 _ _ _ Shared03.fact92 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic34 _ _ _ Shared03.fact119 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact5 : TopologyByExample.FiniteHomeomorphismGroup (sp8) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp8)))
private theorem fact7 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic231 _ _ Shared03.fact263 Shared03.fact263 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.RigidDendrite := by
  have h17 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty (sp8) := by
  have h18 : Nonempty TopologyByExample.RigidDendrite := condition8
  let : Nonempty TopologyByExample.RigidDendrite := h18
  have h16 : Nonempty (sp8) := inferInstance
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
private theorem fact11 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h19 : Nonempty (sp8) := condition9
  have _h22 : Nonempty ℕ := condition10
  propLogic120 _ _ _ _ _ Shared03.fact90 fact6 Shared03.fact96 fact7 («conditional_rule.sum-nd-compact-open» (X := (sp8)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic206 _ _ Shared03.fact270 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h27 : Nonempty (sp8) := condition9
  have _h28 : Nonempty ℕ := condition10
  propLogic126 _ _ _ _ _ fact12 Shared03.fact122 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (ℕ)))
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact15 : ¬(PreconnectedSpace (sp6)) :=
  have _h34 : Nonempty (sp8) := condition9
  have _h35 : Nonempty ℕ := condition10
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (ℕ)))
private theorem fact16 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic206 _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic91 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact15 fact17 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact19 : ¬(DiscreteTopology (sp8)) :=
  propLogic206 _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(DiscreteTopology (sp6)) :=
  propLogic91 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic93 _ _ _ fact15 fact20 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact22 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp8)))
private theorem fact23 : ¬(Countable (sp8)) :=
  propLogic206 _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  propLogic28 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp8)))
private theorem fact25 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h55 : Nonempty (sp8) := condition9
  have _h56 : Nonempty ℕ := condition10
  propLogic127 _ _ _ _ Shared03.fact90 fact7 fact24 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp8)) (Y := (ℕ)))
private theorem fact26 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic206 _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic91 _ _ _ fact26 («conditional_rule.sum-open-orbits» (X := (sp8)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic99 _ _ _ fact28 Shared03.fact107 («conditional_rule.sum-hfpp-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic206 _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact30 («conditional_rule.sum-strongly-locally-homogeneous» (X := (sp8)) (Y := (ℕ)))
private theorem fact32 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic78 _ _ Shared03.fact254 Shared03.fact254 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : SecondCountableTopology (sp8) :=
  propLogic78 _ _ Shared03.fact250 Shared03.fact250 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic56 _ _ _ fact33 fact26 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp8)))
private theorem fact35 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic234 _ _ _ _ _ _ _ _ _ _ fact32 Shared03.fact115 fact7 Shared03.fact90 fact34 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp8)) (Y := (ℕ)))
private theorem fact36 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact37 : T1Space (sp8) :=
  propLogic78 _ _ Shared03.fact259 Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : T1Space (sp6) :=
  propLogic39 _ _ _ fact37 Shared03.fact118 («conditional_rule.sum-t1» (X := (sp8)) (Y := (ℕ)))
private theorem fact39 : T2Space (sp8) :=
  propLogic78 _ _ Shared03.fact245 Shared03.fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact40 : T2Space (sp6) :=
  propLogic39 _ _ _ fact39 Shared03.fact117 («conditional_rule.sum-t2» (X := (sp8)) (Y := (ℕ)))
private theorem fact41 : ¬(CompactSpace (sp6)) :=
  propLogic37 _ _ _ Shared03.fact95 («conditional_rule.sum-compact» (X := (sp8)) (Y := (ℕ)))
private theorem fact42 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic78 _ _ Shared03.fact265 Shared03.fact265 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic39 _ _ _ fact42 Shared03.fact109 («conditional_rule.sum-metrizable» (X := (sp8)) (Y := (ℕ)))
private theorem fact44 : ¬(Finite (sp6)) :=
  propLogic37 _ _ _ Shared03.fact91 («conditional_rule.sum-finite» (X := (sp8)) (Y := (ℕ)))
private theorem fact45 : T0Space (sp8) :=
  propLogic78 _ _ Shared03.fact267 Shared03.fact267 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : T0Space (sp6) :=
  propLogic39 _ _ _ fact45 Shared03.fact116 («conditional_rule.sum-t0» (X := (sp8)) (Y := (ℕ)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic9 _ _ Shared01.fact289 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic34 _ _ _ fact47 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact49 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact50 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic9 _ _ fact49 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact51 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic34 _ _ _ fact50 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact52 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic34 _ _ _ fact49 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic34 _ _ _ Shared01.fact289 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact54 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact55 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic34 _ _ _ fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty Unit := by
  have h113 : Nonempty Unit := inferInstance
  exact h113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty unitInterval := by
  have h115 : Nonempty unitInterval := inferInstance
  exact h115
private theorem fact58 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h114 : Nonempty Unit := condition56
  have _h116 : Nonempty unitInterval := condition57
  propLogic120 _ _ _ _ _ Shared00.fact161 Shared00.fact159 Shared01.fact293 Shared01.fact303 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h119 : Nonempty Unit := condition56
  have _h120 : Nonempty unitInterval := condition57
  propLogic220 _ _ _ _ _ Shared00.fact180 Shared01.fact312 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact61 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h126 : Nonempty Unit := condition56
  have _h127 : Nonempty unitInterval := condition57
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ Shared01.fact313 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic92 _ _ _ fact61 fact62 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact64 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ Shared01.fact298 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact65 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic93 _ _ _ fact61 fact64 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic2 _ _ _ Shared00.fact167 Shared01.fact300 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ Shared01.fact306 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact68 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h141 : Nonempty Unit := condition56
  have _h142 : Nonempty unitInterval := condition57
  propLogic108 _ _ _ _ Shared00.fact161 Shared00.fact168 Shared01.fact303 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ Shared01.fact310 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact174 Shared01.fact309 Shared00.fact161 Shared01.fact303 Shared01.fact296 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact72 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic39 _ _ _ Shared00.fact178 Shared01.fact301 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact73 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic39 _ _ _ Shared00.fact177 Shared01.fact292 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact74 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic39 _ _ _ Shared00.fact158 Shared01.fact290 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact75 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic39 _ _ _ Shared00.fact170 Shared01.fact291 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact76 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact77 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic37 _ _ _ fact76 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact78 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic39 _ _ _ Shared00.fact176 Shared01.fact311 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic4 _ _ Shared01.fact305 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic9 _ _ fact79 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic9 _ _ Shared01.fact305 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact83 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic9 _ _ fact83 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact85 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact86 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact87 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact88 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic15 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact89 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact92 : ¬(PreconnectedSpace (sp2)) :=
  have _h186 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h187 : Nonempty (sp8) := condition9
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact93 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic15 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact92 fact93 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact95 : ¬(DiscreteTopology (sp2)) :=
  propLogic15 _ _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic93 _ _ _ fact92 fact95 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact97 : ¬(Countable (sp2)) :=
  propLogic15 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact98 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic28 _ _ _ fact86 fact97 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic15 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact101 : SecondCountableTopology (sp2) :=
  propLogic185 _ _ _ Shared03.fact250 fact33 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic56 _ _ _ fact101 fact89 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact104 : T1Space (sp2) :=
  propLogic185 _ _ _ Shared03.fact259 fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact105 : T2Space (sp2) :=
  propLogic185 _ _ _ Shared03.fact245 fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact106 : CompactSpace (sp8) :=
  propLogic78 _ _ Shared03.fact244 Shared03.fact244 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact107 : CompactSpace (sp2) :=
  propLogic185 _ _ _ Shared03.fact244 fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact108 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic185 _ _ _ Shared03.fact265 fact42 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact109 : ¬(Finite (sp2)) :=
  propLogic15 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact110 : T0Space (sp2) :=
  propLogic185 _ _ _ Shared03.fact267 fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic82 _ _ fact84 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact112 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic73 _ _ fact85 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact113 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic73 _ _ fact86 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact114 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic82 _ _ fact83 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact115 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic73 _ _ fact87 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact116 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic73 _ _ fact88 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty (sp2) := by
  have h236 : Nonempty TopologyByExample.RigidDendrite := condition8
  let : Nonempty TopologyByExample.RigidDendrite := h236
  have h235 : Nonempty (sp2) := inferInstance
  exact h235
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h237 : Nonempty (sp2) := condition117
  propLogic156 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact119 : T0Space (sp0) :=
  propLogic73 _ _ fact110 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact120 : ¬(T1Space (sp0)) :=
  have _h243 : Nonempty (sp2) := condition117
  propLogic90 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic1 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact122 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact121 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact123 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact118 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact124 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic82 _ _ fact98 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact125 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h253 : Nonempty (sp2) := condition117
  propLogic157 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic81 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact127 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact125 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic185 _ _ _ Shared03.fact254 fact32 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h262 : Nonempty (sp2) := condition117
  propLogic191 _ _ fact128 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact130 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h266 : Nonempty (sp2) := condition117
  propLogic90 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic4 _ _ fact130 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact132 : ¬(T2Space (sp0)) :=
  have _h270 : Nonempty (sp2) := condition117
  propLogic90 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact133 : CompactSpace (sp0) :=
  propLogic81 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact134 : PreconnectedSpace (sp0) :=
  propLogic81 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact135 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h277 : Nonempty (sp2) := condition117
  propLogic90 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact136 : ¬(DiscreteTopology (sp0)) :=
  have _h280 : Nonempty (sp2) := condition117
  propLogic90 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact137 : ¬(Finite (sp0)) :=
  propLogic82 _ _ fact109 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic101 _ _ _ Shared03.fact284 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h287 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h287
private theorem fact140 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h288 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h289 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic193 _ _ _ _ _ Shared03.fact275 Shared03.fact278 Shared03.fact256 Shared03.fact263 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact141 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h292 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h293 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic132 _ _ _ _ _ Shared03.fact275 Shared03.fact279 Shared03.fact257 Shared03.fact263 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact142 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic101 _ _ _ Shared03.fact272 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact143 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h298 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h299 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic194 _ _ _ _ _ Shared03.fact275 Shared03.fact289 Shared03.fact269 Shared03.fact263 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact144 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h302 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h303 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic132 _ _ _ _ _ Shared03.fact275 Shared03.fact276 Shared03.fact246 Shared03.fact263 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact145 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ Shared03.fact273 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h311 : (DiscreteTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1
      let : DiscreteTopology TopologyByExample.ThreePointDiscrete := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder)
    have h310 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := propLogic0 (DiscreteTopology TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) Shared03.fact275 h311
    exact h310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := by
  first
  | infer_instance
  |
    have h312 : (SecondCountableTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ThreePointDiscrete := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
    have h307 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := propLogic24 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) (SecondCountableTopology TopologyByExample.ThreePointDiscrete) fact145 fact146 h312
    exact h307
private theorem fact148 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic71 _ _ _ _ Shared03.fact274 fact147 Shared03.fact277 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nontrivial TopologyByExample.RigidDendrite := by
  have h315 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h315
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h314 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h316 : Nontrivial TopologyByExample.RigidDendrite := condition149
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ fact148 Shared03.fact249 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact151 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact150 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact152 : ¬(PreconnectedSpace (sp5)) :=
  have _h322 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h323 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact153 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic112 _ _ _ Shared03.fact271 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact154 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact152 fact153 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact155 : ¬(DiscreteTopology (sp5)) :=
  propLogic112 _ _ _ Shared03.fact258 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact156 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic93 _ _ _ fact152 fact155 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact157 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h333 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h334 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic127 _ _ _ _ Shared03.fact275 Shared03.fact263 Shared03.fact261 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact158 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic112 _ _ _ Shared03.fact266 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact159 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h339 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h340 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic108 _ _ _ _ Shared03.fact275 Shared03.fact264 Shared03.fact263 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic112 _ _ _ Shared03.fact268 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact161 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact162 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h347 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h348 : Nontrivial TopologyByExample.RigidDendrite := condition149
  propLogic179 _ _ _ _ _ _ _ _ _ _ _ fact161 Shared03.fact254 fact148 Shared03.fact249 Shared03.fact255 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact163 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact164 : T1Space (sp5) :=
  propLogic104 _ _ _ Shared03.fact288 Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact165 : T2Space (sp5) :=
  propLogic104 _ _ _ Shared03.fact287 Shared03.fact245 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact166 : CompactSpace (sp5) :=
  propLogic104 _ _ _ Shared03.fact274 Shared03.fact244 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact167 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic104 _ _ _ Shared03.fact283 Shared03.fact265 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact168 : ¬(Finite (sp5)) :=
  propLogic112 _ _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact169 : T0Space (sp5) :=
  propLogic104 _ _ _ Shared03.fact286 Shared03.fact267 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact170 : ¬(TopologyByExample.RigidSpace (sp7)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact171 : TopologyByExample.FiniteHomeomorphismGroup (sp7) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact172 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp7)))
private theorem fact173 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact174 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp7)))
private theorem fact175 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp7)))
private theorem fact176 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic206 _ _ Shared03.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp7)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h378 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h378
private theorem fact180 : ¬(PreconnectedSpace (sp7)) :=
  have _h379 : Nonempty TopologyByExample.OpenRigidDendrite := condition179
  have _h380 : Nonempty TopologyByExample.OpenRigidDendrite := condition179
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact181 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic206 _ _ Shared03.fact218 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact182 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact180 fact181 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact183 : ¬(DiscreteTopology (sp7)) :=
  propLogic206 _ _ Shared03.fact207 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact184 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic93 _ _ _ fact180 fact183 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact185 : ¬(Countable (sp7)) :=
  propLogic206 _ _ Shared03.fact196 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact186 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  propLogic28 _ _ _ fact172 fact185 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp7)))
private theorem fact187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact188 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic206 _ _ Shared03.fact213 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact189 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic56 _ _ _ Shared02.fact297 fact176 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp7)))
private theorem fact190 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact191 : ¬(CompactSpace (sp7)) :=
  propLogic206 _ _ Shared03.fact186 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact192 : ¬(Finite (sp7)) :=
  propLogic206 _ _ Shared03.fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp8)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact194 : TopologyByExample.AbelianHomeomorphismGroup (sp8) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem fact195 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp8)))
private theorem fact196 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp8)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact198 : ¬(PreconnectedSpace (sp8)) :=
  have _h411 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h412 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact199 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact198 fact16 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact200 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic93 _ _ _ fact198 fact19 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact201 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact202 : ¬(Finite (sp8)) :=
  propLogic206 _ _ Shared03.fact260 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact203 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic82 _ _ fact170 («conditional_rule.closed-extension-rigid» (X := (sp7)))
private theorem fact204 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact171 («conditional_rule.closed-extension-finite-homeo» (X := (sp7)))
private theorem fact205 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact172 («conditional_rule.closed-extension-countable-homeo» (X := (sp7)))
private theorem fact206 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact173 («conditional_rule.closed-extension-abelian-homeo» (X := (sp7)))
private theorem fact207 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic73 _ _ fact174 («conditional_rule.closed-extension-torsion-homeo» (X := (sp7)))
private theorem fact208 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic73 _ _ fact175 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition209 : Nonempty (sp7) := by
  have h435 : Nonempty TopologyByExample.OpenRigidDendrite := condition179
  let : Nonempty TopologyByExample.OpenRigidDendrite := h435
  have h434 : Nonempty (sp7) := inferInstance
  exact h434
private theorem fact210 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h436 : Nonempty (sp7) := condition209
  propLogic156 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp7)))
private theorem fact211 : T0Space (sp1) :=
  propLogic73 _ _ Shared02.fact300 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact212 : ¬(T1Space (sp1)) :=
  have _h442 : Nonempty (sp7) := condition209
  propLogic90 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic1 _ _ _ fact211 fact212 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact214 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact213 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact215 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact210 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact216 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic82 _ _ fact186 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp7)))
private theorem fact217 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h452 : Nonempty (sp7) := condition209
  propLogic157 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp7)))
private theorem fact218 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic81 _ («conditional_rule.closed-extension-hfpp» (X := (sp7)))
private theorem fact219 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic9 _ _ fact217 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact220 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h459 : Nonempty (sp7) := condition209
  propLogic90 _ («conditional_rule.closed-extension-not-cdh» (X := (sp7)))
private theorem fact221 : ¬(T2Space (sp1)) :=
  have _h463 : Nonempty (sp7) := condition209
  propLogic90 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact222 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic1 _ _ _ fact211 fact221 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact223 : ¬(CompactSpace (sp1)) :=
  propLogic82 _ _ fact191 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact224 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic81 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact225 : PreconnectedSpace (sp1) :=
  propLogic3 _ _ fact224 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact226 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic4 _ _ fact221 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact227 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h476 : Nonempty (sp7) := condition209
  propLogic90 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact228 : ¬(DiscreteTopology (sp1)) :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact229 : ¬(Finite (sp1)) :=
  propLogic82 _ _ fact192 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact230 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic82 _ _ fact193 («conditional_rule.open-extension-rigid» (X := (sp8)))
private theorem fact231 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  propLogic73 _ _ fact5 («conditional_rule.open-extension-finite-homeo» (X := (sp8)))
private theorem fact232 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic73 _ _ fact22 («conditional_rule.open-extension-countable-homeo» (X := (sp8)))
private theorem fact233 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  propLogic73 _ _ fact194 («conditional_rule.open-extension-abelian-homeo» (X := (sp8)))
private theorem fact234 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic73 _ _ fact195 («conditional_rule.open-extension-torsion-homeo» (X := (sp8)))
private theorem fact235 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic73 _ _ fact6 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp8)))
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h494 : Nonempty (sp8) := condition9
  propLogic156 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp8)))
private theorem fact237 : T0Space (sp3) :=
  propLogic73 _ _ fact45 («conditional_rule.open-extension-t0» (X := (sp8)))
private theorem fact238 : ¬(T1Space (sp3)) :=
  have _h500 : Nonempty (sp8) := condition9
  propLogic90 _ («conditional_rule.open-extension-not-t1» (X := (sp8)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic1 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact240 : ¬(DiscreteTopology (sp3)) :=
  have _h505 : Nonempty (sp8) := condition9
  propLogic90 _ («conditional_rule.open-extension-not-discrete» (X := (sp8)))
private theorem fact241 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic88 _ _ _ _ fact233 fact237 fact240 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact242 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact236 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact243 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic82 _ _ fact24 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp8)))
private theorem fact244 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h513 : Nonempty (sp8) := condition9
  propLogic157 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp8)))
private theorem fact245 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic81 _ («conditional_rule.open-extension-hfpp» (X := (sp8)))
private theorem fact246 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact244 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact247 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h520 : Nonempty (sp8) := condition9
  propLogic191 _ _ fact32 («conditional_rule.open-extension-not-cdh» (X := (sp8)))
private theorem fact248 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h524 : Nonempty (sp8) := condition9
  propLogic90 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp8)))
private theorem fact249 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact250 : ¬(T2Space (sp3)) :=
  have _h528 : Nonempty (sp8) := condition9
  propLogic90 _ («conditional_rule.open-extension-not-t2» (X := (sp8)))
private theorem fact251 : CompactSpace (sp3) :=
  propLogic81 _ («conditional_rule.open-extension-compact» (X := (sp8)))
private theorem fact252 : PreconnectedSpace (sp3) :=
  propLogic81 _ («conditional_rule.open-extension-connected» (X := (sp8)))
private theorem fact253 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h535 : Nonempty (sp8) := condition9
  propLogic90 _ («conditional_rule.open-extension-not-metrizable» (X := (sp8)))
private theorem fact254 : ¬(Finite (sp3)) :=
  propLogic82 _ _ fact202 («conditional_rule.open-extension-finite» (X := (sp8)))
private theorem fact255 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic95 _ _ _ Shared03.fact176 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition256 : Nontrivial TopologyByExample.FourPointCrown := by
  have h542 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h542
private theorem fact257 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h543 : Nontrivial TopologyByExample.FourPointCrown := condition256
  have _h544 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic180 _ _ _ _ _ Shared03.fact167 fact148 Shared03.fact168 Shared03.fact278 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact258 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h547 : Nontrivial TopologyByExample.FourPointCrown := condition256
  have _h548 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic180 _ _ _ _ _ Shared03.fact167 fact148 Shared03.fact169 Shared03.fact279 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact259 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic34 _ _ _ Shared03.fact272 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact260 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h553 : Nontrivial TopologyByExample.FourPointCrown := condition256
  have _h554 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic180 _ _ _ _ _ Shared03.fact167 fact148 Shared03.fact180 Shared03.fact289 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact261 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h557 : Nontrivial TopologyByExample.FourPointCrown := condition256
  have _h558 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic36 _ _ _ _ _ Shared03.fact167 fact148 Shared03.fact161 Shared03.fact276 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h561 : Nontrivial TopologyByExample.FourPointCrown := condition256
  have _h562 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic89 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact167 fact148 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact263 : T0Space (sp4) :=
  propLogic39 _ _ _ Shared03.fact162 Shared03.fact286 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact264 : ¬(T1Space (sp4)) :=
  propLogic91 _ _ _ Shared03.fact163 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic1 _ _ _ fact263 fact264 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition266 : Nonempty TopologyByExample.FourPointCrown := by
  have h572 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h572
private theorem fact267 : ¬(PreconnectedSpace (sp4)) :=
  have _h573 : Nonempty TopologyByExample.FourPointCrown := condition266
  have _h574 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact268 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact181 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact269 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact267 fact268 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact270 : ¬(DiscreteTopology (sp4)) :=
  propLogic91 _ _ _ Shared03.fact172 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact271 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic93 _ _ _ fact267 fact270 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact272 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic2 _ _ _ Shared03.fact173 Shared03.fact280 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact273 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact175 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact274 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic99 _ _ _ Shared03.fact174 Shared03.fact282 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact275 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact179 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact276 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic145 _ _ _ _ _ _ _ Shared03.fact178 fact145 Shared03.fact177 Shared03.fact172 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact277 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact166 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact278 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic4 _ _ fact277 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact279 : ¬(T2Space (sp4)) :=
  propLogic91 _ _ _ Shared03.fact170 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact280 : CompactSpace (sp4) :=
  propLogic39 _ _ _ Shared03.fact160 Shared03.fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact281 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic91 _ _ _ Shared03.fact171 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact282 : Finite (sp4) :=
  propLogic39 _ _ _ Shared03.fact159 Shared03.fact273 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact283 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic34 _ _ _ Shared03.fact284 («conditional_rule.sum-not-rigid-clauses» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition284 : Nonempty (Topology.WithUpper ℕ) := by
  have h609 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h610 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h609
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h610
  have h608 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h609
    let h_nonempty := h610
    exact (inferInstance))
  exact h608
private theorem fact285 : TopologyByExample.FiniteHomeomorphismGroup (sp9) :=
  have _h611 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h612 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic196 _ _ _ _ _ Shared03.fact275 Shared00.fact216 Shared03.fact278 Shared00.fact224 («conditional_rule.sum-nd-finite-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact286 : TopologyByExample.CountableHomeomorphismGroup (sp9) :=
  have _h615 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h616 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic120 _ _ _ _ _ Shared03.fact275 Shared00.fact217 Shared03.fact279 Shared00.fact224 («conditional_rule.sum-nd-countable-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact287 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic34 _ _ _ Shared03.fact272 («conditional_rule.sum-abelian-homeo-reflects» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact288 : TopologyByExample.TorsionHomeomorphismGroup (sp9) :=
  have _h621 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h622 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic125 _ _ _ _ _ Shared03.fact275 Shared00.fact237 Shared03.fact289 Shared00.fact224 («conditional_rule.sum-nd-torsion-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact289 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h625 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h626 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic120 _ _ _ _ _ Shared03.fact275 Shared00.fact210 Shared03.fact276 Shared00.fact224 («conditional_rule.sum-nd-compact-open» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact290 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h629 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h630 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic126 _ _ _ _ _ Shared00.fact238 fact148 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact291 : T0Space (sp9) :=
  propLogic39 _ _ _ Shared00.fact219 Shared03.fact286 («conditional_rule.sum-t0» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact292 : ¬(T1Space (sp9)) :=
  propLogic91 _ _ _ Shared00.fact236 («conditional_rule.sum-t1» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact293 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic1 _ _ _ fact291 fact292 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp9)))
private theorem fact294 : ¬(PreconnectedSpace (sp9)) :=
  have _h640 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h641 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic90 _ («conditional_rule.sum-not-connected» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact295 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic91 _ _ _ Shared00.fact239 («conditional_rule.sum-totally-separated» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact296 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic92 _ _ _ fact294 fact295 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact297 : ¬(DiscreteTopology (sp9)) :=
  propLogic91 _ _ _ Shared00.fact218 («conditional_rule.sum-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact298 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic93 _ _ _ fact294 fact297 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact299 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp9)) :=
  have _h651 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h652 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic127 _ _ _ _ Shared03.fact275 Shared00.fact224 Shared00.fact222 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact300 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic91 _ _ _ Shared00.fact232 («conditional_rule.sum-open-orbits» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact301 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h657 : Nonempty (Topology.WithUpper ℕ) := condition284
  have _h658 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic108 _ _ _ _ Shared03.fact275 Shared00.fact227 Shared00.fact224 («conditional_rule.sum-nd-hfpp-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact302 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic91 _ _ _ Shared00.fact234 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact303 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic164 _ _ _ _ _ _ _ Shared00.fact233 fact145 Shared00.fact214 Shared00.fact218 («conditional_rule.sum-countable-cdh-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact304 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic91 _ _ _ Shared00.fact213 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact305 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic4 _ _ fact304 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact306 : ¬(T2Space (sp9)) :=
  propLogic91 _ _ _ Shared00.fact230 («conditional_rule.sum-t2» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact307 : CompactSpace (sp9) :=
  propLogic39 _ _ _ Shared00.fact208 Shared03.fact274 («conditional_rule.sum-compact» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact308 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic91 _ _ _ Shared00.fact231 («conditional_rule.sum-metrizable» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact309 : ¬(Finite (sp9)) :=
  propLogic91 _ _ _ Shared00.fact221 («conditional_rule.sum-finite» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact310 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact311 : TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact312 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact313 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := TopologyByExample.VanMill.not_hasCountableDispersionSet
private theorem fact314 : ¬(Countable TopologyByExample.VanMill.Carrier) :=
  propLogic4 _ _ fact313 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact315 : ¬(Finite TopologyByExample.VanMill.Carrier) :=
  propLogic9 _ _ fact314 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact316 : ¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier) :=
  propLogic28 _ _ _ fact312 fact315 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact317 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic8 _ _ _ fact311 fact314 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact318 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic9 _ _ fact317 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact319 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact320 : TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact321 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogic24 _ _ _ fact310 fact320 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact322 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogic11 _ _ _ fact320 fact321 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact323 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact324 : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact325 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact326 : T1Space TopologyByExample.VanMill.Carrier :=
  propLogic3 _ _ fact325 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact327 : T0Space TopologyByExample.VanMill.Carrier :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact328 : SecondCountableTopology TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact329 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) :=
  propLogic8 _ _ _ fact328 fact314 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact330 : ¬(DiscreteTopology TopologyByExample.VanMill.Carrier) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact331 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic88 _ _ _ _ fact321 fact327 fact330 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact332 : TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact333 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.VanMill.Carrier) :=
  propLogic9 _ _ fact313 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty TopologyByExample.VanMill.Carrier := by
  have h714 : Nonempty TopologyByExample.VanMill.Carrier := inferInstance
  exact h714
private theorem fact335 : ¬(Subsingleton TopologyByExample.VanMill.Carrier) :=
  have _h715 : Nonempty TopologyByExample.VanMill.Carrier := condition334
  propLogic9 _ _ fact333 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact336 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier) :=
  propLogic10 _ _ _ fact319 fact335 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact337 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic88 _ _ _ _ fact321 fact327 fact330 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact338 : TopologicalSpace.SeparableSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact339 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic86 _ _ _ _ fact338 fact321 fact314 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact340 : T2Space TopologyByExample.VanMill.Carrier :=
  propLogic11 _ _ _ fact327 fact319 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact341 : ¬(TotallyDisconnectedSpace TopologyByExample.VanMill.Carrier) :=
  propLogic9 _ _ fact313 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact342 : ¬(CompactSpace TopologyByExample.VanMill.Carrier) :=
  propLogic31 _ _ _ fact324 fact341 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact343 : PreconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic235 _ _ _ fact310 fact330 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)) (h2 := h2))
private theorem fact344 : CompletelyRegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact319 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact345 : RegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact346 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier :=
  propLogic0 _ _ fact328 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact347 : TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier :=
  propLogic236 _ _ _ _ fact345 fact327 fact346 (fun _ _ _ ↦ «conditional_rule.regular-t0-sigma-locally-finite-base-implies-metrizable» (X := (TopologyByExample.VanMill.Carrier)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact11, fact13, fact14, fact18, fact21, fact25, fact27, fact29, fact31, fact35, fact36, fact38, fact40, fact41, fact15, fact43, fact20, fact44⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact11) (dec_false fact13) (dec_false fact14) (dec_false fact18) (dec_false fact21) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact35) (dec_false fact36) (dec_true fact38) (dec_true fact40) (dec_false fact41) (dec_false fact15) (dec_true fact43) (dec_false fact20) (dec_false fact44)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact46, realises6⟩
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨fact48, fact51, fact52, fact53, fact55, fact58, fact59, fact60, fact63, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact61, fact75, fact64, fact77⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false fact48) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact55) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact63) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_false fact61) (dec_true fact75) (dec_false fact64) (dec_false fact77)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, fact78, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact47, fact50, fact49, Shared01.fact289, fact54, Shared01.fact293, Shared01.fact305, fact79, fact80, fact81, Shared01.fact300, Shared01.fact306, Shared01.fact304, Shared01.fact310, Shared01.fact296, fact82, Shared01.fact301, Shared01.fact292, Shared01.fact290, Shared01.fact295, Shared01.fact291, Shared01.fact298, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact47) (dec_false fact50) (dec_false fact49) (dec_false Shared01.fact289) (dec_false fact54) (dec_true Shared01.fact293) (dec_false Shared01.fact305) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true Shared01.fact300) (dec_false Shared01.fact306) (dec_true Shared01.fact304) (dec_false Shared01.fact310) (dec_false Shared01.fact296) (dec_false fact82) (dec_true Shared01.fact301) (dec_true Shared01.fact292) (dec_true Shared01.fact290) (dec_true Shared01.fact295) (dec_true Shared01.fact291) (dec_false Shared01.fact298) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared01.fact311, realises16⟩
-- 01101100000000001110100: three-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact84, fact85, fact86, fact83, fact87, fact88, fact90, fact91, fact94, fact96, fact98, fact89, fact99, fact100, fact102, fact103, fact104, fact105, fact107, fact92, fact108, fact95, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  Core.mk_realises 1507382 (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact83) (dec_true fact87) (dec_true fact88) (dec_false fact90) (dec_false fact91) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact89) (dec_false fact99) (dec_false fact100) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_true fact107) (dec_false fact92) (dec_true fact108) (dec_false fact95) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507382 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact110, realises34⟩
-- 01101100000010000011000: open-extension(three-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact118, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact129, fact131, fact120, fact132, fact133, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) = (fun i ↦ (790582 : Nat).testBit i.val) :=
  Core.mk_realises 790582 (dec_false fact111) (dec_true fact112) (dec_true fact113) (dec_false fact114) (dec_true fact115) (dec_true fact116) (dec_false fact118) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_false fact129) (dec_false fact131) (dec_false fact120) (dec_false fact132) (dec_true fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790582 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))), inferInstance, fact119, realises36⟩
-- 01101100000010001110100: sum(three-point-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact138, fact140, fact141, fact142, fact143, fact144, fact150, fact151, fact154, fact156, fact157, fact158, fact159, fact160, fact162, fact163, fact164, fact165, fact166, fact152, fact167, fact155, fact168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact138) (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_true fact143) (dec_true fact144) (dec_false fact150) (dec_false fact151) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact152) (dec_true fact167) (dec_false fact155) (dec_false fact168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact169, realises37⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact170, fact171, fact172, fact173, fact174, fact175, fact177, fact178, fact182, fact184, fact186, fact176, fact187, fact188, fact189, fact190, Shared02.fact303, Shared02.fact304, fact191, fact180, Shared02.fact295, fact183, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_false fact177) (dec_false fact178) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact176) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true Shared02.fact303) (dec_true Shared02.fact304) (dec_false fact191) (dec_false fact180) (dec_true Shared02.fact295) (dec_false fact183) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared02.fact300, realises40⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨fact193, fact5, fact22, fact194, fact195, fact6, fact196, fact197, fact199, fact200, fact24, fact26, fact28, fact30, fact34, fact201, fact37, fact39, fact106, fact198, fact42, fact19, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false fact193) (dec_true fact5) (dec_true fact22) (dec_true fact194) (dec_true fact195) (dec_true fact6) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_false fact34) (dec_false fact201) (dec_true fact37) (dec_true fact39) (dec_true fact106) (dec_false fact198) (dec_true fact42) (dec_false fact19) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, fact45, realises41⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact210, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact222, fact212, fact221, fact223, fact225, fact226, fact228, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_false fact210) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact222) (dec_false fact212) (dec_false fact221) (dec_false fact223) (dec_true fact225) (dec_false fact226) (dec_false fact228) (dec_false fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact211, realises42⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact239, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact249, fact238, fact250, fact251, fact252, fact253, fact240, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_false fact236) (dec_false fact239) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact249) (dec_false fact238) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_false fact240) (dec_false fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact237, realises43⟩
-- 01101100001000000010001: sum(four-point-crown, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) := ⟨fact255, fact257, fact258, fact259, fact260, fact261, fact262, fact265, fact269, fact271, fact272, fact273, fact274, fact275, fact276, fact278, fact264, fact279, fact280, fact267, fact281, fact270, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  Core.mk_realises 4457526 (dec_false fact255) (dec_true fact257) (dec_true fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact265) (dec_false fact269) (dec_false fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact278) (dec_false fact264) (dec_false fact279) (dec_true fact280) (dec_false fact267) (dec_false fact281) (dec_false fact270) (dec_true fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact263, realises64⟩
-- 01101100000010000010000: sum(right-order-naturals, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(TopologyByExample.RigidSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(Finite ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) := ⟨fact283, fact285, fact286, fact287, fact288, fact289, fact290, fact293, fact296, fact298, fact299, fact300, fact301, fact302, fact303, fact305, fact292, fact306, fact307, fact294, fact308, fact297, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (266294 : Nat).testBit i.val) :=
  Core.mk_realises 266294 (dec_false fact283) (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact293) (dec_false fact296) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact305) (dec_false fact292) (dec_false fact306) (dec_true fact307) (dec_false fact294) (dec_false fact308) (dec_false fact297) (dec_false fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266294 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact291, realises177⟩
-- 00011111011100011101100: van-mill-boolean-group
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier) ∧ (T1Space TopologyByExample.VanMill.Carrier) ∧ (T2Space TopologyByExample.VanMill.Carrier) ∧ (¬(CompactSpace TopologyByExample.VanMill.Carrier)) ∧ (PreconnectedSpace TopologyByExample.VanMill.Carrier) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier) ∧ (¬(DiscreteTopology TopologyByExample.VanMill.Carrier)) ∧ (¬(Finite TopologyByExample.VanMill.Carrier)) := ⟨fact316, fact318, fact317, fact321, fact322, fact323, fact311, fact320, fact331, fact310, fact312, fact332, fact336, fact337, fact339, fact319, fact326, fact340, fact342, fact343, fact347, fact330, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.VanMill.Carrier) = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  Core.mk_realises 1806072 (dec_false fact316) (dec_false fact318) (dec_false fact317) (dec_true fact321) (dec_true fact322) (dec_true fact323) (dec_true fact311) (dec_true fact320) (dec_false fact331) (dec_true fact310) (dec_true fact312) (dec_true fact332) (dec_false fact336) (dec_false fact337) (dec_false fact339) (dec_true fact319) (dec_true fact326) (dec_true fact340) (dec_false fact342) (dec_true fact343) (dec_true fact347) (dec_false fact330) (dec_false fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.VanMill.Carrier), inferInstance, fact327, realises202⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
