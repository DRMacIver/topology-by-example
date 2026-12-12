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
import TopologyByExample.Operators.OpenExtension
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
import TopologyByExample.Theorems.PolishSpacesCore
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp1 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic53 _ _ Shared00.fact128 («conditional_rule.closed-extension-rigid» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared00.fact121 («conditional_rule.closed-extension-finite-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared00.fact118 («conditional_rule.closed-extension-countable-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared00.fact104 («conditional_rule.closed-extension-abelian-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic53 _ _ Shared00.fact132 («conditional_rule.closed-extension-torsion-homeo» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact5 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic47 _ _ Shared00.fact116 («conditional_rule.closed-extension-compact-open-homeo-group» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h15 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := by
  have h16 : Nonempty TopologyByExample.OpenRigidDendrite := condition6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h16
  have h14 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := inferInstance
  exact h14
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h17 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic104 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact9 : T0Space (sp0) :=
  propLogic47 _ _ Shared00.fact130 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact10 : ¬(T1Space (sp0)) :=
  have _h23 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic62 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ _ fact9 fact10 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact14 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  propLogic53 _ _ Shared00.fact126 («conditional_rule.closed-extension-finitely-many-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact15 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h33 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic105 _ _ («conditional_rule.closed-extension-not-open-orbits» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact16 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic106 _ («conditional_rule.closed-extension-hfpp» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact17 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact18 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h40 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic62 _ («conditional_rule.closed-extension-not-cdh» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact19 : ¬(T2Space (sp0)) :=
  have _h44 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic62 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact20 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ _ fact9 fact19 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact21 : ¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) :=
  propLogic24 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ)))
private theorem fact22 : ¬(CompactSpace (sp0)) :=
  propLogic53 _ _ fact21 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact23 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic106 _ («conditional_rule.closed-extension-path-connected» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact24 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact23 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact25 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (sp0)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h59 : Nonempty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)) := condition7
  propLogic62 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact27 : ¬(DiscreteTopology (sp0)) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (sp0)))
private theorem fact28 : ¬(Finite (sp0)) :=
  propLogic53 _ _ Shared00.fact119 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))
private theorem fact29 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic121 _ _ _ Shared02.fact51 Shared02.fact56 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact30 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact29 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact31 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic122 _ _ _ _ Shared02.fact34 Shared03.fact104 Shared02.fact55 (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact32 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact33 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic123 _ _ _ Shared03.fact103 Shared02.fact45 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
private theorem fact34 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic2 _ _ Shared02.fact59 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite) :=
  propLogic1 _ _ _ fact33 Shared02.fact45 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition36 : Nonempty Unit := by
  have h79 : Nonempty Unit := inferInstance
  exact h79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nontrivial TopologyByExample.RigidDendrite := by
  have h81 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h81
private theorem fact38 : TopologyByExample.RigidSpace (sp1) :=
  have _h80 : Nonempty Unit := condition36
  have _h82 : Nontrivial TopologyByExample.RigidDendrite := condition37
  propLogic124 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact47 Shared01.fact77 Shared00.fact22 Shared02.fact87 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty TopologyByExample.RigidDendrite := by
  have h86 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h86
private theorem fact40 : TopologyByExample.FiniteHomeomorphismGroup (sp1) :=
  have _h85 : Nonempty Unit := condition36
  have _h87 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic125 _ _ _ _ _ Shared00.fact29 Shared00.fact34 Shared01.fact84 Shared01.fact91 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact41 : TopologyByExample.CountableHomeomorphismGroup (sp1) :=
  have _h90 : Nonempty Unit := condition36
  have _h91 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic80 _ _ _ _ _ Shared00.fact29 Shared00.fact31 Shared01.fact85 Shared01.fact91 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : TopologyByExample.AbelianHomeomorphismGroup (sp1) :=
  have _h94 : Nonempty Unit := condition36
  have _h95 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic80 _ _ _ _ _ Shared00.fact29 Shared00.fact23 Shared01.fact71 Shared01.fact91 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : TopologyByExample.TorsionHomeomorphismGroup (sp1) :=
  have _h98 : Nonempty Unit := condition36
  have _h99 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic126 _ _ _ _ _ Shared00.fact29 Shared00.fact46 Shared01.fact96 Shared01.fact91 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact44 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h102 : Nonempty Unit := condition36
  have _h103 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic80 _ _ _ _ _ Shared00.fact29 Shared00.fact27 Shared01.fact74 Shared01.fact91 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h106 : Nonempty Unit := condition36
  have _h107 : Nontrivial TopologyByExample.RigidDendrite := condition37
  propLogic72 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact47 Shared01.fact77 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact46 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact47 : ¬(PreconnectedSpace (sp1)) :=
  have _h113 : Nonempty Unit := condition36
  have _h114 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact48 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic73 _ _ _ Shared01.fact98 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic64 _ _ _ fact47 fact48 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact50 : ¬(DiscreteTopology (sp1)) :=
  propLogic73 _ _ _ Shared01.fact86 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact51 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic54 _ _ _ fact47 fact50 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact52 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h124 : Nonempty Unit := condition36
  have _h125 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic113 _ _ _ _ Shared00.fact29 Shared01.fact91 Shared01.fact89 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic73 _ _ _ Shared01.fact94 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact54 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h130 : Nonempty Unit := condition36
  have _h131 : Nonempty TopologyByExample.RigidDendrite := condition39
  propLogic81 _ _ _ _ Shared00.fact29 Shared00.fact36 Shared01.fact91 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact56 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h136 : Nonempty Unit := condition36
  have _h137 : Nontrivial TopologyByExample.RigidDendrite := condition37
  propLogic127 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact41 Shared02.fact85 Shared00.fact47 Shared01.fact77 Shared01.fact83 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact57 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact58 : T1Space (sp1) :=
  propLogic71 _ _ _ Shared00.fact45 Shared02.fact76 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : T2Space (sp1) :=
  propLogic71 _ _ _ Shared00.fact44 Shared02.fact69 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : CompactSpace (sp1) :=
  propLogic71 _ _ _ Shared00.fact26 Shared02.fact65 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact61 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic71 _ _ _ Shared00.fact37 Shared02.fact81 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact62 : ¬(Finite (sp1)) :=
  propLogic73 _ _ _ Shared02.fact77 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact63 : T0Space (sp1) :=
  propLogic71 _ _ _ Shared00.fact43 Shared02.fact88 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact64 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact65 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact66 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact67 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic0 _ _ Shared00.fact28 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact68 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic4 _ _ Shared00.fact28 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact69 : PreconnectedSpace Unit :=
  propLogic0 _ _ Shared00.fact24 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact70 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact71 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact72 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact73 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic128 _ _ _ Shared03.fact52 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact74 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic128 _ _ _ Shared03.fact43 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact75 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic128 _ _ _ Shared03.fact66 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact76 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic16 _ _ Shared03.fact61 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact77 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic9 _ _ _ fact76 Shared00.fact65 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact78 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic40 _ _ _ fact77 Shared00.fact51 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact79 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ Shared03.fact41 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nonempty (OnePoint ℕ) := by
  have h182 : Nonempty (OnePoint ℕ) := inferInstance
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty ℕ := by
  have h185 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h185
  have h184 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h185
    exact (inferInstance))
  exact h184
private theorem fact82 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h183 : Nonempty (OnePoint ℕ) := condition80
  have _h186 : Nonempty ℕ := condition81
  propLogic129 _ _ _ fact78 fact79 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact83 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact84 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact85 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h194 : Nonempty (OnePoint ℕ) := condition80
  have _h195 : Nonempty ℕ := condition81
  propLogic62 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact86 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic97 _ _ _ Shared00.fact51 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact87 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic54 _ _ _ fact85 fact86 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (OnePoint ℕ ⊕ ℕ)) (h2 := h2))
private theorem fact88 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact89 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact90 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact91 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact92 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact93 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact94 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic120 _ _ _ _ _ _ _ Shared00.fact59 fact93 fact76 Shared00.fact51 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact95 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact96 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic1 _ _ _ fact90 fact95 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact97 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic130 _ _ _ Shared00.fact65 Shared03.fact65 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact98 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic130 _ _ _ Shared00.fact58 Shared03.fact64 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact99 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic131 _ _ _ Shared03.fact46 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact100 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic130 _ _ _ Shared00.fact60 Shared03.fact57 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact101 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic2 _ _ fact70 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact102 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic130 _ _ _ Shared00.fact63 Shared03.fact63 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
-- 00000100000010000001000: closed-extension(sum(open-rigid-dendrite, discrete-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact8, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact20, fact10, fact19, fact22, fact24, fact25, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))) = (fun i ↦ (528416 : Nat).testBit i.val) :=
  Core.mk_realises 528416 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact5) (dec_false fact8) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact20) (dec_false fact10) (dec_false fact19) (dec_false fact22) (dec_true fact24) (dec_false fact25) (dec_false fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ))), inferInstance, fact9, realises7⟩
-- 11111100000010001101100: open-rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OpenRigidDendrite)) ∧ (T1Space TopologyByExample.OpenRigidDendrite) ∧ (T2Space TopologyByExample.OpenRigidDendrite) ∧ (¬(CompactSpace TopologyByExample.OpenRigidDendrite)) ∧ (PreconnectedSpace TopologyByExample.OpenRigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.OpenRigidDendrite)) ∧ (¬(Finite TopologyByExample.OpenRigidDendrite)) := ⟨Shared03.fact103, Shared02.fact51, Shared02.fact52, Shared02.fact34, Shared02.fact61, Shared02.fact36, fact29, fact30, fact31, fact32, Shared02.fact57, Shared02.fact59, fact33, fact34, Shared02.fact50, fact35, Shared03.fact107, Shared03.fact106, Shared02.fact35, Shared02.fact40, Shared03.fact99, Shared02.fact55, Shared02.fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow (TopologyByExample.OpenRigidDendrite) = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  Core.mk_realises 1773631 (dec_true Shared03.fact103) (dec_true Shared02.fact51) (dec_true Shared02.fact52) (dec_true Shared02.fact34) (dec_true Shared02.fact61) (dec_true Shared02.fact36) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false Shared02.fact57) (dec_false Shared02.fact59) (dec_true fact33) (dec_false fact34) (dec_false Shared02.fact50) (dec_false fact35) (dec_true Shared03.fact107) (dec_true Shared03.fact106) (dec_false Shared02.fact35) (dec_true Shared02.fact40) (dec_true Shared03.fact99) (dec_false Shared02.fact55) (dec_false Shared02.fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1773631 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenRigidDendrite), inferInstance, Shared03.fact104, realises51⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact38, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact47, fact61, fact50, fact62⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact38) (dec_true fact40) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_false fact46) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_true fact59) (dec_true fact60) (dec_false fact47) (dec_true fact61) (dec_false fact50) (dec_false fact62)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact63, realises52⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared00.fact22, Shared00.fact34, Shared00.fact31, Shared00.fact23, Shared00.fact46, Shared00.fact27, fact66, fact65, fact67, fact68, Shared00.fact35, Shared00.fact38, Shared00.fact36, Shared00.fact42, Shared00.fact30, fact64, Shared00.fact45, Shared00.fact44, Shared00.fact26, fact69, Shared00.fact37, Shared00.fact29, Shared00.fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared00.fact22) (dec_true Shared00.fact34) (dec_true Shared00.fact31) (dec_true Shared00.fact23) (dec_true Shared00.fact46) (dec_true Shared00.fact27) (dec_true fact66) (dec_true fact65) (dec_true fact67) (dec_true fact68) (dec_true Shared00.fact35) (dec_true Shared00.fact38) (dec_true Shared00.fact36) (dec_true Shared00.fact42) (dec_true Shared00.fact30) (dec_true fact64) (dec_true Shared00.fact45) (dec_true Shared00.fact44) (dec_true Shared00.fact26) (dec_true fact69) (dec_true Shared00.fact37) (dec_true Shared00.fact29) (dec_true Shared00.fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared00.fact43, realises56⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact71, fact72, fact73, fact74, fact75, fact70, fact82, fact83, fact84, fact87, fact88, fact89, fact90, fact91, fact94, fact96, fact97, fact98, fact99, fact85, fact100, fact86, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact70) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact94) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_false fact99) (dec_false fact85) (dec_true fact100) (dec_false fact86) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact102, realises59⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
