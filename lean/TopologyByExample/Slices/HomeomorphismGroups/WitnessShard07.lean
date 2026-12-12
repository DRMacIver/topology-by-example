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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.Rationals
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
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
import TopologyByExample.Theorems.PolishSpacesClassic1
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp1 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (ℚ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic108 _ _ Shared01.fact64 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact60 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact58 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact55 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact54 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic108 _ _ Shared01.fact56 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic102 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp2) :=
  propLogic21 _ _ Shared01.fact67 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp2)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic16 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic21 _ _ Shared01.fact62 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic103 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic104 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h38 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : ¬(T2Space (sp2)) :=
  have _h42 : Nonempty ℚ := condition6
  propLogic64 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic16 _ _ _ fact8 fact18 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact20 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
private theorem fact21 : ¬(CompactSpace ℚ) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact22 : ¬(CompactSpace (sp2)) :=
  propLogic108 _ _ fact21 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic104 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact24 : PreconnectedSpace (sp2) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact25 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact26 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic108 _ _ fact20 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact27 : ¬(DiscreteTopology (sp2)) :=
  propLogic8 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact28 : ¬(Finite (sp2)) :=
  propLogic108 _ _ Shared01.fact59 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact29 : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem fact30 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic35 _ _ _ Shared01.fact57 Shared01.fact58 (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (ℚ)))
private theorem fact31 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
private theorem fact32 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
private theorem fact33 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact34 : ¬(Subsingleton ℚ) :=
  have _h67 : Nonempty ℚ := condition6
  propLogic7 _ _ fact33 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact35 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic9 _ _ _ Shared01.fact52 fact34 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
private theorem fact36 : ¬(DiscreteTopology ℚ) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
private theorem fact37 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic107 _ _ _ Shared01.fact57 fact36 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem fact38 : CompletelyRegularSpace ℚ :=
  propLogic0 _ _ Shared01.fact52 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
private theorem fact39 : ZeroDimensionalSpace ℚ :=
  propLogic41 _ _ _ Shared01.fact57 fact38 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
private theorem fact40 : ¬(IndiscreteTopology ℚ) :=
  propLogic7 _ _ fact21 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact41 : ¬(PreconnectedSpace ℚ) :=
  propLogic27 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℚ)))
private theorem fact42 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic57 _ _ Shared03.fact111 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact43 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic57 _ _ Shared03.fact109 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact44 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic57 _ _ Shared03.fact107 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact45 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic57 _ _ Shared03.fact103 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact46 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic57 _ _ Shared03.fact113 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact47 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic1 _ _ Shared03.fact106 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition48 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h96 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h97 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  let : Nonempty TopologyByExample.OpenRigidDendrite := h97
  have h95 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h95
private theorem fact50 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h98 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic102 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact51 : T0Space (sp0) :=
  propLogic1 _ _ Shared03.fact112 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact52 : ¬(T1Space (sp0)) :=
  have _h104 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic64 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact53 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact51 fact52 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact54 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact55 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact50 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact56 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic57 _ _ Shared03.fact110 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact57 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h114 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic103 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact58 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic104 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact59 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact60 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic53 _ _ _ Shared03.fact63 Shared03.fact21 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact61 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h123 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic134 _ _ fact60 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact62 : ¬(CompletelyRegularSpace (sp0)) :=
  have _h127 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic64 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact62 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact64 : ¬(T2Space (sp0)) :=
  have _h131 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic64 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact65 : CompactSpace (sp0) :=
  propLogic104 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact66 : PreconnectedSpace (sp0) :=
  propLogic104 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact67 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h138 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic64 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact68 : ¬(DiscreteTopology (sp0)) :=
  have _h141 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition49
  propLogic64 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact69 : ¬(Finite (sp0)) :=
  propLogic57 _ _ Shared03.fact108 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic135 _ _ Shared00.fact116 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic135 _ _ Shared00.fact106 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic135 _ _ Shared00.fact101 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact73 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic135 _ _ Shared00.fact88 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic135 _ _ Shared00.fact87 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact75 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact109 Shared00.fact109 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact76 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact111 Shared00.fact111 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact77 : T2Space (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact117 Shared00.fact117 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact78 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic93 _ _ _ _ fact75 fact76 fact77 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact79 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact80 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact81 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty ℝ := by
  have h169 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h169
private theorem fact83 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h170 : Nonempty ℝ := condition82
  have _h171 : Nonempty ℝ := condition82
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact84 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic136 _ _ Shared00.fact121 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact85 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic66 _ _ _ fact83 fact84 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact86 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic136 _ _ Shared00.fact103 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact87 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic58 _ _ _ fact83 fact86 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact88 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic137 _ _ Shared00.fact107 Shared00.fact107 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact89 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact114 Shared00.fact114 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact90 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic138 _ _ Shared00.fact108 Shared00.fact108 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact91 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic137 _ _ Shared00.fact113 Shared00.fact113 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact92 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact93 : T1Space (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact118 Shared00.fact118 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact94 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic136 _ _ Shared00.fact90 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact95 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact112 Shared00.fact112 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact96 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic136 _ _ Shared00.fact105 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact97 : T0Space (ℝ ⊕ ℝ) :=
  propLogic44 _ _ Shared00.fact119 Shared00.fact119 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition98 : Nonempty Unit := by
  have h199 : Nonempty Unit := inferInstance
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition99 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h201 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h201
private theorem fact100 : TopologyByExample.RigidSpace (sp1) :=
  have _h200 : Nonempty Unit := condition98
  have _h202 : Nontrivial TopologyByExample.OpenRigidDendrite := condition99
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact66 Shared03.fact57 Shared00.fact41 Shared03.fact49 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic32 _ _ _ _ Shared03.fact57 Shared03.fact59 Shared03.fact66 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact102 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h207 : Nonempty Unit := condition98
  have _h208 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic127 _ _ _ _ _ Shared00.fact48 Shared00.fact53 Shared03.fact68 fact101 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact103 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h211 : Nonempty Unit := condition98
  have _h212 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic82 _ _ _ _ _ Shared00.fact48 Shared00.fact50 Shared03.fact69 fact101 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact104 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h215 : Nonempty Unit := condition98
  have _h216 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic82 _ _ _ _ _ Shared00.fact48 Shared00.fact42 Shared03.fact50 fact101 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact105 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h219 : Nonempty Unit := condition98
  have _h220 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic128 _ _ _ _ _ Shared00.fact48 Shared00.fact65 Shared03.fact77 fact101 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact106 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h223 : Nonempty Unit := condition98
  have _h224 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic82 _ _ _ _ _ Shared00.fact48 Shared00.fact46 Shared03.fact54 fact101 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact107 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h227 : Nonempty Unit := condition98
  have _h228 : Nontrivial TopologyByExample.OpenRigidDendrite := condition99
  propLogic74 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact66 Shared03.fact57 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact108 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic8 _ _ fact107 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact109 : ¬(PreconnectedSpace (sp1)) :=
  have _h234 : Nonempty Unit := condition98
  have _h235 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact110 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic75 _ _ _ Shared03.fact80 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact111 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic66 _ _ _ fact109 fact110 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact112 : ¬(DiscreteTopology (sp1)) :=
  propLogic75 _ _ _ Shared03.fact72 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact113 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic58 _ _ _ fact109 fact112 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact114 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h245 : Nonempty Unit := condition98
  have _h246 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic116 _ _ _ _ Shared00.fact48 fact101 Shared03.fact73 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact115 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic75 _ _ _ Shared03.fact75 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact116 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h251 : Nonempty Unit := condition98
  have _h252 : Nonempty TopologyByExample.OpenRigidDendrite := condition48
  propLogic83 _ _ _ _ Shared00.fact48 Shared00.fact55 fact101 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact117 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact118 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h257 : Nonempty Unit := condition98
  have _h258 : Nontrivial TopologyByExample.OpenRigidDendrite := condition99
  propLogic129 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact60 Shared03.fact63 Shared00.fact66 Shared03.fact57 Shared03.fact67 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact119 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic8 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact120 : T1Space (sp1) :=
  propLogic73 _ _ _ Shared00.fact64 Shared03.fact59 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact121 : T2Space (sp1) :=
  propLogic73 _ _ _ Shared00.fact63 Shared03.fact58 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact122 : ¬(CompactSpace (sp1)) :=
  propLogic75 _ _ _ Shared03.fact53 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact123 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic73 _ _ _ Shared00.fact56 Shared03.fact74 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact124 : ¬(Finite (sp1)) :=
  propLogic75 _ _ _ Shared03.fact60 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact125 : T0Space (sp1) :=
  propLogic73 _ _ _ Shared00.fact62 Shared03.fact76 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact9, fact18, fact22, fact24, fact25, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact9) (dec_false fact18) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact8, realises0⟩
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨Shared01.fact64, Shared01.fact60, Shared01.fact58, Shared01.fact55, Shared01.fact54, Shared01.fact56, Shared01.fact61, Shared01.fact53, fact29, fact30, Shared01.fact62, fact32, fact35, fact31, fact37, Shared01.fact52, Shared01.fact66, Shared01.fact65, fact21, fact41, Shared01.fact63, fact36, Shared01.fact59⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false Shared01.fact64) (dec_false Shared01.fact60) (dec_false Shared01.fact58) (dec_false Shared01.fact55) (dec_false Shared01.fact54) (dec_false Shared01.fact56) (dec_true Shared01.fact61) (dec_true Shared01.fact53) (dec_true fact29) (dec_false fact30) (dec_true Shared01.fact62) (dec_true fact32) (dec_false fact35) (dec_true fact31) (dec_false fact37) (dec_true Shared01.fact52) (dec_true Shared01.fact66) (dec_true Shared01.fact65) (dec_false fact21) (dec_false fact41) (dec_true Shared01.fact63) (dec_false fact36) (dec_false Shared01.fact59)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared01.fact67, realises3⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact42, fact43, fact44, fact45, fact46, fact47, fact50, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact61, fact63, fact52, fact64, fact65, fact66, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact50) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_false fact52) (dec_false fact64) (dec_true fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact51, realises8⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact70, fact71, fact72, fact73, fact74, fact78, fact81, fact80, fact85, fact87, fact88, fact89, fact90, fact91, fact92, fact79, fact93, fact77, fact94, fact83, fact95, fact86, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_true fact78) (dec_true fact81) (dec_true fact80) (dec_false fact85) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_true fact91) (dec_true fact92) (dec_true fact79) (dec_true fact93) (dec_true fact77) (dec_false fact94) (dec_false fact83) (dec_true fact95) (dec_false fact86) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact97, realises22⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact100, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact111, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact109, fact123, fact112, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact100) (dec_true fact102) (dec_true fact103) (dec_true fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact109) (dec_true fact123) (dec_false fact112) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact125, realises50⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
