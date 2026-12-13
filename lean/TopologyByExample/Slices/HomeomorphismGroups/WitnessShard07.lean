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
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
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
Generated witness proof shard 07 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp2 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic48 _ _ fact0 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared02.fact48 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact2 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared02.fact47 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact5 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact4 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared02.fact38 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact6 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic52 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic48 _ _ fact8 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact10 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ Shared00.fact35 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact11 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
private theorem fact12 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogic97 _ _ _ _ fact11 fact12 Shared01.fact106 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h27 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition15 : Nonempty ℕ := by
  have h30 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h30
  have h29 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h30
    exact (inferInstance))
  exact h29
private theorem fact16 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h28 : Nontrivial TopologyByExample.OpenRigidDendrite := condition14
  have _h31 : Nonempty ℕ := condition15
  propLogic92 _ _ _ _ _ fact10 Shared02.fact64 fact13 Shared02.fact42 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact17 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic38 _ _ fact16 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition18 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h36 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition19 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h37 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  let : Nonempty TopologyByExample.OpenRigidDendrite := h37
  have h35 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h35
private theorem fact20 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h38 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact21 : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared01.fact104 Shared02.fact58 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact22 : T0Space (sp0) :=
  propLogic38 _ _ fact21 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23 : ¬(T1Space (sp0)) :=
  have _h46 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact24 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic0 _ _ _ fact22 fact23 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact25 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact26 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact20 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact27 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ Shared01.fact103 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact28 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic13 _ _ _ fact27 Shared00.fact24 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact29 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h59 : Nontrivial TopologyByExample.OpenRigidDendrite := condition14
  have _h60 : Nonempty ℕ := condition15
  propLogic59 _ _ _ _ fact10 Shared02.fact64 fact28 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic48 _ _ fact29 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact31 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h64 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic101 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact32 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic102 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact33 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact31 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact34 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h71 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact35 : ¬(T2Space (sp0)) :=
  have _h75 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact36 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic0 _ _ _ fact22 fact35 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact37 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared02.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact38 : ¬(CompactSpace (sp0)) :=
  propLogic48 _ _ fact37 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact39 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic102 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact40 : PreconnectedSpace (sp0) :=
  propLogic5 _ _ fact39 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact41 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic10 _ _ fact35 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h90 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact43 : ¬(DiscreteTopology (sp0)) :=
  propLogic10 _ _ fact42 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact44 : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic82 _ _ _ Shared02.fact37 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact45 : ¬(Finite (sp0)) :=
  propLogic48 _ _ fact44 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact46 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic48 _ _ fact0 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact47 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic48 _ _ fact2 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact48 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic48 _ _ fact4 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact49 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic48 _ _ fact6 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact50 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic48 _ _ fact8 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact51 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic38 _ _ fact16 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact52 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h110 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact53 : T0Space (sp1) :=
  propLogic38 _ _ fact21 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact54 : ¬(T1Space (sp1)) :=
  have _h116 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact55 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic0 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact55 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact57 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact52 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact58 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic48 _ _ fact29 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact59 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h126 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic101 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact60 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic102 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact61 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact59 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact62 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ Shared01.fact101 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact63 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic53 _ _ _ fact62 Shared02.fact57 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact64 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h137 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic128 _ _ fact63 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact65 : ¬(CompletelyRegularSpace (sp1)) :=
  have _h141 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact66 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic10 _ _ fact65 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact67 : ¬(T2Space (sp1)) :=
  have _h145 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact68 : CompactSpace (sp1) :=
  propLogic102 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact69 : PreconnectedSpace (sp1) :=
  propLogic102 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact70 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h152 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact71 : ¬(DiscreteTopology (sp1)) :=
  have _h155 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition19
  propLogic56 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact72 : ¬(Finite (sp1)) :=
  propLogic48 _ _ fact44 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty Unit := by
  have h160 : Nonempty Unit := inferInstance
  exact h160
private theorem fact74 : TopologyByExample.RigidSpace (sp2) :=
  have _h161 : Nonempty Unit := condition73
  have _h162 : Nontrivial TopologyByExample.OpenRigidDendrite := condition14
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact97 fact10 Shared03.fact72 Shared01.fact103 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact75 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic34 _ _ _ _ fact10 Shared01.fact107 Shared00.fact33 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact76 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h167 : Nonempty Unit := condition73
  have _h168 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic130 _ _ _ _ _ Shared03.fact79 Shared03.fact84 fact27 fact75 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact77 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact78 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h173 : Nonempty Unit := condition73
  have _h174 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic84 _ _ _ _ _ Shared03.fact79 Shared03.fact81 fact77 fact75 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact79 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h177 : Nonempty Unit := condition73
  have _h178 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic84 _ _ _ _ _ Shared03.fact79 Shared03.fact73 Shared00.fact17 fact75 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact80 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact81 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h183 : Nonempty Unit := condition73
  have _h184 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic131 _ _ _ _ _ Shared03.fact79 Shared03.fact96 fact80 fact75 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact82 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h187 : Nonempty Unit := condition73
  have _h188 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic84 _ _ _ _ _ Shared03.fact79 Shared03.fact77 fact13 fact75 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact83 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h191 : Nonempty Unit := condition73
  have _h192 : Nontrivial TopologyByExample.OpenRigidDendrite := condition14
  propLogic67 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact97 fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic10 _ _ fact83 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact85 : ¬(PreconnectedSpace (sp2)) :=
  have _h198 : Nonempty Unit := condition73
  have _h199 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact86 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic68 _ _ _ Shared00.fact39 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact87 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic58 _ _ _ fact85 fact86 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact88 : ¬(DiscreteTopology (sp2)) :=
  propLogic68 _ _ _ Shared00.fact29 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact89 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic49 _ _ _ fact85 fact88 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact90 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h209 : Nonempty Unit := condition73
  have _h210 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic118 _ _ _ _ Shared03.fact79 fact75 fact28 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact91 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic68 _ _ _ Shared00.fact34 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact92 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h215 : Nonempty Unit := condition73
  have _h216 : Nonempty TopologyByExample.OpenRigidDendrite := condition18
  propLogic85 _ _ _ _ Shared03.fact79 Shared03.fact86 fact75 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact93 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact94 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic132 _ _ _ _ Shared01.fact103 fact62 Shared00.fact33 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact95 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h223 : Nonempty Unit := condition73
  have _h224 : Nontrivial TopologyByExample.OpenRigidDendrite := condition14
  propLogic133 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact91 fact62 Shared03.fact97 fact10 fact94 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic10 _ _ fact84 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact97 : T1Space (sp2) :=
  propLogic66 _ _ _ Shared03.fact95 Shared01.fact107 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact98 : T2Space (sp2) :=
  propLogic66 _ _ _ Shared03.fact94 Shared01.fact106 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact99 : ¬(CompactSpace (sp2)) :=
  propLogic68 _ _ _ Shared00.fact20 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact100 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact87 Shared01.fact99 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact101 : ¬(Finite (sp2)) :=
  propLogic68 _ _ _ Shared00.fact24 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact102 : T0Space (sp2) :=
  propLogic66 _ _ _ Shared03.fact93 Shared01.fact104 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic134 _ _ _ fact27 Shared00.fact24 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact104 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic10 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact105 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic107 _ _ _ _ Shared00.fact17 Shared01.fact104 Shared00.fact29 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact106 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact107 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic135 _ _ _ Shared01.fact103 Shared00.fact33 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact108 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ Shared00.fact34 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact109 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic11 _ _ _ fact107 Shared00.fact33 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact110 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact111 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact112 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact113 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic136 _ _ _ Shared02.fact47 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact114 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic136 _ _ _ Shared02.fact38 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact115 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic136 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact116 : ZeroDimensionalSpace (OnePoint ℕ) :=
  propLogic137 _ _ _ Shared02.fact62 Shared02.fact65 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
private theorem fact117 : ExtremallyDisconnected ℕ :=
  propLogic3 _ _ Shared02.fact36 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
private theorem fact118 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic21 _ _ _ fact117 Shared02.fact59 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
private theorem fact119 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic3 _ _ fact118 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
private theorem fact120 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℕ) :=
  propLogic4 _ _ fact119 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (ℕ)))
private theorem fact121 : ¬(LocallyPathConnectedSpace (OnePoint ℕ)) :=
  propLogic9 _ _ _ fact120 Shared00.fact3 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact122 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic24 _ _ _ fact116 fact121 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (OnePoint ℕ)))
private theorem fact123 : LocallyConnectedSpace ℕ :=
  propLogic3 _ _ Shared02.fact36 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nonempty (OnePoint ℕ) := by
  have h281 : Nonempty (OnePoint ℕ) := inferInstance
  exact h281
private theorem fact125 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h282 : Nonempty (OnePoint ℕ) := condition124
  have _h283 : Nonempty ℕ := condition15
  propLogic138 _ _ _ fact122 fact123 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact126 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic10 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact127 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact128 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h291 : Nonempty (OnePoint ℕ) := condition124
  have _h292 : Nonempty ℕ := condition15
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact129 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic91 _ _ _ Shared00.fact3 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact130 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic49 _ _ _ fact128 fact129 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact131 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact132 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact133 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact134 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact135 : SecondCountableTopology (OnePoint ℕ) :=
  propLogic3 _ _ Shared00.fact5 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint ℕ)))
private theorem fact136 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact137 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact138 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic4 _ _ Shared02.fact56 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact139 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic126 _ _ _ _ _ _ _ fact135 fact137 fact138 Shared00.fact3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact140 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ _ fact133 fact140 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact142 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic139 _ _ _ Shared00.fact13 Shared02.fact60 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact143 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic139 _ _ _ Shared00.fact15 Shared02.fact59 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact144 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic140 _ _ _ Shared02.fact41 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact145 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic139 _ _ _ Shared00.fact6 Shared02.fact52 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact146 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic7 _ _ fact110 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact147 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic139 _ _ _ Shared00.fact9 Shared02.fact58 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact148 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
private theorem fact149 : TopologyByExample.ScatteredSpace TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact150 : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric := inferInstance
private theorem fact151 : T2Space TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact152 : T1Space TopologyByExample.PostOfficeMetric :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact153 : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) := TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
private theorem fact154 : ¬(DiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic10 _ _ fact153 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact155 : ¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric) :=
  propLogic71 _ _ _ _ fact149 fact152 fact154 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact156 : ¬(CompactSpace TopologyByExample.PostOfficeMetric) :=
  propLogic10 _ _ fact153 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact157 : ¬(Finite TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact158 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic71 _ _ _ _ fact149 fact152 fact157 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact159 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact160 : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum := Cardinal.mk_complex
private theorem fact161 : ¬(Cardinal.mk TopologyByExample.PostOfficeMetric < Cardinal.continuum) :=
  propLogic76 _ _ fact160 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact162 : ¬(Countable TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact163 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic25 _ _ _ fact159 fact162 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact164 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic74 _ _ _ _ fact149 fact152 fact157 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact165 : RegularSpace TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact166 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric) :=
  propLogic75 _ _ _ _ fact165 fact149 fact157 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact167 : FirstCountableTopology TopologyByExample.PostOfficeMetric :=
  propLogic5 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact168 : FrechetUrysohnSpace TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact169 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric) :=
  propLogic141 _ _ _ _ _ fact149 fact165 fact168 fact153 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact170 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic25 _ _ _ fact149 fact154 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact171 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic10 _ _ fact170 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact172 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact171 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact173 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact170 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact174 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric) :=
  propLogic76 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact175 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact176 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact177 : ParacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact178 : TopologyByExample.MetacompactSpace TopologyByExample.PostOfficeMetric :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact179 : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
private theorem fact180 : ¬(∀ s : Set TopologyByExample.PostOfficeMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic76 _ _ fact179 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact181 : ¬(LindelofSpace TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact180 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact182 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.PostOfficeMetric) :=
  propLogic134 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact183 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric :=
  propLogic26 _ _ fact182 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PostOfficeMetric)) (h1 := h1))
private theorem fact184 : ¬(Subsingleton TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact154 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact185 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric) :=
  propLogic11 _ _ _ fact175 fact184 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact186 : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric := TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
private theorem fact187 : ¬(IndiscreteTopology TopologyByExample.PostOfficeMetric) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact188 : ¬(PreconnectedSpace TopologyByExample.PostOfficeMetric) :=
  propLogic24 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.PostOfficeMetric)))
private theorem fact189 : T0Space TopologyByExample.PostOfficeMetric :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PostOfficeMetric)))
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact1, fact3, fact5, fact7, fact9, fact17, fact20, fact24, fact25, fact26, fact30, fact31, fact32, fact33, fact34, fact36, fact23, fact35, fact38, fact40, fact41, fact43, fact45⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact1) (dec_false fact3) (dec_false fact5) (dec_false fact7) (dec_false fact9) (dec_true fact17) (dec_false fact20) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact36) (dec_false fact23) (dec_false fact35) (dec_false fact38) (dec_true fact40) (dec_false fact41) (dec_false fact43) (dec_false fact45)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact22, realises7⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact64, fact66, fact54, fact67, fact68, fact69, fact70, fact71, fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact64) (dec_false fact66) (dec_false fact54) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact53, realises8⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact74, fact76, fact78, fact79, fact81, fact82, fact83, fact84, fact87, fact89, fact90, fact91, fact92, fact93, fact95, fact96, fact97, fact98, fact99, fact85, fact100, fact88, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact74) (dec_true fact76) (dec_true fact78) (dec_true fact79) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_true fact92) (dec_false fact93) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_false fact99) (dec_false fact85) (dec_true fact100) (dec_false fact88) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact102, realises50⟩
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared01.fact103, fact27, fact77, Shared00.fact17, fact80, fact13, fact103, fact104, fact105, fact106, fact28, Shared00.fact34, fact107, fact108, fact94, fact109, Shared01.fact107, Shared01.fact106, Shared00.fact20, fact10, Shared01.fact99, Shared00.fact29, Shared00.fact24⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared01.fact103) (dec_true fact27) (dec_true fact77) (dec_true Shared00.fact17) (dec_true fact80) (dec_true fact13) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact28) (dec_false Shared00.fact34) (dec_true fact107) (dec_false fact108) (dec_false fact94) (dec_false fact109) (dec_true Shared01.fact107) (dec_true Shared01.fact106) (dec_false Shared00.fact20) (dec_true fact10) (dec_true Shared01.fact99) (dec_false Shared00.fact29) (dec_false Shared00.fact24)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared01.fact104, realises51⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact111, fact112, fact113, fact114, fact115, fact110, fact125, fact126, fact127, fact130, fact131, fact132, fact133, fact134, fact139, fact141, fact142, fact143, fact144, fact128, fact145, fact129, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact110) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact139) (dec_false fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact128) (dec_true fact145) (dec_false fact129) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact147, realises59⟩
-- 00000000001010101100100: post-office-metric
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.RigidSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PostOfficeMetric) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.PostOfficeMetric)) ∧ (T1Space TopologyByExample.PostOfficeMetric) ∧ (T2Space TopologyByExample.PostOfficeMetric) ∧ (¬(CompactSpace TopologyByExample.PostOfficeMetric)) ∧ (¬(PreconnectedSpace TopologyByExample.PostOfficeMetric)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric) ∧ (¬(DiscreteTopology TopologyByExample.PostOfficeMetric)) ∧ (¬(Finite TopologyByExample.PostOfficeMetric)) := ⟨fact155, fact158, fact163, fact164, fact166, fact169, fact170, fact171, fact172, fact173, fact159, fact174, fact175, fact176, fact183, fact185, fact152, fact151, fact156, fact188, fact150, fact154, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow (TopologyByExample.PostOfficeMetric) = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  Core.mk_realises 1266688 (dec_false fact155) (dec_false fact158) (dec_false fact163) (dec_false fact164) (dec_false fact166) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact159) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact183) (dec_false fact185) (dec_true fact152) (dec_true fact151) (dec_false fact156) (dec_false fact188) (dec_true fact150) (dec_false fact154) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PostOfficeMetric), inferInstance, fact189, realises88⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
