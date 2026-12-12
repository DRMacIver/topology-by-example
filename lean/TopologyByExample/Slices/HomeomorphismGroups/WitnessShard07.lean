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
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PuncturedInterval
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
  propLogic111 _ _ Shared01.fact75 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic111 _ _ Shared01.fact71 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic111 _ _ Shared01.fact69 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic111 _ _ Shared01.fact65 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic111 _ _ Shared01.fact64 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic111 _ _ Shared01.fact68 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic93 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp2) :=
  propLogic44 _ _ Shared01.fact78 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp2)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic53 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic14 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp2)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic44 _ _ Shared01.fact73 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic94 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  propLogic95 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h38 : Nonempty ℚ := condition6
  propLogic53 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : ¬(T2Space (sp2)) :=
  have _h42 : Nonempty ℚ := condition6
  propLogic53 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic14 _ _ _ fact8 fact18 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp2)))
private theorem fact20 : ¬(CompactSpace (sp2)) :=
  propLogic111 _ _ Shared01.fact67 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact21 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic95 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact22 : PreconnectedSpace (sp2) :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp2)))
private theorem fact24 : ¬(WeaklyLocallyCompactSpace (sp2)) :=
  propLogic111 _ _ Shared01.fact66 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact25 : ¬(DiscreteTopology (sp2)) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp2)))
private theorem fact26 : ¬(Finite (sp2)) :=
  propLogic111 _ _ Shared01.fact70 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic47 _ _ Shared02.fact94 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact28 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ Shared02.fact88 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact29 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ Shared02.fact86 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact30 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ Shared02.fact77 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact31 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic47 _ _ Shared02.fact97 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact32 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic1 _ _ Shared02.fact85 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h73 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h74 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  let : Nonempty TopologyByExample.OpenRigidDendrite := h74
  have h72 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h72
private theorem fact35 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h75 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic93 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact36 : T0Space (sp0) :=
  propLogic1 _ _ Shared02.fact96 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact37 : ¬(T1Space (sp0)) :=
  have _h81 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic53 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact38 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic14 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact39 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact38 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact40 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact35 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact41 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic47 _ _ Shared02.fact93 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact42 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h91 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic94 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact43 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic95 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact42 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact45 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic35 _ _ _ Shared01.fact47 Shared02.fact21 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact46 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h100 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic130 _ _ fact45 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact47 : ¬(T2Space (sp0)) :=
  have _h104 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic53 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact48 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic14 _ _ _ fact36 fact47 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact49 : CompactSpace (sp0) :=
  propLogic95 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact50 : PreconnectedSpace (sp0) :=
  propLogic95 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact51 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h112 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic53 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact52 : ¬(DiscreteTopology (sp0)) :=
  have _h115 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition34
  propLogic53 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact53 : ¬(Finite (sp0)) :=
  propLogic47 _ _ Shared02.fact87 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact54 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact88 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact55 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact78 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact56 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact57 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact61 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact58 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact60 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact59 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact81 Shared00.fact81 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact60 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact83 Shared00.fact83 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact61 : T2Space (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact91 Shared00.fact91 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact62 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic86 _ _ _ _ fact59 fact60 fact61 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact63 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact64 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact65 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition66 : Nonempty ℝ := by
  have h143 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h143
private theorem fact67 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h144 : Nonempty ℝ := condition66
  have _h145 : Nonempty ℝ := condition66
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact68 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact95 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact69 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic55 _ _ _ fact67 fact68 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact70 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact75 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic48 _ _ _ fact67 fact70 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact72 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic133 _ _ Shared00.fact79 Shared00.fact79 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact73 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact86 Shared00.fact86 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact74 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic134 _ _ Shared00.fact80 Shared00.fact80 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact75 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic133 _ _ Shared00.fact85 Shared00.fact85 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact76 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact77 : T1Space (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact92 Shared00.fact92 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact78 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact63 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact79 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact84 Shared00.fact84 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact80 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact77 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact81 : T0Space (ℝ ⊕ ℝ) :=
  propLogic18 _ _ Shared00.fact93 Shared00.fact93 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition82 : Nonempty Unit := by
  have h173 : Nonempty Unit := inferInstance
  exact h173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h175 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h175
private theorem fact84 : TopologyByExample.RigidSpace (sp1) :=
  have _h174 : Nonempty Unit := condition82
  have _h176 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact55 Shared02.fact80 Shared03.fact30 Shared02.fact81 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact85 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ _ Shared02.fact80 Shared01.fact40 Shared01.fact43 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact86 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h181 : Nonempty Unit := condition82
  have _h182 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic123 _ _ _ _ _ Shared03.fact37 Shared03.fact42 Shared02.fact89 fact85 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact87 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h185 : Nonempty Unit := condition82
  have _h186 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic74 _ _ _ _ _ Shared03.fact37 Shared03.fact39 Shared01.fact50 fact85 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact88 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h189 : Nonempty Unit := condition82
  have _h190 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic74 _ _ _ _ _ Shared03.fact37 Shared03.fact31 Shared01.fact32 fact85 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact89 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h193 : Nonempty Unit := condition82
  have _h194 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic124 _ _ _ _ _ Shared03.fact37 Shared03.fact54 Shared01.fact59 fact85 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact90 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h197 : Nonempty Unit := condition82
  have _h198 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic74 _ _ _ _ _ Shared03.fact37 Shared03.fact35 Shared02.fact82 fact85 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact91 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h201 : Nonempty Unit := condition82
  have _h202 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  propLogic75 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact55 Shared02.fact80 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact92 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact93 : ¬(PreconnectedSpace (sp1)) :=
  have _h208 : Nonempty Unit := condition82
  have _h209 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic53 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact94 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic76 _ _ _ Shared01.fact61 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact95 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic55 _ _ _ fact93 fact94 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact96 : ¬(DiscreteTopology (sp1)) :=
  propLogic76 _ _ _ Shared01.fact53 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact97 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic48 _ _ _ fact93 fact96 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact98 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h219 : Nonempty Unit := condition82
  have _h220 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic109 _ _ _ _ Shared03.fact37 fact85 Shared02.fact92 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact99 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic76 _ _ _ Shared01.fact57 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact100 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h225 : Nonempty Unit := condition82
  have _h226 : Nonempty TopologyByExample.OpenRigidDendrite := condition33
  propLogic78 _ _ _ _ Shared03.fact37 Shared03.fact44 fact85 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact101 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact102 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h231 : Nonempty Unit := condition82
  have _h232 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact49 Shared01.fact47 Shared03.fact55 Shared02.fact80 Shared01.fact48 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact103 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact104 : T1Space (sp1) :=
  propLogic77 _ _ _ Shared03.fact53 Shared01.fact40 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact105 : T2Space (sp1) :=
  propLogic77 _ _ _ Shared03.fact52 Shared01.fact39 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact106 : ¬(CompactSpace (sp1)) :=
  propLogic76 _ _ _ Shared02.fact90 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact107 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic77 _ _ _ Shared03.fact45 Shared01.fact56 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact108 : ¬(Finite (sp1)) :=
  propLogic76 _ _ _ Shared02.fact91 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact109 : T0Space (sp1) :=
  propLogic77 _ _ _ Shared03.fact51 Shared02.fact95 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact7, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact19, fact9, fact18, fact20, fact22, fact23, fact25, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact7) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact9) (dec_false fact18) (dec_false fact20) (dec_true fact22) (dec_false fact23) (dec_false fact25) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact8, realises0⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact35, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact46, fact48, fact37, fact47, fact49, fact50, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_true fact32) (dec_false fact35) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact37) (dec_false fact47) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact36, realises8⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact54, fact55, fact56, fact57, fact58, fact62, fact65, fact64, fact69, fact71, fact72, fact73, fact74, fact75, fact76, fact63, fact77, fact61, fact78, fact67, fact79, fact70, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact62) (dec_true fact65) (dec_true fact64) (dec_false fact69) (dec_false fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_true fact75) (dec_true fact76) (dec_true fact63) (dec_true fact77) (dec_true fact61) (dec_false fact78) (dec_false fact67) (dec_true fact79) (dec_false fact70) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact81, realises22⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact84, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact95, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact93, fact107, fact96, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact84) (dec_true fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact93) (dec_true fact107) (dec_false fact96) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact109, realises50⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
