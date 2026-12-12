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
  propLogic81 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (sp8)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact5 : TopologyByExample.FiniteHomeomorphismGroup (sp8) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem fact6 : TopologyByExample.CompactOpenHomeoGroup (sp8) :=
  propLogic14 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp8)))
private theorem fact7 : ¬(TopologyByExample.HasIsolatedPoint (sp8)) :=
  propLogic224 _ _ Shared01.fact249 Shared01.fact249 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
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
  propLogic123 _ _ _ _ _ Shared03.fact203 fact6 Shared01.fact131 fact7 («conditional_rule.sum-nd-compact-open» (X := (sp8)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallyDisconnectedSpace (sp8)) :=
  propLogic185 _ _ Shared01.fact255 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact13 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h27 : Nonempty (sp8) := condition9
  have _h28 : Nonempty ℕ := condition10
  propLogic142 _ _ _ _ _ fact12 Shared01.fact156 («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp8)) (Y := (ℕ)))
private theorem fact14 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic13 _ _ fact13 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact15 : ¬(PreconnectedSpace (sp6)) :=
  have _h34 : Nonempty (sp8) := condition9
  have _h35 : Nonempty ℕ := condition10
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (sp8)) (Y := (ℕ)))
private theorem fact16 : ¬(TotallySeparatedSpace (sp8)) :=
  propLogic185 _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic86 _ _ _ fact16 («conditional_rule.sum-totally-separated» (X := (sp8)) (Y := (ℕ)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact15 fact17 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact19 : ¬(DiscreteTopology (sp8)) :=
  propLogic185 _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact20 : ¬(DiscreteTopology (sp6)) :=
  propLogic86 _ _ _ fact19 («conditional_rule.sum-discrete» (X := (sp8)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact15 fact20 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact22 : TopologyByExample.CountableHomeomorphismGroup (sp8) :=
  propLogic14 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp8)))
private theorem fact23 : ¬(Countable (sp8)) :=
  propLogic185 _ _ Shared01.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp8)) :=
  propLogic42 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp8)))
private theorem fact25 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp6)) :=
  have _h55 : Nonempty (sp8) := condition9
  have _h56 : Nonempty ℕ := condition10
  propLogic168 _ _ _ _ Shared03.fact203 fact7 fact24 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp8)) (Y := (ℕ)))
private theorem fact26 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic185 _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic86 _ _ _ fact26 («conditional_rule.sum-open-orbits» (X := (sp8)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact29 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic88 _ _ _ fact28 Shared01.fact141 («conditional_rule.sum-hfpp-reflects» (X := (sp8)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact31 : TopologicalSpace.SeparableSpace (sp8) :=
  propLogic50 _ _ Shared01.fact240 Shared01.fact240 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact32 : SecondCountableTopology (sp8) :=
  propLogic50 _ _ Shared01.fact236 Shared01.fact236 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic62 _ _ _ fact32 fact26 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp8)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic226 _ _ _ _ _ _ _ _ _ _ fact31 Shared01.fact149 fact7 Shared03.fact203 fact33 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp8)) (Y := (ℕ)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact14 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact36 : T1Space (sp8) :=
  propLogic50 _ _ Shared01.fact245 Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact37 : T1Space (sp6) :=
  propLogic89 _ _ _ fact36 Shared03.fact216 («conditional_rule.sum-t1» (X := (sp8)) (Y := (ℕ)))
private theorem fact38 : T2Space (sp8) :=
  propLogic50 _ _ Shared01.fact231 Shared01.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : T2Space (sp6) :=
  propLogic89 _ _ _ fact38 Shared03.fact215 («conditional_rule.sum-t2» (X := (sp8)) (Y := (ℕ)))
private theorem fact40 : ¬(CompactSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (sp8)) (Y := (ℕ)))
private theorem fact41 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic50 _ _ Shared01.fact251 Shared01.fact251 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic89 _ _ _ fact41 Shared03.fact214 («conditional_rule.sum-metrizable» (X := (sp8)) (Y := (ℕ)))
private theorem fact43 : ¬(Finite (sp6)) :=
  propLogic84 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (sp8)) (Y := (ℕ)))
private theorem fact44 : T0Space (sp8) :=
  propLogic50 _ _ Shared01.fact253 Shared01.fact253 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : T0Space (sp6) :=
  propLogic89 _ _ _ fact44 Shared03.fact212 («conditional_rule.sum-t0» (X := (sp8)) (Y := (ℕ)))
private theorem fact46 : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogic7 _ _ Shared02.fact221 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem fact47 : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic81 _ _ _ fact46 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact48 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem fact49 : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogic7 _ _ fact48 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem fact50 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic81 _ _ _ fact49 («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact51 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic81 _ _ _ fact48 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact52 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic81 _ _ _ Shared02.fact221 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact53 : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem fact54 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogic81 _ _ _ fact53 («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty Unit := by
  have h111 : Nonempty Unit := inferInstance
  exact h111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty unitInterval := by
  have h113 : Nonempty unitInterval := inferInstance
  exact h113
private theorem fact57 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h112 : Nonempty Unit := condition55
  have _h114 : Nonempty unitInterval := condition56
  propLogic123 _ _ _ _ _ Shared00.fact164 Shared00.fact162 Shared02.fact225 Shared02.fact234 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem fact58 : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h117 : Nonempty Unit := condition55
  have _h118 : Nonempty unitInterval := condition56
  propLogic213 _ _ _ _ _ Shared00.fact183 Shared02.fact242 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact59 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic13 _ _ fact58 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact60 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h124 : Nonempty Unit := condition55
  have _h125 : Nonempty unitInterval := condition56
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem fact61 : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ Shared02.fact243 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem fact62 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic85 _ _ _ fact60 fact61 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact63 : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ Shared02.fact229 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem fact64 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic79 _ _ _ fact60 fact63 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact65 : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic29 _ _ _ Shared00.fact170 Shared02.fact231 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact66 : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ Shared02.fact237 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67 : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h139 : Nonempty Unit := condition55
  have _h140 : Nonempty unitInterval := condition56
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 Shared02.fact234 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem fact68 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic7 _ _ fact66 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact69 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic214 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared00.fact177 Shared02.fact240 Shared00.fact164 Shared02.fact234 Shared02.fact228 («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem fact70 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogic13 _ _ fact59 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem fact71 : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogic89 _ _ _ Shared00.fact181 Shared02.fact232 («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem fact72 : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogic89 _ _ _ Shared00.fact180 Shared02.fact224 («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem fact73 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic89 _ _ _ Shared00.fact161 Shared02.fact222 («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem fact74 : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogic89 _ _ _ Shared00.fact173 Shared02.fact223 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem fact75 : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem fact76 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogic84 _ _ _ fact75 («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem fact77 : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogic89 _ _ _ Shared00.fact179 Shared02.fact241 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem fact78 : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogic13 _ _ Shared02.fact236 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact79 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact80 : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogic7 _ _ Shared02.fact236 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact81 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic7 _ _ Shared02.fact237 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
private theorem fact82 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogic13 _ _ fact78 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact83 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
private theorem fact84 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (sp2)))
private theorem fact85 : TopologyByExample.FiniteHomeomorphismGroup (sp2) := TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
private theorem fact86 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  propLogic14 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp2)))
private theorem fact87 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  propLogic1 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp2)))
private theorem fact88 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  propLogic14 _ _ fact85 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp2)))
private theorem fact89 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic58 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact90 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  propLogic13 _ _ fact89 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp2)))
private theorem fact91 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact92 : ¬(PreconnectedSpace (sp2)) :=
  have _h186 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h187 : Nonempty (sp8) := condition9
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact93 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic58 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact94 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact92 fact93 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact95 : ¬(DiscreteTopology (sp2)) :=
  propLogic58 _ _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact92 fact95 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact97 : ¬(Countable (sp2)) :=
  propLogic58 _ _ _ Shared01.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact98 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  propLogic42 _ _ _ fact86 fact97 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp2)))
private theorem fact99 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact101 : SecondCountableTopology (sp2) :=
  propLogic177 _ _ _ Shared01.fact236 fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  propLogic62 _ _ _ fact101 fact89 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp2)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact91 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact104 : T1Space (sp2) :=
  propLogic177 _ _ _ Shared01.fact245 fact36 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact105 : T2Space (sp2) :=
  propLogic177 _ _ _ Shared01.fact231 fact38 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact106 : CompactSpace (sp8) :=
  propLogic50 _ _ Shared01.fact230 Shared01.fact230 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact107 : CompactSpace (sp2) :=
  propLogic177 _ _ _ Shared01.fact230 fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact108 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic177 _ _ _ Shared01.fact251 fact41 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact109 : ¬(Finite (sp2)) :=
  propLogic58 _ _ _ Shared01.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact110 : T0Space (sp2) :=
  propLogic177 _ _ _ Shared01.fact253 fact44 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic31 _ _ fact84 («conditional_rule.open-extension-rigid» (X := (sp2)))
private theorem fact112 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  propLogic33 _ _ fact85 («conditional_rule.open-extension-finite-homeo» (X := (sp2)))
private theorem fact113 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  propLogic33 _ _ fact86 («conditional_rule.open-extension-countable-homeo» (X := (sp2)))
private theorem fact114 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic31 _ _ fact83 («conditional_rule.open-extension-abelian-homeo» (X := (sp2)))
private theorem fact115 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  propLogic33 _ _ fact87 («conditional_rule.open-extension-torsion-homeo» (X := (sp2)))
private theorem fact116 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic33 _ _ fact88 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition117 : Nonempty (sp2) := by
  have h236 : Nonempty TopologyByExample.RigidDendrite := condition8
  let : Nonempty TopologyByExample.RigidDendrite := h236
  have h235 : Nonempty (sp2) := inferInstance
  exact h235
private theorem fact118 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h237 : Nonempty (sp2) := condition117
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact119 : T0Space (sp0) :=
  propLogic33 _ _ fact110 («conditional_rule.open-extension-t0» (X := (sp2)))
private theorem fact120 : ¬(T1Space (sp0)) :=
  have _h243 : Nonempty (sp2) := condition117
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (sp2)))
private theorem fact121 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact122 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact123 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact118 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact124 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic31 _ _ fact98 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp2)))
private theorem fact125 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h253 : Nonempty (sp2) := condition117
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp2)))
private theorem fact126 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (sp2)))
private theorem fact127 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact125 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact128 : TopologicalSpace.SeparableSpace (sp2) :=
  propLogic177 _ _ _ Shared01.fact240 fact31 («conditional_rule.sum-separable» (X := (TopologyByExample.RigidDendrite)) (Y := (sp8)))
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h262 : Nonempty (sp2) := condition117
  propLogic183 _ _ fact128 («conditional_rule.open-extension-not-cdh» (X := (sp2)))
private theorem fact130 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h266 : Nonempty (sp2) := condition117
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp2)))
private theorem fact131 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact130 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact132 : ¬(T2Space (sp0)) :=
  have _h270 : Nonempty (sp2) := condition117
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (sp2)))
private theorem fact133 : CompactSpace (sp0) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp2)))
private theorem fact134 : PreconnectedSpace (sp0) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (sp2)))
private theorem fact135 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h277 : Nonempty (sp2) := condition117
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (sp2)))
private theorem fact136 : ¬(DiscreteTopology (sp0)) :=
  have _h280 : Nonempty (sp2) := condition117
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (sp2)))
private theorem fact137 : ¬(Finite (sp0)) :=
  propLogic31 _ _ fact109 («conditional_rule.open-extension-finite» (X := (sp2)))
private theorem fact138 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic92 _ _ _ Shared02.fact215 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h287 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h287
private theorem fact140 : TopologyByExample.FiniteHomeomorphismGroup (sp5) :=
  have _h288 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h289 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic189 _ _ _ _ _ Shared02.fact206 Shared02.fact209 Shared01.fact242 Shared01.fact249 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact141 : TopologyByExample.CountableHomeomorphismGroup (sp5) :=
  have _h292 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h293 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic126 _ _ _ _ _ Shared02.fact206 Shared02.fact210 Shared01.fact243 Shared01.fact249 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact142 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic92 _ _ _ Shared02.fact203 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact143 : TopologyByExample.TorsionHomeomorphismGroup (sp5) :=
  have _h298 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h299 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic190 _ _ _ _ _ Shared02.fact206 Shared02.fact220 Shared01.fact254 Shared01.fact249 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact144 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h302 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h303 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic126 _ _ _ _ _ Shared02.fact206 Shared02.fact207 Shared01.fact232 Shared01.fact249 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact145 : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ Shared02.fact204 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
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
    have h310 : ∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder := propLogic1 (DiscreteTopology TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) Shared02.fact206 h311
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
    have h307 : TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete := propLogic38 (TopologyByExample.EmbeddableInRealLine TopologyByExample.ThreePointDiscrete) (∃ o : LinearOrder TopologyByExample.ThreePointDiscrete, @OrderTopology TopologyByExample.ThreePointDiscrete _ o.toPreorder) (SecondCountableTopology TopologyByExample.ThreePointDiscrete) fact145 fact146 h312
    exact h307
private theorem fact148 : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogic68 _ _ _ _ Shared02.fact205 fact147 Shared02.fact208 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition149 : Nontrivial TopologyByExample.RigidDendrite := by
  have h315 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h315
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h314 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h316 : Nontrivial TopologyByExample.RigidDendrite := condition149
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ fact148 Shared01.fact235 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact151 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact150 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact152 : ¬(PreconnectedSpace (sp5)) :=
  have _h322 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h323 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact153 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic105 _ _ _ Shared01.fact256 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact154 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact152 fact153 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact155 : ¬(DiscreteTopology (sp5)) :=
  propLogic105 _ _ _ Shared01.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact156 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact152 fact155 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact157 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h333 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h334 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic168 _ _ _ _ Shared02.fact206 Shared01.fact249 Shared01.fact247 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact158 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ Shared01.fact252 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact159 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h339 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h340 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic97 _ _ _ _ Shared02.fact206 Shared01.fact250 Shared01.fact249 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact158 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact161 : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact162 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h347 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  have _h348 : Nontrivial TopologyByExample.RigidDendrite := condition149
  propLogic191 _ _ _ _ _ _ _ _ _ _ _ fact161 Shared01.fact240 fact148 Shared01.fact235 Shared01.fact241 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact163 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact151 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact164 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared02.fact219 Shared01.fact245 («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact165 : T2Space (sp5) :=
  propLogic95 _ _ _ Shared02.fact218 Shared01.fact231 («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact166 : CompactSpace (sp5) :=
  propLogic95 _ _ _ Shared02.fact205 Shared01.fact230 («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact167 : TopologicalSpace.MetrizableSpace (sp5) :=
  propLogic95 _ _ _ Shared02.fact214 Shared01.fact251 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact168 : ¬(Finite (sp5)) :=
  propLogic105 _ _ _ Shared01.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact169 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared02.fact217 Shared01.fact253 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact170 : ¬(TopologyByExample.RigidSpace (sp7)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
private theorem fact171 : TopologyByExample.FiniteHomeomorphismGroup (sp7) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
private theorem fact172 : TopologyByExample.CountableHomeomorphismGroup (sp7) :=
  propLogic14 _ _ fact171 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp7)))
private theorem fact173 : TopologyByExample.AbelianHomeomorphismGroup (sp7) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
private theorem fact174 : TopologyByExample.TorsionHomeomorphismGroup (sp7) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp7)))
private theorem fact175 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic14 _ _ fact171 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp7)))
private theorem fact176 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic185 _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact177 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact176 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp7)))
private theorem fact178 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact177 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h378 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h378
private theorem fact180 : ¬(PreconnectedSpace (sp7)) :=
  have _h379 : Nonempty TopologyByExample.OpenRigidDendrite := condition179
  have _h380 : Nonempty TopologyByExample.OpenRigidDendrite := condition179
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact181 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic185 _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact182 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic85 _ _ _ fact180 fact181 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact183 : ¬(DiscreteTopology (sp7)) :=
  propLogic185 _ _ Shared00.fact207 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact184 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact180 fact183 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact185 : ¬(Countable (sp7)) :=
  propLogic185 _ _ Shared00.fact196 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact186 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp7)) :=
  propLogic42 _ _ _ fact172 fact185 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp7)))
private theorem fact187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) := TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
private theorem fact188 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact176 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact189 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic62 _ _ _ Shared00.fact296 fact176 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp7)))
private theorem fact190 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact191 : ¬(CompactSpace (sp7)) :=
  propLogic185 _ _ Shared00.fact188 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact192 : ¬(Finite (sp7)) :=
  propLogic185 _ _ Shared00.fact195 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact193 : ¬(TopologyByExample.RigidSpace (sp8)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact194 : TopologyByExample.AbelianHomeomorphismGroup (sp8) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem fact195 : TopologyByExample.TorsionHomeomorphismGroup (sp8) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp8)))
private theorem fact196 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic13 _ _ fact26 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp8)))
private theorem fact197 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic13 _ _ fact196 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact198 : ¬(PreconnectedSpace (sp8)) :=
  have _h411 : Nonempty TopologyByExample.RigidDendrite := condition8
  have _h412 : Nonempty TopologyByExample.RigidDendrite := condition8
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact199 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic85 _ _ _ fact198 fact16 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp8)) (h2 := h2))
private theorem fact200 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic79 _ _ _ fact198 fact19 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact201 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact26 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact202 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic13 _ _ fact197 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact203 : ¬(Finite (sp8)) :=
  propLogic185 _ _ Shared01.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact204 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic31 _ _ fact170 («conditional_rule.closed-extension-rigid» (X := (sp7)))
private theorem fact205 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  propLogic33 _ _ fact171 («conditional_rule.closed-extension-finite-homeo» (X := (sp7)))
private theorem fact206 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  propLogic33 _ _ fact172 («conditional_rule.closed-extension-countable-homeo» (X := (sp7)))
private theorem fact207 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  propLogic33 _ _ fact173 («conditional_rule.closed-extension-abelian-homeo» (X := (sp7)))
private theorem fact208 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  propLogic33 _ _ fact174 («conditional_rule.closed-extension-torsion-homeo» (X := (sp7)))
private theorem fact209 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic33 _ _ fact175 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition210 : Nonempty (sp7) := by
  have h437 : Nonempty TopologyByExample.OpenRigidDendrite := condition179
  let : Nonempty TopologyByExample.OpenRigidDendrite := h437
  have h436 : Nonempty (sp7) := inferInstance
  exact h436
private theorem fact211 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h438 : Nonempty (sp7) := condition210
  propLogic139 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp7)))
private theorem fact212 : T0Space (sp1) :=
  propLogic33 _ _ Shared00.fact297 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact213 : ¬(T1Space (sp1)) :=
  have _h444 : Nonempty (sp7) := condition210
  propLogic83 _ («conditional_rule.closed-extension-not-t1» (X := (sp7)))
private theorem fact214 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact215 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact214 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact216 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact211 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact217 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic31 _ _ fact186 («conditional_rule.closed-extension-finitely-many-orbits» (X := (sp7)))
private theorem fact218 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h454 : Nonempty (sp7) := condition210
  propLogic140 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (sp7)))
private theorem fact219 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-hfpp» (X := (sp7)))
private theorem fact220 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact218 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h461 : Nonempty (sp7) := condition210
  propLogic83 _ («conditional_rule.closed-extension-not-cdh» (X := (sp7)))
private theorem fact222 : ¬(T2Space (sp1)) :=
  have _h465 : Nonempty (sp7) := condition210
  propLogic83 _ («conditional_rule.closed-extension-not-t2» (X := (sp7)))
private theorem fact223 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ _ fact212 fact222 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp1)))
private theorem fact224 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ fact191 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact225 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact226 : PreconnectedSpace (sp1) :=
  propLogic14 _ _ fact225 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact227 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic13 _ _ fact222 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp1)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h478 : Nonempty (sp7) := condition210
  propLogic83 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp7)))
private theorem fact229 : ¬(DiscreteTopology (sp1)) :=
  propLogic13 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp1)))
private theorem fact230 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact192 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact231 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic31 _ _ fact193 («conditional_rule.open-extension-rigid» (X := (sp8)))
private theorem fact232 : TopologyByExample.FiniteHomeomorphismGroup (sp3) :=
  propLogic33 _ _ fact5 («conditional_rule.open-extension-finite-homeo» (X := (sp8)))
private theorem fact233 : TopologyByExample.CountableHomeomorphismGroup (sp3) :=
  propLogic33 _ _ fact22 («conditional_rule.open-extension-countable-homeo» (X := (sp8)))
private theorem fact234 : TopologyByExample.AbelianHomeomorphismGroup (sp3) :=
  propLogic33 _ _ fact194 («conditional_rule.open-extension-abelian-homeo» (X := (sp8)))
private theorem fact235 : TopologyByExample.TorsionHomeomorphismGroup (sp3) :=
  propLogic33 _ _ fact195 («conditional_rule.open-extension-torsion-homeo» (X := (sp8)))
private theorem fact236 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  propLogic33 _ _ fact6 («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp8)))
private theorem fact237 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h496 : Nonempty (sp8) := condition9
  propLogic139 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp8)))
private theorem fact238 : T0Space (sp3) :=
  propLogic33 _ _ fact44 («conditional_rule.open-extension-t0» (X := (sp8)))
private theorem fact239 : ¬(T1Space (sp3)) :=
  have _h502 : Nonempty (sp8) := condition9
  propLogic83 _ («conditional_rule.open-extension-not-t1» (X := (sp8)))
private theorem fact240 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ _ fact238 fact239 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact241 : ¬(DiscreteTopology (sp3)) :=
  have _h507 : Nonempty (sp8) := condition9
  propLogic83 _ («conditional_rule.open-extension-not-discrete» (X := (sp8)))
private theorem fact242 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic149 _ _ _ _ fact234 fact238 fact241 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (sp3)))
private theorem fact243 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact237 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact244 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic31 _ _ fact24 («conditional_rule.open-extension-finitely-many-orbits» (X := (sp8)))
private theorem fact245 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h515 : Nonempty (sp8) := condition9
  propLogic140 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp8)))
private theorem fact246 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic26 _ («conditional_rule.open-extension-hfpp» (X := (sp8)))
private theorem fact247 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact245 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact248 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h522 : Nonempty (sp8) := condition9
  propLogic183 _ _ fact31 («conditional_rule.open-extension-not-cdh» (X := (sp8)))
private theorem fact249 : ¬(CompletelyRegularSpace (sp3)) :=
  have _h526 : Nonempty (sp8) := condition9
  propLogic83 _ («conditional_rule.open-extension-not-completely-regular» (X := (sp8)))
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact249 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact251 : ¬(T2Space (sp3)) :=
  have _h530 : Nonempty (sp8) := condition9
  propLogic83 _ («conditional_rule.open-extension-not-t2» (X := (sp8)))
private theorem fact252 : CompactSpace (sp3) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp8)))
private theorem fact253 : PreconnectedSpace (sp3) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (sp8)))
private theorem fact254 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h537 : Nonempty (sp8) := condition9
  propLogic83 _ («conditional_rule.open-extension-not-metrizable» (X := (sp8)))
private theorem fact255 : ¬(Finite (sp3)) :=
  propLogic31 _ _ fact203 («conditional_rule.open-extension-finite» (X := (sp8)))
private theorem fact256 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic80 _ _ _ Shared03.fact178 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition257 : Nontrivial TopologyByExample.FourPointCrown := by
  have h544 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h544
private theorem fact258 : TopologyByExample.FiniteHomeomorphismGroup (sp4) :=
  have _h545 : Nontrivial TopologyByExample.FourPointCrown := condition257
  have _h546 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic170 _ _ _ _ _ Shared03.fact169 fact148 Shared03.fact170 Shared02.fact209 («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact259 : TopologyByExample.CountableHomeomorphismGroup (sp4) :=
  have _h549 : Nontrivial TopologyByExample.FourPointCrown := condition257
  have _h550 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic170 _ _ _ _ _ Shared03.fact169 fact148 Shared03.fact171 Shared02.fact210 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact260 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ Shared02.fact203 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact261 : TopologyByExample.TorsionHomeomorphismGroup (sp4) :=
  have _h555 : Nontrivial TopologyByExample.FourPointCrown := condition257
  have _h556 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic170 _ _ _ _ _ Shared03.fact169 fact148 Shared03.fact181 Shared02.fact220 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact262 : TopologyByExample.CompactOpenHomeoGroup (sp4) :=
  have _h559 : Nontrivial TopologyByExample.FourPointCrown := condition257
  have _h560 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic98 _ _ _ _ _ Shared03.fact169 fact148 Shared03.fact163 Shared02.fact207 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact263 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h563 : Nontrivial TopologyByExample.FourPointCrown := condition257
  have _h564 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 fact148 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact264 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared03.fact164 Shared02.fact217 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact265 : ¬(T1Space (sp4)) :=
  propLogic86 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact266 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty TopologyByExample.FourPointCrown := by
  have h574 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h574
private theorem fact268 : ¬(PreconnectedSpace (sp4)) :=
  have _h575 : Nonempty TopologyByExample.FourPointCrown := condition267
  have _h576 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact269 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic86 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact270 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact268 fact269 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact271 : ¬(DiscreteTopology (sp4)) :=
  propLogic86 _ _ _ Shared03.fact174 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact272 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact268 fact271 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact273 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic29 _ _ _ Shared03.fact175 Shared02.fact211 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact274 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic86 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact275 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  propLogic88 _ _ _ Shared03.fact176 Shared02.fact213 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact276 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact277 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp4)) :=
  propLogic133 _ _ _ _ _ _ _ Shared03.fact180 fact145 Shared03.fact179 Shared03.fact174 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact278 : ¬(CompletelyRegularSpace (sp4)) :=
  propLogic86 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact279 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact278 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp4)))
private theorem fact280 : ¬(T2Space (sp4)) :=
  propLogic86 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact281 : CompactSpace (sp4) :=
  propLogic89 _ _ _ Shared03.fact162 Shared02.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact282 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  propLogic86 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact283 : Finite (sp4) :=
  propLogic89 _ _ _ Shared03.fact161 Shared02.fact204 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact284 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  propLogic81 _ _ _ Shared02.fact215 («conditional_rule.sum-not-rigid-clauses» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nonempty (Topology.WithUpper ℕ) := by
  have h611 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h612 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h611
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h612
  have h610 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h611
    let h_nonempty := h612
    exact (inferInstance))
  exact h610
private theorem fact286 : TopologyByExample.FiniteHomeomorphismGroup (sp9) :=
  have _h613 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h614 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic193 _ _ _ _ _ Shared02.fact206 Shared03.fact231 Shared02.fact209 Shared03.fact239 («conditional_rule.sum-nd-finite-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact287 : TopologyByExample.CountableHomeomorphismGroup (sp9) :=
  have _h617 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h618 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic123 _ _ _ _ _ Shared02.fact206 Shared03.fact232 Shared02.fact210 Shared03.fact239 («conditional_rule.sum-nd-countable-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact288 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  propLogic81 _ _ _ Shared02.fact203 («conditional_rule.sum-abelian-homeo-reflects» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact289 : TopologyByExample.TorsionHomeomorphismGroup (sp9) :=
  have _h623 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h624 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic194 _ _ _ _ _ Shared02.fact206 Shared03.fact251 Shared02.fact220 Shared03.fact239 («conditional_rule.sum-nd-torsion-homeo» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact290 : TopologyByExample.CompactOpenHomeoGroup (sp9) :=
  have _h627 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h628 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic123 _ _ _ _ _ Shared02.fact206 Shared03.fact225 Shared02.fact207 Shared03.fact239 («conditional_rule.sum-nd-compact-open» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact291 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  have _h631 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h632 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic142 _ _ _ _ _ Shared03.fact252 fact148 («conditional_rule.sum-mismatch-not-homogeneous» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact292 : T0Space (sp9) :=
  propLogic89 _ _ _ Shared03.fact234 Shared02.fact217 («conditional_rule.sum-t0» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact293 : ¬(T1Space (sp9)) :=
  propLogic86 _ _ _ Shared03.fact250 («conditional_rule.sum-t1» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact294 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ _ fact292 fact293 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp9)))
private theorem fact295 : ¬(PreconnectedSpace (sp9)) :=
  have _h642 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h643 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact296 : ¬(TotallySeparatedSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact253 («conditional_rule.sum-totally-separated» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact297 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic85 _ _ _ fact295 fact296 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp9)) (h2 := h2))
private theorem fact298 : ¬(DiscreteTopology (sp9)) :=
  propLogic86 _ _ _ Shared03.fact233 («conditional_rule.sum-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact299 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic79 _ _ _ fact295 fact298 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact300 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp9)) :=
  have _h653 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h654 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic168 _ _ _ _ Shared02.fact206 Shared03.fact239 Shared03.fact237 («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact301 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact247 («conditional_rule.sum-open-orbits» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact302 : TopologyByExample.HomeomorphismFixedPointProperty (sp9) :=
  have _h659 : Nonempty (Topology.WithUpper ℕ) := condition285
  have _h660 : Nonempty TopologyByExample.ThreePointDiscrete := condition139
  propLogic97 _ _ _ _ Shared02.fact206 Shared03.fact242 Shared03.fact239 («conditional_rule.sum-nd-hfpp-left» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact303 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic7 _ _ fact301 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact304 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic153 _ _ _ _ _ _ _ Shared03.fact248 fact145 Shared03.fact229 Shared03.fact233 («conditional_rule.sum-countable-cdh-discrete» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact305 : ¬(CompletelyRegularSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact228 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact306 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic13 _ _ fact305 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp9)))
private theorem fact307 : ¬(T2Space (sp9)) :=
  propLogic86 _ _ _ Shared03.fact245 («conditional_rule.sum-t2» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact308 : CompactSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact223 Shared02.fact205 («conditional_rule.sum-compact» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact309 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  propLogic86 _ _ _ Shared03.fact246 («conditional_rule.sum-metrizable» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
private theorem fact310 : ¬(Finite (sp9)) :=
  propLogic86 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := (Topology.WithUpper ℕ)) (Y := (TopologyByExample.ThreePointDiscrete)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact11, fact13, fact14, fact18, fact21, fact25, fact27, fact29, fact30, fact34, fact35, fact37, fact39, fact40, fact15, fact42, fact20, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact11) (dec_false fact13) (dec_false fact14) (dec_false fact18) (dec_false fact21) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact34) (dec_false fact35) (dec_true fact37) (dec_true fact39) (dec_false fact40) (dec_false fact15) (dec_true fact42) (dec_false fact20) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact45, realises6⟩
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨fact47, fact50, fact51, fact52, fact54, fact57, fact58, fact59, fact62, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact60, fact74, fact63, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false fact47) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact54) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_true fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact60) (dec_true fact74) (dec_false fact63) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, fact77, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨fact46, fact49, fact48, Shared02.fact221, fact53, Shared02.fact225, Shared02.fact236, fact78, fact79, fact80, Shared02.fact231, Shared02.fact237, Shared02.fact235, fact81, Shared02.fact228, fact82, Shared02.fact232, Shared02.fact224, Shared02.fact222, Shared02.fact227, Shared02.fact223, Shared02.fact229, fact75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false fact46) (dec_false fact49) (dec_false fact48) (dec_false Shared02.fact221) (dec_false fact53) (dec_true Shared02.fact225) (dec_false Shared02.fact236) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true Shared02.fact231) (dec_false Shared02.fact237) (dec_true Shared02.fact235) (dec_false fact81) (dec_false Shared02.fact228) (dec_false fact82) (dec_true Shared02.fact232) (dec_true Shared02.fact224) (dec_true Shared02.fact222) (dec_true Shared02.fact227) (dec_true Shared02.fact223) (dec_false Shared02.fact229) (dec_false fact75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared02.fact241, realises16⟩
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
theorem witness40 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(CompactSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(PreconnectedSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(Finite (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) := ⟨fact170, fact171, fact172, fact173, fact174, fact175, fact177, fact178, fact182, fact184, fact186, fact176, fact187, fact188, fact189, fact190, Shared00.fact298, Shared00.fact299, fact191, fact180, Shared00.fact295, fact183, fact192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  Core.mk_realises 1245246 (dec_false fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_true fact174) (dec_true fact175) (dec_false fact177) (dec_false fact178) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact176) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true Shared00.fact298) (dec_true Shared00.fact299) (dec_false fact191) (dec_false fact180) (dec_true Shared00.fact295) (dec_false fact183) (dec_false fact192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245246 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite), inferInstance, Shared00.fact297, realises40⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨fact193, fact5, fact22, fact194, fact195, fact6, fact196, fact197, fact199, fact200, fact24, fact26, fact28, fact201, fact33, fact202, fact36, fact38, fact106, fact198, fact41, fact19, fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false fact193) (dec_true fact5) (dec_true fact22) (dec_true fact194) (dec_true fact195) (dec_true fact6) (dec_false fact196) (dec_false fact197) (dec_false fact199) (dec_false fact200) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact201) (dec_false fact33) (dec_false fact202) (dec_true fact36) (dec_true fact38) (dec_true fact106) (dec_false fact198) (dec_true fact41) (dec_false fact19) (dec_false fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, fact44, realises41⟩
-- 01111100000010000001000: closed-extension(two-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) := ⟨fact204, fact205, fact206, fact207, fact208, fact209, fact211, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact223, fact213, fact222, fact224, fact226, fact227, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (528446 : Nat).testBit i.val) :=
  Core.mk_realises 528446 (dec_false fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209) (dec_false fact211) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact223) (dec_false fact213) (dec_false fact222) (dec_false fact224) (dec_true fact226) (dec_false fact227) (dec_false fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528446 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)), inferInstance, fact212, realises42⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact240, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact250, fact239, fact251, fact252, fact253, fact254, fact241, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false fact231) (dec_true fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236) (dec_false fact237) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact250) (dec_false fact239) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254) (dec_false fact241) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact238, realises43⟩
-- 01101100001000000010001: sum(four-point-crown, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete))) := ⟨fact256, fact258, fact259, fact260, fact261, fact262, fact263, fact266, fact270, fact272, fact273, fact274, fact275, fact276, fact277, fact279, fact265, fact280, fact281, fact268, fact282, fact271, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  Core.mk_realises 4457526 (dec_false fact256) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_false fact266) (dec_false fact270) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact279) (dec_false fact265) (dec_false fact280) (dec_true fact281) (dec_false fact268) (dec_false fact282) (dec_false fact271) (dec_true fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457526 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact264, realises64⟩
-- 01101100000010000010000: sum(right-order-naturals, three-point-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness181 : (¬(TopologyByExample.RigidSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T1Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(T2Space ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (CompactSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete))) ∧ (¬(PreconnectedSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(DiscreteTopology ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) ∧ (¬(Finite ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)))) := ⟨fact284, fact286, fact287, fact288, fact289, fact290, fact291, fact294, fact297, fact299, fact300, fact301, fact302, fact303, fact304, fact306, fact293, fact307, fact308, fact295, fact309, fact298, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises181 : Core.studyRow ((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)) = (fun i ↦ (266294 : Nat).testBit i.val) :=
  Core.mk_realises 266294 (dec_false fact284) (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_false fact294) (dec_false fact297) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact306) (dec_false fact293) (dec_false fact307) (dec_true fact308) (dec_false fact295) (dec_false fact309) (dec_false fact298) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow181 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266294 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper ℕ) ⊕ (TopologyByExample.ThreePointDiscrete)), inferInstance, fact292, realises181⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
