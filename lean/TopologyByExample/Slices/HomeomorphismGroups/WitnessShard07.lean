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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))
private noncomputable abbrev sp2 := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (ℚ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic107 _ _ Shared02.fact77 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ Shared02.fact73 («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ Shared02.fact71 («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ Shared02.fact67 («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic107 _ _ Shared02.fact66 («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem fact5 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic107 _ _ Shared02.fact70 («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem fact7 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h15 : Nonempty ℚ := condition6
  propLogic99 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact8 : T0Space (sp3) :=
  propLogic45 _ _ Shared02.fact80 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact9 : ¬(T1Space (sp3)) :=
  have _h21 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic16 _ _ _ fact8 fact9 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3)))
private theorem fact11 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact12 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact7 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact13 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic45 _ _ Shared02.fact75 («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  have _h31 : Nonempty ℚ := condition6
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  propLogic101 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact14 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h38 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem fact18 : ¬(T2Space (sp3)) :=
  have _h42 : Nonempty ℚ := condition6
  propLogic60 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic16 _ _ _ fact8 fact18 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp3)))
private theorem fact20 : ¬(CompactSpace (sp3)) :=
  propLogic107 _ _ Shared02.fact69 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact21 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic101 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact22 : PreconnectedSpace (sp3) :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact23 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic8 _ _ fact18 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp3)))
private theorem fact24 : ¬(WeaklyLocallyCompactSpace (sp3)) :=
  propLogic107 _ _ Shared02.fact68 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem fact25 : ¬(DiscreteTopology (sp3)) :=
  propLogic8 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (sp3)))
private theorem fact26 : ¬(Finite (sp3)) :=
  propLogic107 _ _ Shared02.fact72 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact27 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact52 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic49 _ _ fact27 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact45 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact30 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic49 _ _ fact29 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact31 : ¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact44 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact32 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic49 _ _ fact31 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact33 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact35 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic49 _ _ fact33 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic56 _ _ _ Shared02.fact58 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic49 _ _ fact35 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h81 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty ℕ := by
  have h84 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h84
  have h83 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h84
    exact (inferInstance))
  exact h83
private theorem fact39 : TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  have _h82 : Nontrivial TopologyByExample.OpenRigidDendrite := condition37
  have _h85 : Nonempty ℕ := condition38
  propLogic86 _ _ _ _ _ Shared03.fact80 Shared02.fact61 Shared03.fact76 Shared02.fact39 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact40 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic1 _ _ fact39 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h90 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h91 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  let : Nonempty TopologyByExample.OpenRigidDendrite := h91
  have h89 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h89
private theorem fact43 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h92 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic99 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact44 : T0Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic57 _ _ _ Shared03.fact99 Shared03.fact66 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact45 : T0Space (sp0) :=
  propLogic1 _ _ fact44 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact46 : ¬(T1Space (sp0)) :=
  have _h100 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact47 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact48 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact49 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact43 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact50 : ¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  have _h109 : Nontrivial TopologyByExample.OpenRigidDendrite := condition37
  have _h110 : Nonempty ℕ := condition38
  propLogic63 _ _ _ _ Shared03.fact80 Shared02.fact61 Shared03.fact96 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact51 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic49 _ _ fact50 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact52 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h114 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic100 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact53 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic101 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact52 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h121 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact56 : ¬(T2Space (sp0)) :=
  have _h125 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic16 _ _ _ fact45 fact56 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact58 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic77 _ _ _ Shared03.fact54 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact59 : ¬(CompactSpace (sp0)) :=
  propLogic49 _ _ fact58 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact60 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic101 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact61 : PreconnectedSpace (sp0) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact62 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic8 _ _ fact56 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h140 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact64 : ¬(DiscreteTopology (sp0)) :=
  propLogic8 _ _ fact63 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact65 : ¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic77 _ _ _ Shared03.fact53 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact66 : ¬(Finite (sp0)) :=
  propLogic49 _ _ fact65 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact67 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic49 _ _ fact27 («conditional_rule.open-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact68 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ fact29 («conditional_rule.open-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact69 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ fact31 («conditional_rule.open-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact70 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ fact33 («conditional_rule.open-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact71 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ fact35 («conditional_rule.open-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  propLogic1 _ _ fact39 («conditional_rule.open-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact73 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h160 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic99 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact74 : T0Space (sp1) :=
  propLogic1 _ _ fact44 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact75 : ¬(T1Space (sp1)) :=
  have _h166 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic16 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp1)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact79 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  propLogic49 _ _ fact50 («conditional_rule.open-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact80 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  have _h176 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic100 _ _ («conditional_rule.open-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact81 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  propLogic101 _ («conditional_rule.open-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact82 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact83 : TopologicalSpace.SeparableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) :=
  propLogic57 _ _ _ Shared03.fact88 Shared02.fact54 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact84 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h185 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic130 _ _ fact83 («conditional_rule.open-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact85 : ¬(CompletelyRegularSpace (sp1)) :=
  have _h189 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic8 _ _ fact85 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact87 : ¬(T2Space (sp1)) :=
  have _h193 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact88 : CompactSpace (sp1) :=
  propLogic101 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact89 : PreconnectedSpace (sp1) :=
  propLogic101 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact90 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  have _h200 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.open-extension-not-metrizable» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact91 : ¬(DiscreteTopology (sp1)) :=
  have _h203 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition42
  propLogic60 _ («conditional_rule.open-extension-not-discrete» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact92 : ¬(Finite (sp1)) :=
  propLogic49 _ _ fact65 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact93 : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact115 («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem fact94 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact105 («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact95 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact100 («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact96 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact87 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact97 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic131 _ _ Shared00.fact86 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact98 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact108 Shared00.fact108 («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact99 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact110 Shared00.fact110 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact100 : T2Space (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact116 Shared00.fact116 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem fact101 : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogic46 _ _ _ _ fact98 fact99 fact100 (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem fact102 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem fact103 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem fact104 : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty ℝ := by
  have h231 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h231
private theorem fact106 : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h232 : Nonempty ℝ := condition105
  have _h233 : Nonempty ℝ := condition105
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem fact107 : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact120 («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact108 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic62 _ _ _ fact106 fact107 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact109 : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact102 («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem fact110 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogic50 _ _ _ fact106 fact109 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic133 _ _ Shared00.fact106 Shared00.fact106 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact112 : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact113 Shared00.fact113 («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem fact113 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogic134 _ _ Shared00.fact107 Shared00.fact107 («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact114 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic133 _ _ Shared00.fact112 Shared00.fact112 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem fact115 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem fact116 : T1Space (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact117 Shared00.fact117 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem fact117 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact89 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact118 : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact111 Shared00.fact111 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact119 : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogic132 _ _ Shared00.fact104 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem fact120 : T0Space (ℝ ⊕ ℝ) :=
  propLogic19 _ _ Shared00.fact118 Shared00.fact118 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty Unit := by
  have h261 : Nonempty Unit := inferInstance
  exact h261
private theorem fact122 : TopologyByExample.RigidSpace (sp2) :=
  have _h262 : Nonempty Unit := condition121
  have _h263 : Nontrivial TopologyByExample.OpenRigidDendrite := condition37
  propLogic122 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact83 Shared03.fact80 Shared00.fact58 Shared03.fact70 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact123 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ _ Shared03.fact80 Shared03.fact81 Shared03.fact84 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact124 : TopologyByExample.FiniteHomeomorphismGroup (sp2) :=
  have _h268 : Nonempty Unit := condition121
  have _h269 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic123 _ _ _ _ _ Shared00.fact65 Shared00.fact70 Shared03.fact90 fact123 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact125 : TopologyByExample.CountableHomeomorphismGroup (sp2) :=
  have _h272 : Nonempty Unit := condition121
  have _h273 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic79 _ _ _ _ _ Shared00.fact65 Shared00.fact67 Shared03.fact91 fact123 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact126 : TopologyByExample.AbelianHomeomorphismGroup (sp2) :=
  have _h276 : Nonempty Unit := condition121
  have _h277 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic79 _ _ _ _ _ Shared00.fact65 Shared00.fact59 Shared03.fact71 fact123 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact127 : TopologyByExample.TorsionHomeomorphismGroup (sp2) :=
  have _h280 : Nonempty Unit := condition121
  have _h281 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic124 _ _ _ _ _ Shared00.fact65 Shared00.fact82 Shared03.fact100 fact123 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact128 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h284 : Nonempty Unit := condition121
  have _h285 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic79 _ _ _ _ _ Shared00.fact65 Shared00.fact63 Shared03.fact76 fact123 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact129 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h288 : Nonempty Unit := condition121
  have _h289 : Nontrivial TopologyByExample.OpenRigidDendrite := condition37
  propLogic71 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact83 Shared03.fact80 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact130 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic8 _ _ fact129 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
private theorem fact131 : ¬(PreconnectedSpace (sp2)) :=
  have _h295 : Nonempty Unit := condition121
  have _h296 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic60 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact132 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic72 _ _ _ Shared03.fact102 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact133 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic62 _ _ _ fact131 fact132 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact134 : ¬(DiscreteTopology (sp2)) :=
  propLogic72 _ _ _ Shared03.fact94 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact135 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic50 _ _ _ fact131 fact134 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact136 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h306 : Nonempty Unit := condition121
  have _h307 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic111 _ _ _ _ Shared00.fact65 fact123 Shared03.fact96 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact137 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic72 _ _ _ Shared03.fact98 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact138 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h312 : Nonempty Unit := condition121
  have _h313 : Nonempty TopologyByExample.OpenRigidDendrite := condition41
  propLogic80 _ _ _ _ Shared00.fact65 Shared00.fact72 fact123 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact139 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact137 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact140 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h318 : Nonempty Unit := condition121
  have _h319 : Nontrivial TopologyByExample.OpenRigidDendrite := condition37
  propLogic125 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact77 Shared03.fact88 Shared00.fact83 Shared03.fact80 Shared03.fact89 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact141 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic8 _ _ fact130 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp2)))
private theorem fact142 : T1Space (sp2) :=
  propLogic70 _ _ _ Shared00.fact81 Shared03.fact81 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact143 : T2Space (sp2) :=
  propLogic70 _ _ _ Shared00.fact80 Shared03.fact75 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact144 : ¬(CompactSpace (sp2)) :=
  propLogic72 _ _ _ Shared03.fact72 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact145 : TopologicalSpace.MetrizableSpace (sp2) :=
  propLogic70 _ _ _ Shared00.fact73 Shared03.fact97 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact146 : ¬(Finite (sp2)) :=
  propLogic72 _ _ _ Shared03.fact95 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact147 : T0Space (sp2) :=
  propLogic70 _ _ _ Shared00.fact79 Shared03.fact99 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite)))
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
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact28, fact30, fact32, fact34, fact36, fact40, fact43, fact47, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact57, fact46, fact56, fact59, fact61, fact62, fact64, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact28) (dec_false fact30) (dec_false fact32) (dec_false fact34) (dec_false fact36) (dec_true fact40) (dec_false fact43) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact46) (dec_false fact56) (dec_false fact59) (dec_true fact61) (dec_false fact62) (dec_false fact64) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact45, realises7⟩
-- 00000100000010000011000: open-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact84, fact86, fact75, fact87, fact88, fact89, fact90, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (790560 : Nat).testBit i.val) :=
  Core.mk_realises 790560 (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact72) (dec_false fact73) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact75) (dec_false fact87) (dec_true fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact74, realises8⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨fact93, fact94, fact95, fact96, fact97, fact101, fact104, fact103, fact108, fact110, fact111, fact112, fact113, fact114, fact115, fact102, fact116, fact100, fact117, fact106, fact118, fact109, fact119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact101) (dec_true fact104) (dec_true fact103) (dec_false fact108) (dec_false fact110) (dec_true fact111) (dec_true fact112) (dec_false fact113) (dec_true fact114) (dec_true fact115) (dec_true fact102) (dec_true fact116) (dec_true fact100) (dec_false fact117) (dec_false fact106) (dec_true fact118) (dec_false fact109) (dec_false fact119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, fact120, realises22⟩
-- 11111100000010001100100: sum(one-point-space, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact122, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact133, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact131, fact145, fact134, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  Core.mk_realises 1249343 (dec_true fact122) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_true fact127) (dec_true fact128) (dec_false fact129) (dec_false fact130) (dec_false fact133) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact131) (dec_true fact145) (dec_false fact134) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249343 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact147, realises50⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
