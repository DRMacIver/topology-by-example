/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
  propLogic86 _ _ _ Shared03.fact44 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared03.fact36 («conditional_rule.sum-finite-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared03.fact34 («conditional_rule.sum-countable-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared03.fact24 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic86 _ _ _ Shared03.fact51 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact5 : TopologyByExample.FiniteHomeomorphismGroup (sp8) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp8)))
private theorem fact7 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic231 _ _ Shared00.fact282 Shared00.fact282 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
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
  propLogic122 _ _ _ _ _ Shared03.fact22 fact6 Shared03.fact28 fact7 («conditional_rule.sum-nd-compact-open» (X := (sp8)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic208 _ _ Shared00.fact289 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h27 : Nonempty (sp8) := condition9
  have _h28 : Nonempty ℕ := condition10
  propLogic128 _ _ _ _ _ fact12 Shared03.fact54 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (ℕ)))
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic9 _ _ fact13 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact15 : ¬(PreconnectedSpace (sp6)) :=
  have _h34 : Nonempty (sp8) := condition9
  have _h35 : Nonempty ℕ := condition10
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (ℕ)))
private theorem fact16 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic208 _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic89 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact15 fact17 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact19 : ¬(DiscreteTopology (sp8)) :=
  propLogic208 _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(DiscreteTopology (sp6)) :=
  propLogic89 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact15 fact20 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact22 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp8)))
private theorem fact23 : ¬(Countable (sp8)) :=
  propLogic208 _ _ Shared00.fact272 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  propLogic31 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp8)))
private theorem fact25 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h55 : Nonempty (sp8) := condition9
  have _h56 : Nonempty ℕ := condition10
  propLogic129 _ _ _ _ Shared03.fact22 fact7 fact24 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp8)) (Y := (ℕ)))
private theorem fact26 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic208 _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic89 _ _ _ fact26 («conditional_rule.sum-open-orbits» (X := (sp8)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic100 _ _ _ fact28 Shared03.fact39 («conditional_rule.sum-hfpp-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic208 _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic89 _ _ _ fact30 («conditional_rule.sum-strongly-locally-homogeneous» (X := (sp8)) (Y := (ℕ)))
private theorem fact32 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic85 _ _ Shared00.fact273 Shared00.fact273 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : SecondCountableTopology (sp8) :=
  propLogic85 _ _ Shared00.fact269 Shared00.fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic47 _ _ _ fact33 fact26 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp8)))
private theorem fact35 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic234 _ _ _ _ _ _ _ _ _ _ fact32 Shared03.fact47 fact7 Shared03.fact22 fact34 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp8)) (Y := (ℕ)))
private theorem fact36 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact14 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact37 : T1Space (sp8) :=
  propLogic85 _ _ Shared00.fact278 Shared00.fact278 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact38 : T1Space (sp6) :=
  propLogic95 _ _ _ fact37 Shared03.fact50 («conditional_rule.sum-t1» (X := (sp8)) (Y := (ℕ)))
private theorem fact39 : T2Space (sp8) :=
  propLogic85 _ _ Shared00.fact264 Shared00.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact40 : T2Space (sp6) :=
  propLogic95 _ _ _ fact39 Shared03.fact49 («conditional_rule.sum-t2» (X := (sp8)) (Y := (ℕ)))
private theorem fact41 : ¬(CompactSpace (sp6)) :=
  propLogic91 _ _ _ Shared03.fact27 («conditional_rule.sum-compact» (X := (sp8)) (Y := (ℕ)))
private theorem fact42 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic85 _ _ Shared00.fact284 Shared00.fact284 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic95 _ _ _ fact42 Shared03.fact41 («conditional_rule.sum-metrizable» (X := (sp8)) (Y := (ℕ)))
private theorem fact44 : ¬(Finite (sp6)) :=
  propLogic91 _ _ _ Shared03.fact23 («conditional_rule.sum-finite» (X := (sp8)) (Y := (ℕ)))
private theorem fact45 : T0Space (sp8) :=
  propLogic85 _ _ Shared00.fact286 Shared00.fact286 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : T0Space (sp6) :=
  propLogic95 _ _ _ fact45 Shared03.fact48 («conditional_rule.sum-t0» (X := (sp8)) (Y := (ℕ)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact328 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic86 _ _ _ fact47 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact49 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact50 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact51 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic86 _ _ _ fact50 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact52 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic86 _ _ _ fact49 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic86 _ _ _ Shared02.fact328 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact54 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact55 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic86 _ _ _ fact54 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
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
  propLogic122 _ _ _ _ _ Shared03.fact199 Shared03.fact197 Shared02.fact330 Shared02.fact335 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h119 : Nonempty Unit := condition56
  have _h120 : Nonempty unitInterval := condition57
  propLogic220 _ _ _ _ _ Shared03.fact218 Shared02.fact342 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact60 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic9 _ _ fact59 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact61 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h126 : Nonempty Unit := condition56
  have _h127 : Nonempty unitInterval := condition57
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic91 _ _ _ Shared02.fact343 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact63 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic90 _ _ _ fact61 fact62 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact64 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic91 _ _ _ Shared02.fact332 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact65 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic92 _ _ _ fact61 fact64 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact66 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic19 _ _ _ Shared03.fact205 Shared02.fact333 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic91 _ _ _ Shared02.fact338 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact68 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h141 : Nonempty Unit := condition56
  have _h142 : Nonempty unitInterval := condition57
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 Shared02.fact335 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact69 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic91 _ _ _ Shared02.fact341 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic221 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared03.fact212 Shared02.fact340 Shared03.fact199 Shared02.fact335 Shared02.fact331 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact71 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic9 _ _ fact60 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact72 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic95 _ _ _ Shared03.fact216 Shared02.fact204 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact73 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic95 _ _ _ Shared03.fact215 Shared02.fact203 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact74 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic95 _ _ _ Shared03.fact196 Shared02.fact329 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact75 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic95 _ _ _ Shared03.fact208 Shared02.fact202 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact76 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact77 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic91 _ _ _ fact76 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact78 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic95 _ _ _ Shared03.fact214 Shared02.fact205 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact79 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic9 _ _ Shared02.fact337 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact80 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic2 _ _ Shared02.fact337 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic9 _ _ fact79 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact83 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact85 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact86 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact87 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact88 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic7 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic75 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact89 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact92 : ¬(PreconnectedSpace (sp2)) :=
  have _h186 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h187 : Nonempty (sp8) := condition9
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact93 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic75 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact92 fact93 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact95 : ¬(DiscreteTopology (sp2)) :=
  propLogic75 _ _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact92 fact95 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact97 : ¬(Countable (sp2)) :=
  propLogic75 _ _ _ Shared00.fact272 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact98 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic31 _ _ _ fact86 fact97 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic75 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact101 : SecondCountableTopology (sp2) :=
  propLogic187 _ _ _ Shared00.fact269 fact33 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic47 _ _ _ fact101 fact89 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact104 : T1Space (sp2) :=
  propLogic187 _ _ _ Shared00.fact278 fact37 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact105 : T2Space (sp2) :=
  propLogic187 _ _ _ Shared00.fact264 fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact106 : CompactSpace (sp8) :=
  propLogic85 _ _ Shared00.fact263 Shared00.fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact107 : CompactSpace (sp2) :=
  propLogic187 _ _ _ Shared00.fact263 fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact108 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic187 _ _ _ Shared00.fact284 fact42 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact109 : ¬(Finite (sp2)) :=
  propLogic75 _ _ _ Shared00.fact279 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact110 : T0Space (sp2) :=
  propLogic187 _ _ _ Shared00.fact286 fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ fact84 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact112 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact85 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact113 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact86 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact114 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ fact83 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact115 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic27 _ _ fact87 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact116 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic27 _ _ fact88 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty (sp2) := by
  have h236 : Nonempty TopologyByExample.RigidDendrite := condition8
  let : Nonempty TopologyByExample.RigidDendrite := h236
  have h235 : Nonempty (sp2) := inferInstance
  exact h235
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h237 : Nonempty (sp2) := condition117
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact119 : T0Space (sp0) :=
  propLogic27 _ _ fact110 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact120 : ¬(T1Space (sp0)) :=
  have _h243 : Nonempty (sp2) := condition117
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic5 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact122 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact123 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact124 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic53 _ _ fact98 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact125 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h253 : Nonempty (sp2) := condition117
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact127 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic187 _ _ _ Shared00.fact273 fact32 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h262 : Nonempty (sp2) := condition117
  propLogic193 _ _ fact128 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact130 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h266 : Nonempty (sp2) := condition117
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact130 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact132 : ¬(T2Space (sp0)) :=
  have _h270 : Nonempty (sp2) := condition117
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact133 : CompactSpace (sp0) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact134 : PreconnectedSpace (sp0) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact135 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h277 : Nonempty (sp2) := condition117
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact136 : ¬(DiscreteTopology (sp0)) :=
  have _h280 : Nonempty (sp2) := condition117
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact137 : ¬(Finite (sp0)) :=
  propLogic53 _ _ fact109 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
private theorem fact139 : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact140 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic102 _ _ _ fact139 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact141 : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact142 : Finite TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact143 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition144 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h291 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h291
private theorem fact145 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h292 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h293 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic195 _ _ _ _ _ fact141 fact143 Shared00.fact275 Shared00.fact282 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact146 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact147 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h298 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h299 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic134 _ _ _ _ _ fact141 fact146 Shared00.fact276 Shared00.fact282 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact148 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ fact138 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact149 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact150 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h306 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h307 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic196 _ _ _ _ _ fact141 fact149 Shared00.fact288 Shared00.fact282 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact151 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact152 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h312 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h313 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic134 _ _ _ _ _ fact141 fact151 Shared00.fact265 Shared00.fact282 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact153 : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact154 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h323 : (DiscreteTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1
      let : DiscreteTopology TopologyByExample.ThreePointDiscrete := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder)
    have h322 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := propLogic0 (DiscreteTopology TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) fact141 h323
    exact h322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := by
  first
  | infer_instance
  |
    have h324 : (SecondCountableTopology TopologyByExample.ThreePointDiscrete) → (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) := by
      clear * -
      let X : Type _ := TopologyByExample.ThreePointDiscrete
      intro h1 h2
      let : SecondCountableTopology TopologyByExample.ThreePointDiscrete := h1
      first
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
      | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete)
    have h319 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := propLogic80 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) (SecondCountableTopology TopologyByExample.ThreePointDiscrete) fact154 fact155 h324
    exact h319
private theorem fact157 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact158 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic18 _ _ _ _ fact153 fact156 fact157 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition159 : Nontrivial TopologyByExample.RigidDendrite := by
  have h329 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h329
private theorem fact160 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h328 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h330 : Nontrivial TopologyByExample.RigidDendrite := condition159
  propLogic120 _ _ _ _ _ _ _ _ _ _ _ fact158 Shared00.fact268 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact161 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact160 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact162 : ¬(PreconnectedSpace (sp5)) :=
  have _h336 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h337 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact163 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic113 _ _ _ Shared00.fact290 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact164 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic90 _ _ _ fact162 fact163 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact165 : ¬(DiscreteTopology (sp5)) :=
  propLogic113 _ _ _ Shared00.fact277 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact166 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact162 fact165 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact167 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h347 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h348 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic129 _ _ _ _ fact141 Shared00.fact282 Shared00.fact280 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact168 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic113 _ _ _ Shared00.fact285 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact169 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h353 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h354 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic109 _ _ _ _ fact141 Shared00.fact283 Shared00.fact282 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact170 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic113 _ _ _ Shared00.fact287 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact171 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact172 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h361 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  have _h362 : Nontrivial TopologyByExample.RigidDendrite := condition159
  propLogic181 _ _ _ _ _ _ _ _ _ _ _ fact171 Shared00.fact273 fact158 Shared00.fact268 Shared00.fact274 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact173 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact161 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact174 : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact175 : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact176 : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic7 _ _ fact175 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact177 : T1Space (sp5) :=
  propLogic105 _ _ _ fact176 Shared00.fact278 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact178 : T2Space (sp5) :=
  propLogic105 _ _ _ fact175 Shared00.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact179 : CompactSpace (sp5) :=
  propLogic105 _ _ _ fact153 Shared00.fact263 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact180 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic105 _ _ _ fact174 Shared00.fact284 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact181 : ¬(Finite (sp5)) :=
  propLogic113 _ _ _ Shared00.fact279 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact182 : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact183 : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact184 : T0Space (sp5) :=
  propLogic105 _ _ _ fact183 Shared00.fact286 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact185 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h391 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic7 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact186 : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact187 : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact188 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact189 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic31 _ _ _ fact141 fact138 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact190 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact142 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact191 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact192 : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic7 _ _ fact191 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact193 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact194 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogic10 _ _ _ fact141 fact193 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact195 : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic5 _ _ _ fact141 fact193 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact196 : ¬(TopologyByExample.RigidSpace (sp7)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact197 : TopologyByExample.FiniteHomeomorphismGroup (sp7) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact198 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp7)))
private theorem fact199 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact200 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp7)))
private theorem fact201 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp7)))
private theorem fact202 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic208 _ _ Shared03.fact249 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact203 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic9 _ _ fact202 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp7)))
private theorem fact204 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic9 _ _ fact203 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition205 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h425 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h425
private theorem fact206 : ¬(PreconnectedSpace (sp7)) :=
  have _h426 : Nonempty TopologyByExample.OpenRigidDendrite := condition205
  have _h427 : Nonempty TopologyByExample.OpenRigidDendrite := condition205
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact207 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic208 _ _ Shared03.fact255 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact208 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic90 _ _ _ fact206 fact207 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact209 : ¬(DiscreteTopology (sp7)) :=
  propLogic208 _ _ Shared03.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact210 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact206 fact209 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact211 : ¬(Countable (sp7)) :=
  propLogic208 _ _ Shared03.fact233 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact212 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  propLogic31 _ _ _ fact198 fact211 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp7)))
private theorem fact213 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact214 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic208 _ _ Shared03.fact250 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact215 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic47 _ _ _ Shared03.fact257 fact202 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp7)))
private theorem fact216 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact204 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact217 : ¬(CompactSpace (sp7)) :=
  propLogic208 _ _ Shared03.fact223 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact218 : ¬(Finite (sp7)) :=
  propLogic208 _ _ Shared03.fact232 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact219 : ¬(TopologyByExample.RigidSpace (sp8)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact220 : TopologyByExample.AbelianHomeomorphismGroup (sp8) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem fact221 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp8)))
private theorem fact222 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp8)))
private theorem fact223 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact222 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact224 : ¬(PreconnectedSpace (sp8)) :=
  have _h458 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h459 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact225 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic90 _ _ _ fact224 fact16 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact226 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact224 fact19 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact227 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact223 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact228 : ¬(Finite (sp8)) :=
  propLogic208 _ _ Shared00.fact279 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact229 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic53 _ _ fact196 («conditional_rule.closed-extension-rigid» (X := (sp7)))
private theorem fact230 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic27 _ _ fact197 («conditional_rule.closed-extension-finite-homeo» (X := (sp7)))
private theorem fact231 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic27 _ _ fact198 («conditional_rule.closed-extension-countable-homeo» (X := (sp7)))
private theorem fact232 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic27 _ _ fact199 («conditional_rule.closed-extension-abelian-homeo» (X := (sp7)))
private theorem fact233 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic27 _ _ fact200 («conditional_rule.closed-extension-torsion-homeo» (X := (sp7)))
private theorem fact234 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic27 _ _ fact201 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition235 : Nonempty (sp7) := by
  have h482 : Nonempty TopologyByExample.OpenRigidDendrite := condition205
  let : Nonempty TopologyByExample.OpenRigidDendrite := h482
  have h481 : Nonempty (sp7) := inferInstance
  exact h481
private theorem fact236 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h483 : Nonempty (sp7) := condition235
  propLogic158 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp7)))
private theorem fact237 : T0Space (sp1) :=
  propLogic27 _ _ Shared03.fact258 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact238 : ¬(T1Space (sp1)) :=
  have _h489 : Nonempty (sp7) := condition235
  propLogic88 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact239 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact240 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact241 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact242 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic53 _ _ fact212 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp7)))
private theorem fact243 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h499 : Nonempty (sp7) := condition235
  propLogic159 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp7)))
private theorem fact244 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic54 _ («conditional_rule.closed-extension-hfpp» (X := (sp7)))
private theorem fact245 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact246 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h506 : Nonempty (sp7) := condition235
  propLogic88 _ («conditional_rule.closed-extension-not-cdh» (X := (sp7)))
private theorem fact247 : ¬(T2Space (sp1)) :=
  have _h510 : Nonempty (sp7) := condition235
  propLogic88 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact248 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic5 _ _ _ fact237 fact247 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact249 : ¬(CompactSpace (sp1)) :=
  propLogic53 _ _ fact217 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact250 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic54 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact251 : PreconnectedSpace (sp1) :=
  propLogic7 _ _ fact250 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact252 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic9 _ _ fact247 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h523 : Nonempty (sp7) := condition235
  propLogic88 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact254 : ¬(DiscreteTopology (sp1)) :=
  propLogic9 _ _ fact253 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact255 : ¬(Finite (sp1)) :=
  propLogic53 _ _ fact218 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact256 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic53 _ _ fact219 («conditional_rule.open-extension-rigid» (X := (sp8)))
private theorem fact257 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  propLogic27 _ _ fact5 («conditional_rule.open-extension-finite-homeo» (X := (sp8)))
private theorem fact258 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic27 _ _ fact22 («conditional_rule.open-extension-countable-homeo» (X := (sp8)))
private theorem fact259 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  propLogic27 _ _ fact220 («conditional_rule.open-extension-abelian-homeo» (X := (sp8)))
private theorem fact260 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic27 _ _ fact221 («conditional_rule.open-extension-torsion-homeo» (X := (sp8)))
private theorem fact261 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic27 _ _ fact6 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp8)))
private theorem fact262 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h541 : Nonempty (sp8) := condition9
  propLogic158 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp8)))
private theorem fact263 : T0Space (sp3) :=
  propLogic27 _ _ fact45 («conditional_rule.open-extension-t0» (X := (sp8)))
private theorem fact264 : ¬(T1Space (sp3)) :=
  have _h547 : Nonempty (sp8) := condition9
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (sp8)))
private theorem fact265 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic5 _ _ _ fact263 fact264 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact266 : ¬(DiscreteTopology (sp3)) :=
  have _h552 : Nonempty (sp8) := condition9
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (sp8)))
private theorem fact267 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic44 _ _ _ _ fact259 fact263 fact266 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact268 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact269 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic53 _ _ fact24 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp8)))
private theorem fact270 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h560 : Nonempty (sp8) := condition9
  propLogic159 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp8)))
private theorem fact271 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-hfpp» (X := (sp8)))
private theorem fact272 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact273 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h567 : Nonempty (sp8) := condition9
  propLogic193 _ _ fact32 («conditional_rule.open-extension-not-cdh» (X := (sp8)))
private theorem fact274 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h571 : Nonempty (sp8) := condition9
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp8)))
private theorem fact275 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic9 _ _ fact274 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact276 : ¬(T2Space (sp3)) :=
  have _h575 : Nonempty (sp8) := condition9
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (sp8)))
private theorem fact277 : CompactSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-compact» (X := (sp8)))
private theorem fact278 : PreconnectedSpace (sp3) :=
  propLogic54 _ («conditional_rule.open-extension-connected» (X := (sp8)))
private theorem fact279 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h582 : Nonempty (sp8) := condition9
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (sp8)))
private theorem fact280 : ¬(Finite (sp3)) :=
  propLogic53 _ _ fact228 («conditional_rule.open-extension-finite» (X := (sp8)))
private theorem fact281 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic96 _ _ _ Shared00.fact156 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition282 : Nontrivial TopologyByExample.FourPointCrown := by
  have h589 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h589
private theorem fact283 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h590 : Nontrivial TopologyByExample.FourPointCrown := condition282
  have _h591 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic182 _ _ _ _ _ Shared00.fact147 fact158 Shared00.fact148 fact143 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact284 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h594 : Nontrivial TopologyByExample.FourPointCrown := condition282
  have _h595 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic182 _ _ _ _ _ Shared00.fact147 fact158 Shared00.fact149 fact146 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact285 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic86 _ _ _ fact138 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact286 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h600 : Nontrivial TopologyByExample.FourPointCrown := condition282
  have _h601 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic182 _ _ _ _ _ Shared00.fact147 fact158 Shared00.fact160 fact149 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact287 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h604 : Nontrivial TopologyByExample.FourPointCrown := condition282
  have _h605 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic115 _ _ _ _ _ Shared00.fact147 fact158 Shared00.fact141 fact151 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact288 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h608 : Nontrivial TopologyByExample.FourPointCrown := condition282
  have _h609 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact147 fact158 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact289 : T0Space (sp4) :=
  propLogic95 _ _ _ Shared00.fact142 fact183 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact290 : ¬(T1Space (sp4)) :=
  propLogic89 _ _ _ Shared00.fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact291 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic5 _ _ _ fact289 fact290 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition292 : Nonempty TopologyByExample.FourPointCrown := by
  have h619 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h619
private theorem fact293 : ¬(PreconnectedSpace (sp4)) :=
  have _h620 : Nonempty TopologyByExample.FourPointCrown := condition292
  have _h621 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact294 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact161 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact295 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic90 _ _ _ fact293 fact294 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact296 : ¬(DiscreteTopology (sp4)) :=
  propLogic89 _ _ _ Shared00.fact152 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact297 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic92 _ _ _ fact293 fact296 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact298 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic19 _ _ _ Shared00.fact153 fact190 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact299 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact155 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact300 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic100 _ _ _ Shared00.fact154 fact194 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact301 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact159 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact302 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic146 _ _ _ _ _ _ _ Shared00.fact158 fact154 Shared00.fact157 Shared00.fact152 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact303 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact146 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact304 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic9 _ _ fact303 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact305 : ¬(T2Space (sp4)) :=
  propLogic89 _ _ _ Shared00.fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact306 : CompactSpace (sp4) :=
  propLogic95 _ _ _ Shared00.fact140 fact153 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact307 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic89 _ _ _ Shared00.fact151 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact308 : Finite (sp4) :=
  propLogic95 _ _ _ Shared00.fact139 fact142 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact309 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic86 _ _ _ fact139 («conditional_rule.sum-not-rigid-clauses» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition310 : Nonempty (Topology.WithUpper ℕ) := by
  have h656 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h657 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h656
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h657
  have h655 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h656
    let h_nonempty := h657
    exact (inferInstance))
  exact h655
private theorem fact311 : TopologyByExample.FiniteHomeomorphismGroup (sp9) :=
  have _h658 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h659 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic198 _ _ _ _ _ fact141 Shared00.fact237 fact143 Shared00.fact245 («conditional_rule.sum-nd-finite-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact312 : TopologyByExample.CountableHomeomorphismGroup (sp9) :=
  have _h662 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h663 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic122 _ _ _ _ _ fact141 Shared00.fact238 fact146 Shared00.fact245 («conditional_rule.sum-nd-countable-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact313 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic86 _ _ _ fact138 («conditional_rule.sum-abelian-homeo-reflects» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact314 : TopologyByExample.TorsionHomeomorphismGroup (sp9) :=
  have _h668 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h669 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic127 _ _ _ _ _ fact141 Shared00.fact258 fact149 Shared00.fact245 («conditional_rule.sum-nd-torsion-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact315 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h672 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h673 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic122 _ _ _ _ _ fact141 Shared00.fact231 fact151 Shared00.fact245 («conditional_rule.sum-nd-compact-open» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact316 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h676 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h677 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic128 _ _ _ _ _ Shared00.fact259 fact158 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact317 : T0Space (sp9) :=
  propLogic95 _ _ _ Shared00.fact240 fact183 («conditional_rule.sum-t0» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact318 : ¬(T1Space (sp9)) :=
  propLogic89 _ _ _ Shared00.fact257 («conditional_rule.sum-t1» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact319 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic5 _ _ _ fact317 fact318 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp9)))
private theorem fact320 : ¬(PreconnectedSpace (sp9)) :=
  have _h687 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h688 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact321 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact260 («conditional_rule.sum-totally-separated» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact322 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic90 _ _ _ fact320 fact321 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact323 : ¬(DiscreteTopology (sp9)) :=
  propLogic89 _ _ _ Shared00.fact239 («conditional_rule.sum-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact324 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic92 _ _ _ fact320 fact323 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact325 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp9)) :=
  have _h698 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h699 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic129 _ _ _ _ fact141 Shared00.fact245 Shared00.fact243 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact326 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact253 («conditional_rule.sum-open-orbits» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact327 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h704 : Nonempty (Topology.WithUpper ℕ) := condition310
  have _h705 : Nonempty TopologyByExample.ThreePointDiscrete := condition144
  propLogic109 _ _ _ _ fact141 Shared00.fact248 Shared00.fact245 («conditional_rule.sum-nd-hfpp-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact328 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact255 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact329 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic166 _ _ _ _ _ _ _ Shared00.fact254 fact154 Shared00.fact235 Shared00.fact239 («conditional_rule.sum-countable-cdh-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact330 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact234 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact331 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic9 _ _ fact330 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact332 : ¬(T2Space (sp9)) :=
  propLogic89 _ _ _ Shared00.fact251 («conditional_rule.sum-t2» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact333 : CompactSpace (sp9) :=
  propLogic95 _ _ _ Shared00.fact229 fact153 («conditional_rule.sum-compact» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact334 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic89 _ _ _ Shared00.fact252 («conditional_rule.sum-metrizable» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact335 : ¬(Finite (sp9)) :=
  propLogic89 _ _ _ Shared00.fact242 («conditional_rule.sum-finite» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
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
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact47, fact50, fact49, Shared02.fact328, fact54, Shared02.fact330, Shared02.fact337, fact79, fact80, fact81, Shared02.fact333, Shared02.fact338, Shared02.fact336, Shared02.fact341, Shared02.fact331, fact82, Shared02.fact204, Shared02.fact203, Shared02.fact329, Shared02.fact168, Shared02.fact202, Shared02.fact332, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact47) (dec_false fact50) (dec_false fact49) (dec_false Shared02.fact328) (dec_false fact54) (dec_true Shared02.fact330) (dec_false Shared02.fact337) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true Shared02.fact333) (dec_false Shared02.fact338) (dec_true Shared02.fact336) (dec_false Shared02.fact341) (dec_false Shared02.fact331) (dec_false fact82) (dec_true Shared02.fact204) (dec_true Shared02.fact203) (dec_true Shared02.fact329) (dec_true Shared02.fact168) (dec_true Shared02.fact202) (dec_false Shared02.fact332) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared02.fact205, realises16⟩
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
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact140, fact145, fact147, fact148, fact150, fact152, fact160, fact161, fact164, fact166, fact167, fact168, fact169, fact170, fact172, fact173, fact177, fact178, fact179, fact162, fact180, fact165, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false fact140) (dec_true fact145) (dec_true fact147) (dec_false fact148) (dec_true fact150) (dec_true fact152) (dec_false fact160) (dec_false fact161) (dec_false fact164) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact172) (dec_false fact173) (dec_true fact177) (dec_true fact178) (dec_true fact179) (dec_false fact162) (dec_true fact180) (dec_false fact165) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact184, realises37⟩
-- 01101111101101111110111: three-point-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨fact139, fact143, fact146, fact138, fact149, fact151, fact187, fact186, fact188, fact189, fact190, fact192, fact194, fact191, fact157, fact185, fact176, fact175, fact153, fact195, fact174, fact141, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false fact139) (dec_true fact143) (dec_true fact146) (dec_false fact138) (dec_true fact149) (dec_true fact151) (dec_true fact187) (dec_true fact186) (dec_true fact188) (dec_false fact189) (dec_true fact190) (dec_true fact192) (dec_false fact194) (dec_true fact191) (dec_true fact157) (dec_true fact185) (dec_true fact176) (dec_true fact175) (dec_true fact153) (dec_false fact195) (dec_true fact174) (dec_true fact141) (dec_true fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, fact183, realises39⟩
-- 01111100000000001100100: two-open-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact196, fact197, fact198, fact199, fact200, fact201, fact203, fact204, fact208, fact210, fact212, fact202, fact213, fact214, fact215, fact216, Shared03.fact259, Shared03.fact260, fact217, fact206, Shared03.fact256, fact209, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_true fact201) (dec_false fact203) (dec_false fact204) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact202) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_true Shared03.fact259) (dec_true Shared03.fact260) (dec_false fact217) (dec_false fact206) (dec_true Shared03.fact256) (dec_false fact209) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared03.fact258, realises40⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨fact219, fact5, fact22, fact220, fact221, fact6, fact222, fact223, fact225, fact226, fact24, fact26, fact28, fact30, fact34, fact227, fact37, fact39, fact106, fact224, fact42, fact19, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false fact219) (dec_true fact5) (dec_true fact22) (dec_true fact220) (dec_true fact221) (dec_true fact6) (dec_false fact222) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact30) (dec_false fact34) (dec_false fact227) (dec_true fact37) (dec_true fact39) (dec_true fact106) (dec_false fact224) (dec_true fact42) (dec_false fact19) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, fact45, realises41⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact229, fact230, fact231, fact232, fact233, fact234, fact236, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact248, fact238, fact247, fact249, fact251, fact252, fact254, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact229) (dec_true fact230) (dec_true fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_false fact236) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact248) (dec_false fact238) (dec_false fact247) (dec_false fact249) (dec_true fact251) (dec_false fact252) (dec_false fact254) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact237, realises42⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact265, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact275, fact264, fact276, fact277, fact278, fact279, fact266, fact280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false fact256) (dec_true fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact265) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact275) (dec_false fact264) (dec_false fact276) (dec_true fact277) (dec_true fact278) (dec_false fact279) (dec_false fact266) (dec_false fact280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact263, realises43⟩
-- 01101100001000000010001: sum(four-point-crown, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) := ⟨fact281, fact283, fact284, fact285, fact286, fact287, fact288, fact291, fact295, fact297, fact298, fact299, fact300, fact301, fact302, fact304, fact290, fact305, fact306, fact293, fact307, fact296, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  Core.mk_realises 4457526 (dec_false fact281) (dec_true fact283) (dec_true fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_false fact291) (dec_false fact295) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_false fact290) (dec_false fact305) (dec_true fact306) (dec_false fact293) (dec_false fact307) (dec_false fact296) (dec_true fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact289, realises64⟩
-- 01101100000010000010000: sum(right-order-naturals, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness177 : (¬(TopologyByExample.RigidSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(Finite ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) := ⟨fact309, fact311, fact312, fact313, fact314, fact315, fact316, fact319, fact322, fact324, fact325, fact326, fact327, fact328, fact329, fact331, fact318, fact332, fact333, fact320, fact334, fact323, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises177 : Core.studyRow ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (266294 : Nat).testBit i.val) :=
  Core.mk_realises 266294 (dec_false fact309) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact319) (dec_false fact322) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact331) (dec_false fact318) (dec_false fact332) (dec_true fact333) (dec_false fact320) (dec_false fact334) (dec_false fact323) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266294 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact317, realises177⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
