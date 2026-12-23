/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.StandardExtraFort
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableCompactnessLEquivalence
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CpDefinitions
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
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
import TopologyByExample.Theorems.Lawrence.PressingDown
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RaikovCompletionTools
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalities
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev spSY55CS2TYJ3Z := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev sp2KNPBRKENOZ3 := TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)
private noncomputable abbrev spJTOWT6O5AOG2 := (TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev sp3CQ4LFQEV3FM := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev spMSECPOOA4WLB := (TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)
private noncomputable abbrev spN6HHBKIJJMZH := (TopologyByExample.SierpinskiCube) ⊕ (Bool)
private noncomputable abbrev spK3BP674JKLRC := (Bool) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev spUAWNMOPLS654 := (TopologyByExample.FourPointCrown) ⊕ (ℕ)
private noncomputable abbrev spPB23TQ2EVLQS := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem factGOYCARJO7WQC : ¬(TopologyByExample.RigidSpace (spPB23TQ2EVLQS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factMECETXTIHLPL : ¬(TopologyByExample.FiniteHomeomorphismGroup (spPB23TQ2EVLQS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factKHSF6RJBIL34 : ¬(TopologyByExample.CountableHomeomorphismGroup (spPB23TQ2EVLQS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factN5JK2PFRLX2E : ¬(TopologyByExample.AbelianHomeomorphismGroup (spPB23TQ2EVLQS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact5TDVA633UOBR : ¬(TopologyByExample.TorsionHomeomorphismGroup (spPB23TQ2EVLQS)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63QZDCAEQGTF : Nontrivial TopologyByExample.RigidDendrite := by
  have h12 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h15 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h15
  have h14 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h15
    exact (inferInstance))
  exact h14
private theorem fact2F6T66SQYDKL : TopologyByExample.CompactOpenHomeoGroup (spPB23TQ2EVLQS) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h16 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW Shared01.factYZHUYVP3R4CV Shared01.fact7CFA3XEKTBXX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factGHFYLGAEHIHA : ¬(TopologyByExample.HomogeneousSpace (spPB23TQ2EVLQS)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h20 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factNE7PUE5PAYOX : ¬(TopologyByExample.BihomogeneousSpace (spPB23TQ2EVLQS)) :=
  propLogicHSOW4744KAQM _ _ factGHFYLGAEHIHA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spPB23TQ2EVLQS)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact27OEVUT4K334 : ¬(PreconnectedSpace (spPB23TQ2EVLQS)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h28 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factNMBLQ2GYVHP5 : ¬(TotallySeparatedSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factO7I5LTEUSGRI : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spPB23TQ2EVLQS)) :=
  propLogicYFONIEFLNX4A _ _ _ fact27OEVUT4K334 factNMBLQ2GYVHP5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spPB23TQ2EVLQS)) (h2 := h2))
private theorem factSHOD5GNJDRI7 : ¬(DiscreteTopology (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factGGKSIZPEOKGK : ¬(TopologyByExample.UniquelyHomogeneousSpace (spPB23TQ2EVLQS)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact27OEVUT4K334 factSHOD5GNJDRI7 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spPB23TQ2EVLQS)) (h2 := h2))
private theorem fact6YQ2CVJ7FFXC : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spPB23TQ2EVLQS)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h39 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW Shared01.factHP2HSHM6QWXE («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factTT3YYW5BMNEP : ¬(TopologyByExample.OpenOrbitsSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factDIH35IZLCEFG : TopologyByExample.HomeomorphismFixedPointProperty (spPB23TQ2EVLQS) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h45 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW Shared01.fact2B6SZR7KNOQT («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factKVL3SNBGL46G : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spPB23TQ2EVLQS)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factLVGQBSJXU7K4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spPB23TQ2EVLQS)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  have _h51 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared01.factKUXIFN5RZK33 Shared01.factDA5EWWZ2Q4L7 Shared01.fact23SI44P6WRE5 Shared01.factUVHLNSEAZAAW Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factUWCTUBNE2TDN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPB23TQ2EVLQS)) :=
  propLogicHSOW4744KAQM _ _ factNE7PUE5PAYOX (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spPB23TQ2EVLQS)))
private theorem factGCTJROMKMIPN : T1Space (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZOR4BNRAW66J Shared01.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factJF3DWPSMVNWZ : T2Space (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMKBUQYRUGJAX Shared01.factSKNEE3JBF5W7 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factGM2SUR5TCZ4G : ¬(CompactSpace (spPB23TQ2EVLQS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4CPIDOOYWNTW : TopologicalSpace.MetrizableSpace (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBNF5MKGZRWIZ Shared01.fact3PQJRGBLGRZY («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factZH4C6Q566WM7 : ¬(Finite (spPB23TQ2EVLQS)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factYEBQRING7MW7 : T0Space (spPB23TQ2EVLQS) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factID4V6FQ3TMB4 Shared01.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem factTMBKODIPO373 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
private theorem factU6LJ5W4NBRVZ : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factTMBKODIPO373 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factP7R3PHZRBEDV : ¬(TopologyByExample.RigidSpace (spJTOWT6O5AOG2)) :=
  propLogicAQEP42RROULG _ _ _ factU6LJ5W4NBRVZ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factSDAF2PBZ4M5X : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
private theorem fact4WAQDYPCMDYQ : Finite TopologyByExample.ThreePointDiscrete := inferInstance
private theorem factV4W4CFVUWXHM : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionK57AGNQ2JI7U : Nonempty TopologyByExample.ThreePointDiscrete := by
  have h74 : Nonempty TopologyByExample.ThreePointDiscrete := inferInstance
  exact h74
private theorem factUKTPDAUUK7Q7 : TopologyByExample.FiniteHomeomorphismGroup (spJTOWT6O5AOG2) :=
  have _h75 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h76 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicZF5VVIBR6TYK _ _ _ _ _ factSDAF2PBZ4M5X factV4W4CFVUWXHM Shared01.factMAVZJS7AY3QH Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-finite-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact7VXML3AYIAKS : TopologyByExample.CountableEndomorphisms TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factORW4JCE4BICN : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact7VXML3AYIAKS (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factMWRQNQDQV4VZ : TopologyByExample.CountableHomeomorphismGroup (spJTOWT6O5AOG2) :=
  have _h83 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h84 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLO4KU3IO7IMS _ _ _ _ _ factSDAF2PBZ4M5X factORW4JCE4BICN Shared01.factAQ7LD2JMBBD4 Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factCS65BBTTKPGM : ¬(TopologyByExample.AbelianHomeomorphismGroup (spJTOWT6O5AOG2)) :=
  propLogicAQEP42RROULG _ _ _ factTMBKODIPO373 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factUASYWSYX2TAT : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factV4W4CFVUWXHM (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factIONKU6P3VSPQ : TopologyByExample.TorsionHomeomorphismGroup (spJTOWT6O5AOG2) :=
  have _h91 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h92 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLMLLR55AU2CK _ _ _ _ _ factSDAF2PBZ4M5X factUASYWSYX2TAT Shared01.factNK5X2I7OBCKB Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factRYZ3RF3L54AU : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factRDNECOFDLWL3 : TopologyByExample.CompactOpenHomeoGroup (spJTOWT6O5AOG2) :=
  have _h97 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h98 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLO4KU3IO7IMS _ _ _ _ _ factSDAF2PBZ4M5X factRYZ3RF3L54AU Shared01.factYZHUYVP3R4CV Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factCIJEUOONUF7O : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact6FADKYC7KY55 : TopologyByExample.HasCofiniteTopology TopologyByExample.ThreePointDiscrete :=
  propLogicVXPYTCAQVOBL _ _ _ factSDAF2PBZ4M5X fact4WAQDYPCMDYQ (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factQNRP5KRPUAUJ : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact6FADKYC7KY55 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factROMCOKOYY6ZD : TotallyDisconnectedSpace TopologyByExample.ThreePointDiscrete :=
  propLogicVXPYTCAQVOBL _ _ _ factCIJEUOONUF7O factQNRP5KRPUAUJ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factLI2RULANX7DU : ¬(TopologyByExample.HomogeneousSpace (spJTOWT6O5AOG2)) :=
  have _h109 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h110 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ factROMCOKOYY6ZD Shared01.fact23SI44P6WRE5 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact23C5R4DWS6CJ : ¬(TopologyByExample.BihomogeneousSpace (spJTOWT6O5AOG2)) :=
  propLogicHSOW4744KAQM _ _ factLI2RULANX7DU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJTOWT6O5AOG2)))
private theorem factBVESP5OFPNQ5 : ¬(PreconnectedSpace (spJTOWT6O5AOG2)) :=
  have _h116 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h117 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factAWXHBXLVPBWE : ¬(TotallySeparatedSpace (spJTOWT6O5AOG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factOGZOMJEEWYRJ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJTOWT6O5AOG2)) :=
  propLogicYFONIEFLNX4A _ _ _ factBVESP5OFPNQ5 factAWXHBXLVPBWE (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spJTOWT6O5AOG2)) (h2 := h2))
private theorem factTTHEX7SZSPJ3 : ¬(DiscreteTopology (spJTOWT6O5AOG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factZV3JKAUOVR5G : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJTOWT6O5AOG2)) :=
  propLogicLWJE4IVQAAPA _ _ _ factBVESP5OFPNQ5 factTTHEX7SZSPJ3 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spJTOWT6O5AOG2)) (h2 := h2))
private theorem factTRNLAIKIYU2C : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJTOWT6O5AOG2)) :=
  have _h127 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h128 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogic2I2UEC7WLPYO _ _ _ _ factSDAF2PBZ4M5X Shared01.factMHQJOWJFUAW4 Shared01.factHP2HSHM6QWXE («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5O2DZ2CLDH5R : ¬(TopologyByExample.OpenOrbitsSpace (spJTOWT6O5AOG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factCZEUBXKJ5ADF : TopologyByExample.HomeomorphismFixedPointProperty (spJTOWT6O5AOG2) :=
  have _h133 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h134 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicGY2CZYN4FBJT _ _ _ _ factSDAF2PBZ4M5X Shared01.fact2B6SZR7KNOQT Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factBZAC7F4G5URJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJTOWT6O5AOG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factEAQLNQPGDC4K : SecondCountableTopology TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factHSH6Y7YNBPOY : TopologicalSpace.SeparableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factEAQLNQPGDC4K (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factW3SGHUKIM2H7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJTOWT6O5AOG2)) :=
  have _h143 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  have _h144 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ factHSH6Y7YNBPOY Shared01.factKUXIFN5RZK33 factROMCOKOYY6ZD Shared01.fact23SI44P6WRE5 Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factQDKMU4J6CM4F : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJTOWT6O5AOG2)) :=
  propLogicHSOW4744KAQM _ _ fact23C5R4DWS6CJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJTOWT6O5AOG2)))
private theorem factTHSMWA7WQUBC : T1Space (spJTOWT6O5AOG2) :=
  propLogicWZFWVUAVDWQS _ _ _ factQNRP5KRPUAUJ Shared01.factZOR4BNRAW66J («conditional_rule.sum-t1» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact77B7L6Z6Z3JL : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factM6SN5B7K5D2G : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact77B7L6Z6Z3JL (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factIDLBEXJJHJ2W : T2Space (spJTOWT6O5AOG2) :=
  propLogicWZFWVUAVDWQS _ _ _ factM6SN5B7K5D2G Shared01.factMKBUQYRUGJAX («conditional_rule.sum-t2» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factMBYX262O5IPR : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact3QBKT2FVQWBL : CompactSpace (spJTOWT6O5AOG2) :=
  propLogicWZFWVUAVDWQS _ _ _ factMBYX262O5IPR Shared01.factJ3UC2RHH7UXC («conditional_rule.sum-compact» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factHLU5UIJK2QWN : TopologicalSpace.MetrizableSpace (spJTOWT6O5AOG2) :=
  propLogicWZFWVUAVDWQS _ _ _ fact77B7L6Z6Z3JL Shared01.factBNF5MKGZRWIZ («conditional_rule.sum-metrizable» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factXZ4KOL2B6ZCR : ¬(Finite (spJTOWT6O5AOG2)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXQSEXQ7OBXG («conditional_rule.sum-finite» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact3UMCGYROPJMU : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factCIJEUOONUF7O (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factQFEAH7ANV2KK : T0Space (spJTOWT6O5AOG2) :=
  propLogicWZFWVUAVDWQS _ _ _ fact3UMCGYROPJMU Shared01.factID4V6FQ3TMB4 («conditional_rule.sum-t0» (X := (TopologyByExample.ThreePointDiscrete)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factQSQRV6F7FCDL : TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact6FADKYC7KY55 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factOGAPWDQZOWYG : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete :=
  have _h172 : Nonempty TopologyByExample.ThreePointDiscrete := conditionK57AGNQ2JI7U
  propLogicOVQ5B3QYRHE2 _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factYARHOTBOUNAV : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factOGAPWDQZOWYG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factWCRNVERV7H6N : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factCA3AFPEGKJRX : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete) :=
  propLogicHXGCY2TARWSJ _ _ _ factSDAF2PBZ4M5X factTMBKODIPO373 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-abelian-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact2LSAG477G2VW : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4WAQDYPCMDYQ (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factNX2NQ7RVH2BT : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic2ONNXVYZFURY _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factA4EXYK4LNHWJ : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factNX2NQ7RVH2BT (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factTFE5L26QJBME : 3 ≤ Cardinal.mk TopologyByExample.ThreePointDiscrete := by rw [TopologyByExample.SmallCardinalities.fin_three]
private theorem factDVV5S4OU5EL6 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic5WFBFOOQH3TN _ _ factTFE5L26QJBME (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (TopologyByExample.ThreePointDiscrete)) (h1 := h1))
private theorem factAFY5EKNV56VH : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogicZZGHTQPGM6GV _ _ _ factSDAF2PBZ4M5X factDVV5S4OU5EL6 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem fact3IC7UME24QNE : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factSDAF2PBZ4M5X (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factUMDGNWERUT5Y : ¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete) :=
  propLogicNXLAYIACK4BU _ _ _ factSDAF2PBZ4M5X factDVV5S4OU5EL6 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
private theorem factWSBJWPDV4DEK : ¬(TopologyByExample.RigidSpace (spK3BP674JKLRC)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factVVDGSHEDHXAW : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic2ONNXVYZFURY _ _ Shared01.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h199 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h199
  have h198 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h199
    exact (inferInstance))
  exact h198
private theorem fact6752EIK4C65M : TopologyByExample.FiniteHomeomorphismGroup (spK3BP674JKLRC) :=
  have _h200 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h201 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicFGIVXA4EXIYB _ _ _ _ _ Shared01.fact7MBE5QM3AHDX factVVDGSHEDHXAW Shared01.factMAVZJS7AY3QH Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factMEJ5WMAJZKAR : TopologyByExample.CountableHomeomorphismGroup (spK3BP674JKLRC) :=
  have _h204 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h205 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factY2JJ42KV6553 Shared01.factAQ7LD2JMBBD4 Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact4JFJ6LKWIRWB : TopologyByExample.AbelianHomeomorphismGroup (spK3BP674JKLRC) :=
  have _h208 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h209 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.fact63YOKCFWM37N Shared01.factPHJ3POTOXQDZ Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factIOQ6Q43AIWP6 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic2ONNXVYZFURY _ _ factVVDGSHEDHXAW (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
private theorem factEXEPZ5O7AGQM : TopologyByExample.TorsionHomeomorphismGroup (spK3BP674JKLRC) :=
  have _h214 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h215 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicGBWBT2LMWUJE _ _ _ _ _ Shared01.fact7MBE5QM3AHDX factIOQ6Q43AIWP6 Shared01.factNK5X2I7OBCKB Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factR2C7GIIIXY3Z : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
private theorem factI3CQYM2GCNFO : TopologyByExample.CompactOpenHomeoGroup (spK3BP674JKLRC) :=
  have _h220 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h221 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact7MBE5QM3AHDX factR2C7GIIIXY3Z Shared01.factYZHUYVP3R4CV Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact32YUXLCQPC7I : ¬(TopologyByExample.HomogeneousSpace (spK3BP674JKLRC)) :=
  have _h224 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h225 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared01.factZ3ROQCLJ63DT Shared01.fact23SI44P6WRE5 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factSDHG2VTE7FOM : ¬(TopologyByExample.BihomogeneousSpace (spK3BP674JKLRC)) :=
  propLogicHSOW4744KAQM _ _ fact32YUXLCQPC7I (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spK3BP674JKLRC)))
private theorem factM4HYHQMDOVPM : ¬(PreconnectedSpace (spK3BP674JKLRC)) :=
  have _h231 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h232 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact6YVK2LVUYRFH : ¬(TotallySeparatedSpace (spK3BP674JKLRC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact75UWAXBS5JTB : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spK3BP674JKLRC)) :=
  propLogicYFONIEFLNX4A _ _ _ factM4HYHQMDOVPM fact6YVK2LVUYRFH (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spK3BP674JKLRC)) (h2 := h2))
private theorem factHMX6PXLTAGI3 : ¬(DiscreteTopology (spK3BP674JKLRC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factBE6YA3PFWQM3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spK3BP674JKLRC)) :=
  propLogicLWJE4IVQAAPA _ _ _ factM4HYHQMDOVPM factHMX6PXLTAGI3 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spK3BP674JKLRC)) (h2 := h2))
private theorem factEWGNGAM4ULOM : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spK3BP674JKLRC)) :=
  have _h242 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h243 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogic2I2UEC7WLPYO _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.factMHQJOWJFUAW4 Shared01.factHP2HSHM6QWXE («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factIPOLYJ6HIXPM : ¬(TopologyByExample.OpenOrbitsSpace (spK3BP674JKLRC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factHC3NGUZYWNCZ : TopologyByExample.HomeomorphismFixedPointProperty (spK3BP674JKLRC) :=
  have _h248 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h249 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact7MBE5QM3AHDX Shared01.fact2B6SZR7KNOQT Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact6D4O2LP7PDSQ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spK3BP674JKLRC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factX4C5SEGWG7YV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spK3BP674JKLRC)) :=
  have _h254 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h255 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ Shared01.factHBQD4VHIGSBB Shared01.factKUXIFN5RZK33 Shared01.factZ3ROQCLJ63DT Shared01.fact23SI44P6WRE5 Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5L6IZFUIIQS7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spK3BP674JKLRC)) :=
  propLogicHSOW4744KAQM _ _ factSDHG2VTE7FOM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spK3BP674JKLRC)))
private theorem factACWQUHLFSLCB : T1Space (spK3BP674JKLRC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIVLTXHFEXM4G Shared01.factZOR4BNRAW66J («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factEWC7D3ETDVX3 : T2Space (spK3BP674JKLRC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLKYBW25C66W2 Shared01.factMKBUQYRUGJAX («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5ZGEYMTXWADT : CompactSpace (spK3BP674JKLRC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDQORMFDCDOSA Shared01.factJ3UC2RHH7UXC («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factDZJCMOFLIUFO : TopologicalSpace.MetrizableSpace (spK3BP674JKLRC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGV3FNNNYAAQM Shared01.factBNF5MKGZRWIZ («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factQ3ACBUYAWUE4 : ¬(Finite (spK3BP674JKLRC)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAXQSEXQ7OBXG («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factBUUYX5GRSK6S : T0Space (spK3BP674JKLRC) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKP2X2MM4NWXY Shared01.factID4V6FQ3TMB4 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factBJXPWUP5ICTL : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ Shared01.factAQ7LD2JMBBD4 Shared01.factEEO7UPNIHAN2 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.RigidDendrite)))
private theorem fact3TRYZNQGSJ3Z : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogicHSOW4744KAQM _ _ factBJXPWUP5ICTL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RigidDendrite)))
private theorem factER447LQVJWSK : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ Shared01.factPHJ3POTOXQDZ Shared01.factID4V6FQ3TMB4 Shared01.factTVPPVCXOZJQN (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem factPYP5KU7HH55M : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ Shared01.factJ3UC2RHH7UXC Shared01.factBNF5MKGZRWIZ Shared01.factTVPPVCXOZJQN (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem factOKZO7AQEPLQW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite) :=
  propLogicPO62FX7M2V75 _ _ _ Shared01.fact2B6SZR7KNOQT Shared01.factRHFXDT2UNJ3I (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem factDVUAHY3KEPWF : ¬(TopologyByExample.RigidSpace (spN6HHBKIJJMZH)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIYZ54657UTJD : Nontrivial TopologyByExample.SierpinskiCube := by
  have h284 : Nontrivial TopologyByExample.SierpinskiCube := inferInstance
  exact h284
private theorem fact2LLI3VTJ7P5H : TopologyByExample.FiniteHomeomorphismGroup (spN6HHBKIJJMZH) :=
  have _h285 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h286 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQQCGENASXDHR _ _ _ _ _ Shared01.factUM2HW7JKITDA Shared01.factZ3ROQCLJ63DT Shared01.factOYUO3YOL4CLH factVVDGSHEDHXAW («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factEOHQ6XVLHYCF : TopologyByExample.CountableHomeomorphismGroup (spN6HHBKIJJMZH) :=
  have _h289 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h290 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQQCGENASXDHR _ _ _ _ _ Shared01.factUM2HW7JKITDA Shared01.factZ3ROQCLJ63DT Shared01.fact3I4DZZABZ7YY Shared01.factY2JJ42KV6553 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factPDN23FPZZUJB : ¬(TopologyByExample.AbelianHomeomorphismGroup (spN6HHBKIJJMZH)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factNS7TNJQWK57P («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factPARYSOTU5VAE : TopologyByExample.TorsionHomeomorphismGroup (spN6HHBKIJJMZH) :=
  have _h295 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h296 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQQCGENASXDHR _ _ _ _ _ Shared01.factUM2HW7JKITDA Shared01.factZ3ROQCLJ63DT Shared01.factJHSE6KTDTYG2 factIOQ6Q43AIWP6 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factFFZ3V6PHNW43 : TopologyByExample.CompactOpenHomeoGroup (spN6HHBKIJJMZH) :=
  have _h299 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h300 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factUM2HW7JKITDA Shared01.factZ3ROQCLJ63DT Shared01.fact7YO3HVWYXSFN factR2C7GIIIXY3Z («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factG22ZO2GYQA6N : ¬(TopologyByExample.HomogeneousSpace (spN6HHBKIJJMZH)) :=
  have _h303 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h304 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factUM2HW7JKITDA Shared01.factZ3ROQCLJ63DT («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factOXUF6MPLRA77 : T0Space (spN6HHBKIJJMZH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGCLO5JYUA56H Shared01.factKP2X2MM4NWXY («conditional_rule.sum-t0» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factQNNBPFLQHMZH : ¬(T1Space (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCW52WQBCEBFA («conditional_rule.sum-t1» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact2E7TVF7DQIKX : ¬(TopologyByExample.BihomogeneousSpace (spN6HHBKIJJMZH)) :=
  propLogicNXLAYIACK4BU _ _ _ factOXUF6MPLRA77 factQNNBPFLQHMZH (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spN6HHBKIJJMZH)))
private theorem factRDIDXS4QOD2U : ¬(TopologyByExample.SemiregularSpace (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWOPOB6LCRB76 («conditional_rule.sum-semiregular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factVMW6XFUCCHQM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spN6HHBKIJJMZH)) :=
  propLogicMOXRQAPASZVF _ _ _ factQNNBPFLQHMZH factRDIDXS4QOD2U (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spN6HHBKIJJMZH)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionE7MDNK7HLY4E : Nonempty TopologyByExample.SierpinskiCube := by
  have h318 : Nonempty TopologyByExample.SierpinskiCube := inferInstance
  exact h318
private theorem factGSAVWOKKSLOW : ¬(PreconnectedSpace (spN6HHBKIJJMZH)) :=
  have _h319 : Nonempty TopologyByExample.SierpinskiCube := conditionE7MDNK7HLY4E
  have _h320 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factZCH7EOGCMRJ3 : ¬(DiscreteTopology (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWV6UURYYNDCH («conditional_rule.sum-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact2TGYQ3OJ35PJ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spN6HHBKIJJMZH)) :=
  propLogicLWJE4IVQAAPA _ _ _ factGSAVWOKKSLOW factZCH7EOGCMRJ3 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spN6HHBKIJJMZH)) (h2 := h2))
private theorem fact3D3D5E7IUGV4 : TopologyByExample.FinitelyManyOrbitsSpace (spN6HHBKIJJMZH) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factILKWPTL2P7IH Shared01.factRP75FMURJGTY (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factHG7JBTSCHW3K : ¬(TopologyByExample.OpenOrbitsSpace (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7PQAJ3FAEB2Q («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factJNMSBXLIWXLR : TopologyByExample.HomeomorphismFixedPointProperty (spN6HHBKIJJMZH) :=
  have _h330 : Nontrivial TopologyByExample.SierpinskiCube := conditionIYZ54657UTJD
  have _h331 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factUM2HW7JKITDA Shared01.factZ3ROQCLJ63DT Shared01.fact4JWEU65XFI3G («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factI4Y5HKAKA5OA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUOB3GQPHTS3Z («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact7CA65FOL3RI7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spN6HHBKIJJMZH)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ Shared01.factNGA6SYZUZGCU Shared01.factXPUREMU64WBM Shared01.factXQSY6M62PGWG Shared01.factWV6UURYYNDCH («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factJYQM42EOCGHA : ¬(CompletelyRegularSpace (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTV67VG7S66HP («conditional_rule.sum-completely-regular» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factXWVEYA77UACR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spN6HHBKIJJMZH)) :=
  propLogicHSOW4744KAQM _ _ factJYQM42EOCGHA (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spN6HHBKIJJMZH)))
private theorem factBN2USI7D75YA : ¬(T2Space (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRC7LZY3NN4W3 («conditional_rule.sum-t2» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem fact7NJZVY366RIQ : CompactSpace (spN6HHBKIJJMZH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHFXPN4PNM25W Shared01.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factEKKVOOYXBG33 : ¬(TopologicalSpace.MetrizableSpace (spN6HHBKIJJMZH)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact67B4I3KE4OFY («conditional_rule.sum-metrizable» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
private theorem factOHBX45O7H3OG : Finite (spN6HHBKIJJMZH) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNRZEHJD6EXPZ Shared01.fact5IWEQYX7BZJ7 («conditional_rule.sum-finite» (X := (TopologyByExample.SierpinskiCube)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYD467XQHQ3N7 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h350 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h350
private theorem factNAJTEFRZSDOK : ¬(TopologyByExample.RigidSpace (spMSECPOOA4WLB)) :=
  have _h351 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h352 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.factPZO6OBITIBMD («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact2RPHN5QAP5VT : ¬(TopologyByExample.FiniteHomeomorphismGroup (spMSECPOOA4WLB)) :=
  have _h355 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h356 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.fact7M7AF3B7PXR4 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factBAGRWBOCNOPV : ¬(TopologyByExample.CountableHomeomorphismGroup (spMSECPOOA4WLB)) :=
  have _h359 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h360 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.factF7VSCRFPUFIZ («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factP6KYOLBPGNRI : ¬(TopologyByExample.AbelianHomeomorphismGroup (spMSECPOOA4WLB)) :=
  have _h363 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h364 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.fact74NJ5NH3FEGV («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factTKH2OQDCWAIU : ¬(TopologyByExample.TorsionHomeomorphismGroup (spMSECPOOA4WLB)) :=
  have _h367 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h368 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicAQEP42RROULG _ _ _ Shared01.fact3HRQSEWRCWA4 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factPITJAABTUISI : CompactSpace (spMSECPOOA4WLB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factNDQ53TSBUXHU Shared01.factDQORMFDCDOSA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factGJ5V7C4K64KF : T2Space (spMSECPOOA4WLB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factCFKXWTVWWK5X Shared01.factLKYBW25C66W2 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factR4I6PH4WLLA7 : TopologyByExample.CompactOpenHomeoGroup (spMSECPOOA4WLB) :=
  propLogicB6XQEAJICZUX _ _ _ factPITJAABTUISI factGJ5V7C4K64KF (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (spMSECPOOA4WLB)))
private theorem factWSIGEEJUVRUH : TopologyByExample.ScatteredSpace (spMSECPOOA4WLB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factFI3U2AZJSOAV Shared01.factDXS7A3AEBYTZ (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact64RCVIRONZJO : ¬(DiscreteTopology (spMSECPOOA4WLB)) :=
  have _h380 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared01.factSJ6HWXWMFZT3 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact5LIUZZKL4W5H : ¬(TopologyByExample.HomogeneousSpace (spMSECPOOA4WLB)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factWSIGEEJUVRUH fact64RCVIRONZJO (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (spMSECPOOA4WLB)))
private theorem factVS2SWC2TXD3S : ¬(TopologyByExample.BihomogeneousSpace (spMSECPOOA4WLB)) :=
  propLogicHSOW4744KAQM _ _ fact5LIUZZKL4W5H (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spMSECPOOA4WLB)))
private theorem fact7E4PORIXRDFQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spMSECPOOA4WLB)) :=
  propLogicBTI3WTX5LYSO _ _ factVS2SWC2TXD3S (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spMSECPOOA4WLB)))
private theorem fact7VCVRLIMH4S2 : ¬(PreconnectedSpace (spMSECPOOA4WLB)) :=
  have _h389 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h390 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7MENM4UNML4U («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factEDQKU7GUMCKA : ¬(TopologyByExample.UniquelyHomogeneousSpace (spMSECPOOA4WLB)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact7VCVRLIMH4S2 fact64RCVIRONZJO (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spMSECPOOA4WLB)) (h2 := h2))
private theorem fact5P6SCYNMMT37 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (spMSECPOOA4WLB)) :=
  have _h395 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h396 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPR4KSJUQ6IKC («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factRROAQNT3LIBH : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spMSECPOOA4WLB)) :=
  propLogic7P4VMALEVM6E _ _ _ factWSIGEEJUVRUH fact5P6SCYNMMT37 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (spMSECPOOA4WLB)))
private theorem factMFKPNDJXGQQR : ¬(TopologyByExample.OpenOrbitsSpace (spMSECPOOA4WLB)) :=
  propLogic7P4VMALEVM6E _ _ _ factWSIGEEJUVRUH fact64RCVIRONZJO (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (spMSECPOOA4WLB)))
private theorem factKMDK3F5PHBJR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spMSECPOOA4WLB)) :=
  have _h402 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h403 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact3XDCPFZ2Y5CU («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factAC4ZEDNZ5DLJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spMSECPOOA4WLB)) :=
  propLogicBTI3WTX5LYSO _ _ factMFKPNDJXGQQR (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spMSECPOOA4WLB)))
private theorem factHNI4P2YXAOR2 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicCMPIRBUYC3IY _ _ Shared01.factQCXVDIWNNY3G (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h1 := h1))
private theorem factF5YYHAPKCVDP : TopologyByExample.CountableDenseHomogeneousSpace (spMSECPOOA4WLB) :=
  propLogicVEBSKBEKPPNU _ _ _ _ _ factHNI4P2YXAOR2 Shared01.fact7MBE5QM3AHDX («conditional_rule.product-discrete-cdh» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factC7JN55GMKIAI : ¬(∀ S : Set (Set (spMSECPOOA4WLB)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h413 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared01.fact5CRK32YYBDWA («conditional_rule.product-countable-chain-condition-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factVUEO3YTGGKGB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMSECPOOA4WLB)) :=
  propLogicNXLAYIACK4BU _ _ _ factPITJAABTUISI factC7JN55GMKIAI (fun _ _ ↦ «conditional_rule.compact-admits-group-implies-ccc» (X := (spMSECPOOA4WLB)))
private theorem factVW7ALU6SODE3 : T1Space (spMSECPOOA4WLB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact4QRXM5GZXIKM Shared01.factIVLTXHFEXM4G (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factM5HHM3USJVJB : ¬(TopologicalSpace.MetrizableSpace (spMSECPOOA4WLB)) :=
  have _h419 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h420 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGW3PWAKDWMXW («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factVZPNZKTOIIFM : ¬(Finite (spMSECPOOA4WLB)) :=
  have _h423 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  have _h424 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPO3CHGZ4KQ2Y («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem fact7ADQCLRMMUPZ : T0Space (spMSECPOOA4WLB) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.fact7CFGPFQGNJCG Shared01.factKP2X2MM4NWXY (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (Bool)))
private theorem factUWXRJZF6QLYJ : ¬(TopologyByExample.RigidSpace (spSY55CS2TYJ3Z)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factPZO6OBITIBMD («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact4EQOWPYKKQSB : ¬(TopologyByExample.FiniteHomeomorphismGroup (spSY55CS2TYJ3Z)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact7M7AF3B7PXR4 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factRUNDJQOXXKFH : ¬(TopologyByExample.CountableHomeomorphismGroup (spSY55CS2TYJ3Z)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factF7VSCRFPUFIZ («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factVF4XUFP4YQRF : ¬(TopologyByExample.AbelianHomeomorphismGroup (spSY55CS2TYJ3Z)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact74NJ5NH3FEGV («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact6L4XPCRRSZOY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spSY55CS2TYJ3Z)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact3HRQSEWRCWA4 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionV6Z5A7AKJSVN : Nontrivial TopologyByExample.FourPointCrown := by
  have h439 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h439
private theorem fact6BBFROOPPL3N : TopologyByExample.CompactOpenHomeoGroup (spSY55CS2TYJ3Z) :=
  have _h440 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h441 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factYG3RYW3GQG45 Shared01.factYGHIXWDPNMXY Shared01.factPVAOYRUDNQY7 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factTXL6TENJVTRR : ¬(TopologyByExample.HomogeneousSpace (spSY55CS2TYJ3Z)) :=
  have _h444 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h445 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factYG3RYW3GQG45 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact5SPYNCE5NLEB : T0Space (spSY55CS2TYJ3Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.fact7CFGPFQGNJCG («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factOLCYYZY6YV5H : ¬(T1Space (spSY55CS2TYJ3Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factMHLHITOZKQIC : ¬(TopologyByExample.BihomogeneousSpace (spSY55CS2TYJ3Z)) :=
  propLogicNXLAYIACK4BU _ _ _ fact5SPYNCE5NLEB factOLCYYZY6YV5H (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spSY55CS2TYJ3Z)))
private theorem factMZIJR2PZQ7BY : ¬(TopologyByExample.SemiregularSpace (spSY55CS2TYJ3Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factJDO54KRHMZ2P : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spSY55CS2TYJ3Z)) :=
  propLogicMOXRQAPASZVF _ _ _ factOLCYYZY6YV5H factMZIJR2PZQ7BY (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spSY55CS2TYJ3Z)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionT2MQL6PXSS4D : Nonempty TopologyByExample.FourPointCrown := by
  have h459 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h459
private theorem factRGGBCGOY7UHW : ¬(PreconnectedSpace (spSY55CS2TYJ3Z)) :=
  have _h460 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h461 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factND6645KKCLBF : ¬(DiscreteTopology (spSY55CS2TYJ3Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSJ6HWXWMFZT3 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factEYHZ2ICDXOK7 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spSY55CS2TYJ3Z)) :=
  propLogicLWJE4IVQAAPA _ _ _ factRGGBCGOY7UHW factND6645KKCLBF (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spSY55CS2TYJ3Z)) (h2 := h2))
private theorem factQNFC7RJ5CHM6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spSY55CS2TYJ3Z)) :=
  have _h467 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h468 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicNBBD4STOB2LB _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factYG3RYW3GQG45 Shared01.factUFQE6Z36GTVG («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factALK3IUFV2WU5 : ¬(TopologyByExample.OpenOrbitsSpace (spSY55CS2TYJ3Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factABA426W5TNHQ («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factIE3IG77OUIWJ : TopologyByExample.HomeomorphismFixedPointProperty (spSY55CS2TYJ3Z) :=
  have _h473 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h474 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factYG3RYW3GQG45 Shared01.fact3Z6IFDCTLF6U («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact4GQCF36UDXZS : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spSY55CS2TYJ3Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5MWAX7IOSQHU («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factCTMRK4PSNF6C : ¬(TopologicalSpace.SeparableSpace (spSY55CS2TYJ3Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQCXVDIWNNY3G («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factEN3ZW3XF6THM : TopologyByExample.CountableDenseHomogeneousSpace (spSY55CS2TYJ3Z) :=
  propLogicCMPIRBUYC3IY _ _ factCTMRK4PSNF6C (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spSY55CS2TYJ3Z)) (h1 := h1))
private theorem factTISYAX5BS2Q4 : ¬(CompletelyRegularSpace (spSY55CS2TYJ3Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factWGS2B64AIUIF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spSY55CS2TYJ3Z)) :=
  propLogicHSOW4744KAQM _ _ factTISYAX5BS2Q4 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spSY55CS2TYJ3Z)))
private theorem factVHB6NCIVI25E : ¬(T2Space (spSY55CS2TYJ3Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factA4RIBKJXCTHO : CompactSpace (spSY55CS2TYJ3Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZYAIY5AKYIML Shared01.factNDQ53TSBUXHU («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factFHLWGWME3TBY : ¬(TopologicalSpace.MetrizableSpace (spSY55CS2TYJ3Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGW3PWAKDWMXW («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factLNU76T6TECTT : ¬(Finite (spSY55CS2TYJ3Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPO3CHGZ4KQ2Y («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factXDVHVVMLOLIF : ¬(TopologyByExample.RigidSpace (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factPZO6OBITIBMD («conditional_rule.open-extension-rigid» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factJEGGW2MX4S5U : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact7M7AF3B7PXR4 («conditional_rule.open-extension-finite-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factBH3HXB7HV3DW : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factF7VSCRFPUFIZ («conditional_rule.open-extension-countable-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factZI7MLYOY7E6A : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact74NJ5NH3FEGV («conditional_rule.open-extension-abelian-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factN3B7V57TLVQP : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3HRQSEWRCWA4 («conditional_rule.open-extension-torsion-homeo» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factYYSFMM3PFIYK : TopologyByExample.CompactOpenHomeoGroup (sp2KNPBRKENOZ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factPVAOYRUDNQY7 («conditional_rule.open-extension-compact-open-homeo-group» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact56E5YIPUEGEV : ¬(TopologyByExample.HomogeneousSpace (sp2KNPBRKENOZ3)) :=
  have _h507 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factOIT2NOBV6WQT : T0Space (sp2KNPBRKENOZ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact7CFGPFQGNJCG («conditional_rule.open-extension-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factOUW7RKLEEWGW : ¬(T1Space (sp2KNPBRKENOZ3)) :=
  have _h513 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factRPTHJT4V4DFS : ¬(TopologyByExample.BihomogeneousSpace (sp2KNPBRKENOZ3)) :=
  propLogicNXLAYIACK4BU _ _ _ factOIT2NOBV6WQT factOUW7RKLEEWGW (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2KNPBRKENOZ3)))
private theorem factLX5TKU5KQIRK : ¬(T2Space (sp2KNPBRKENOZ3)) :=
  have _h518 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact2CSTD7PLZ4CE : ¬(PreirreducibleSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.fact5CRK32YYBDWA (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factFAX4ZSUDIWVC : ¬(PreirreducibleSpace (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ fact2CSTD7PLZ4CE («conditional_rule.open-extension-hyperconnected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factIROIBJZNMEVK : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2KNPBRKENOZ3)) :=
  propLogicMOXRQAPASZVF _ _ _ factLX5TKU5KQIRK factFAX4ZSUDIWVC (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (sp2KNPBRKENOZ3)) (h2 := h2))
private theorem fact7DG3CXLMKLGG : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2KNPBRKENOZ3)) :=
  propLogicBTI3WTX5LYSO _ _ fact56E5YIPUEGEV (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp2KNPBRKENOZ3)))
private theorem fact3DAPEGPVIEAK : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factUFQE6Z36GTVG («conditional_rule.open-extension-finitely-many-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factRXFYU3AWM5NA : ¬(TopologyByExample.OpenOrbitsSpace (sp2KNPBRKENOZ3)) :=
  have _h530 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factSFRV3MPER2WU : TopologyByExample.HomeomorphismFixedPointProperty (sp2KNPBRKENOZ3) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factTTCQFJLPLXPJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2KNPBRKENOZ3)) :=
  propLogicBTI3WTX5LYSO _ _ factRXFYU3AWM5NA (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2KNPBRKENOZ3)))
private theorem factC5WTWJ5EUIA2 : ¬(TopologicalSpace.SeparableSpace (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factQCXVDIWNNY3G («conditional_rule.open-extension-separable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factHXN6XDYC464W : TopologyByExample.CountableDenseHomogeneousSpace (sp2KNPBRKENOZ3) :=
  propLogicCMPIRBUYC3IY _ _ factC5WTWJ5EUIA2 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2KNPBRKENOZ3)) (h1 := h1))
private theorem factENLQ4VEKFVXA : ¬(CompletelyRegularSpace (sp2KNPBRKENOZ3)) :=
  have _h542 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factW6Y24B5C6QVF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2KNPBRKENOZ3)) :=
  propLogicHSOW4744KAQM _ _ factENLQ4VEKFVXA (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2KNPBRKENOZ3)))
private theorem factAZDEF7WD2DRU : CompactSpace (sp2KNPBRKENOZ3) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factUZBUMKQO7KYE : PreconnectedSpace (sp2KNPBRKENOZ3) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factUIUZTY77R4N6 : ¬(TopologicalSpace.MetrizableSpace (sp2KNPBRKENOZ3)) :=
  have _h550 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact2DNAI5LHV7S3 : ¬(DiscreteTopology (sp2KNPBRKENOZ3)) :=
  have _h553 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := conditionYD467XQHQ3N7
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem fact7UTRW7D7TB4A : ¬(Finite (sp2KNPBRKENOZ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factPO3CHGZ4KQ2Y («conditional_rule.open-extension-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
private theorem factB7S537AEF6XQ : ¬(TopologyByExample.RigidSpace (spUAWNMOPLS654)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factVWVGDVE4OBL6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spUAWNMOPLS654)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factT5I4RSZPSAHZ : ¬(TopologyByExample.CountableHomeomorphismGroup (spUAWNMOPLS654)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factU3LSP7GRON6W : ¬(TopologyByExample.AbelianHomeomorphismGroup (spUAWNMOPLS654)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factCG33HO2FLA5L : ¬(TopologyByExample.TorsionHomeomorphismGroup (spUAWNMOPLS654)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factLOXXU35OYOLO : TopologyByExample.CompactOpenHomeoGroup (spUAWNMOPLS654) :=
  have _h568 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h569 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factUVHLNSEAZAAW Shared01.factYGHIXWDPNMXY Shared01.fact7CFA3XEKTBXX («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factAJFSF54ER7XF : ¬(TopologyByExample.HomogeneousSpace (spUAWNMOPLS654)) :=
  have _h572 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h573 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factUVHLNSEAZAAW («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact36YYZE6W6MKA : T0Space (spUAWNMOPLS654) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact7BQ2YOLYOTNE : ¬(T1Space (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factALIUWQLMRB6Q : ¬(TopologyByExample.BihomogeneousSpace (spUAWNMOPLS654)) :=
  propLogicNXLAYIACK4BU _ _ _ fact36YYZE6W6MKA fact7BQ2YOLYOTNE (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spUAWNMOPLS654)))
private theorem factFRCKU56FBY7O : ¬(TopologyByExample.SemiregularSpace (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact5TCWLKDOJFUX : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spUAWNMOPLS654)) :=
  propLogicMOXRQAPASZVF _ _ _ fact7BQ2YOLYOTNE factFRCKU56FBY7O (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spUAWNMOPLS654)) (h2 := h2))
private theorem factACQKL5NYBXPN : ¬(PreconnectedSpace (spUAWNMOPLS654)) :=
  have _h587 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h588 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factINUULSVGZEOI : ¬(DiscreteTopology (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factIVJ4QCQ6ARWV («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factMFXUWEVWKDTC : ¬(TopologyByExample.UniquelyHomogeneousSpace (spUAWNMOPLS654)) :=
  propLogicLWJE4IVQAAPA _ _ _ factACQKL5NYBXPN factINUULSVGZEOI (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spUAWNMOPLS654)) (h2 := h2))
private theorem factOFMW5II5AU46 : TopologyByExample.FinitelyManyOrbitsSpace (spUAWNMOPLS654) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factL2OVGAPPLGFR Shared01.factMBKX3KC6WEL3 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factFLGOGHTDRSRF : ¬(TopologyByExample.OpenOrbitsSpace (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factBRPQUJPWX3PN : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spUAWNMOPLS654)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factXYBZ3O7LXMQV Shared01.factGFKFR5NLJZ3A («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factOQZYH7VQJ3OJ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factAC7IPM2F3PYG : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spUAWNMOPLS654)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared01.factBZ6KLZQAS5QG Shared01.factQKYQHGSQS6WJ Shared01.factCJF5HOYM4DMP Shared01.factIVJ4QCQ6ARWV («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factVQW5EBLH4J7V : ¬(CompletelyRegularSpace (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact655LWWXSXKHJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spUAWNMOPLS654)) :=
  propLogicHSOW4744KAQM _ _ factVQW5EBLH4J7V (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spUAWNMOPLS654)))
private theorem fact3RXBOLBDZ6LD : ¬(T2Space (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factKNEXMAE5MLMT : ¬(CompactSpace (spUAWNMOPLS654)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factYQOL6BWZH5DF : ¬(TopologicalSpace.MetrizableSpace (spUAWNMOPLS654)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factD6JWOLGH5IHU : ¬(Finite (spUAWNMOPLS654)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem factKDFL6T4CERYX : Cardinal.mk TopologyByExample.FortTwoToC.Space = 2 ^ Cardinal.continuum := TopologyByExample.Cardinals.Standard.fortPower_size
private theorem factD3EJH3UCDTMI : ¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicKPHPOYNN3IM2 _ _ _ Shared01.factSZH3P2X2HONA factKDFL6T4CERYX (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-not-cardinality-2-to-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factADSQ3CFP56ZK : ¬(TopologyByExample.RigidSpace (sp3CQ4LFQEV3FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factD3EJH3UCDTMI («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factH3MYETP5T4XP : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factSZH3P2X2HONA Shared01.factWH6HOEJ2V4Q6 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factKM2SIBZ3R2ZI : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factH3MYETP5T4XP (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factMMB764AMWWOA : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3CQ4LFQEV3FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factKM2SIBZ3R2ZI («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factBZGN2V7K7E35 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3CQ4LFQEV3FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factH3MYETP5T4XP («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factCE5UAIGJQ7HE : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ Shared01.fact6DWMH6SKLV7F (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factFQKAQDVCYZC7 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factCE5UAIGJQ7HE (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factX2S4PLFPWB6H : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogicDYFBLI66A5FD _ _ _ _ Shared01.factJNCWB67SN4MT Shared01.factFQRKGSYNHZJO factFQKAQDVCYZC7 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2R5GVFQHYY3H : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3CQ4LFQEV3FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factX2S4PLFPWB6H («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNRZYQBNQK2RM : TopologyByExample.EmbedsInWGroup TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ Shared01.factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-embeds-in-w-group» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factQRUZS5FI42NA : CompletelyRegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factNRZYQBNQK2RM (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factSPKUAOH62IQ3 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factQRUZS5FI42NA (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factVUH6KXIJ5KJS : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ factSPKUAOH62IQ3 Shared01.factJNCWB67SN4MT factFQKAQDVCYZC7 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factZSSIMIHQXUWR : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3CQ4LFQEV3FM)) :=
  propLogicYVBQRYXDBRBZ _ _ _ factVUH6KXIJ5KJS («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h647 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h647
private theorem fact3UIRWSXXAOAZ : TopologyByExample.CompactOpenHomeoGroup (sp3CQ4LFQEV3FM) :=
  have _h646 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h648 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic75U42VJDZFPT _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factFPHELOTEZLCO Shared01.factYGHIXWDPNMXY Shared01.factCF62K4ADZ5CI («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factQFIBO7CEUWQ7 : ¬(TopologyByExample.HomogeneousSpace (sp3CQ4LFQEV3FM)) :=
  have _h651 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h652 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factFPHELOTEZLCO («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDLHV2VH6RARZ : T0Space (sp3CQ4LFQEV3FM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXHRH4IJ4M6QZ Shared01.factTU6RBZIMIH3Y («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factLRL22TLGSYEM : ¬(T1Space (sp3CQ4LFQEV3FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3NO4A3BQTAZ5 : ¬(TopologyByExample.BihomogeneousSpace (sp3CQ4LFQEV3FM)) :=
  propLogicNXLAYIACK4BU _ _ _ factDLHV2VH6RARZ factLRL22TLGSYEM (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp3CQ4LFQEV3FM)))
private theorem factNRAGKOEN5DV6 : ¬(TopologyByExample.SemiregularSpace (sp3CQ4LFQEV3FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4FQI4R6JBNZW : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3CQ4LFQEV3FM)) :=
  propLogicMOXRQAPASZVF _ _ _ factLRL22TLGSYEM factNRAGKOEN5DV6 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (sp3CQ4LFQEV3FM)) (h2 := h2))
private theorem factPWPUXI3EIQP3 : ¬(PreconnectedSpace (sp3CQ4LFQEV3FM)) :=
  have _h666 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h667 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factY44TPLLBPOZS : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ Shared01.factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factVZMHQ7KY6QTK : ¬(DiscreteTopology (sp3CQ4LFQEV3FM)) :=
  propLogicEORSNBC7IGRK _ _ _ factY44TPLLBPOZS («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factXG3MHXLKLERS : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3CQ4LFQEV3FM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factPWPUXI3EIQP3 factVZMHQ7KY6QTK (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3CQ4LFQEV3FM)) (h2 := h2))
private theorem factOGTZ435SUAIW : TopologyByExample.FinitelyManyOrbitsSpace (sp3CQ4LFQEV3FM) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factL2OVGAPPLGFR Shared01.factSZH3P2X2HONA (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factHWWKLGTNTYSD : ¬(TopologyByExample.OpenOrbitsSpace (sp3CQ4LFQEV3FM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUII2SGJ2ZBQP («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factVSQBH5EWVJS5 : TopologyByExample.HomeomorphismFixedPointProperty (sp3CQ4LFQEV3FM) :=
  have _h679 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h680 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factNHK25I5ZVUSG Shared01.factFPHELOTEZLCO Shared01.factNLUTKD456HMZ («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factOQXEQP4HTGVP : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3CQ4LFQEV3FM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRN7RGYRBR2SH («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7RXSCV2YXOHK : ¬(TopologicalSpace.SeparableSpace (sp3CQ4LFQEV3FM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNEW67BSPFFZY : TopologyByExample.CountableDenseHomogeneousSpace (sp3CQ4LFQEV3FM) :=
  propLogicCMPIRBUYC3IY _ _ fact7RXSCV2YXOHK (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3CQ4LFQEV3FM)) (h1 := h1))
private theorem factW63PPCV74UO4 : ¬(CompletelyRegularSpace (sp3CQ4LFQEV3FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factZ7FU2DSBJI5A : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3CQ4LFQEV3FM)) :=
  propLogicHSOW4744KAQM _ _ factW63PPCV74UO4 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3CQ4LFQEV3FM)))
private theorem factWQQ2ACW7GOVS : ¬(T2Space (sp3CQ4LFQEV3FM)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factKIMY6K4XEVXM : CompactSpace (sp3CQ4LFQEV3FM) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZYAIY5AKYIML Shared01.fact4WJLSJXGPYTC («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factDFVM3CI7QRKL : ¬(TopologicalSpace.MetrizableSpace (sp3CQ4LFQEV3FM)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2WKZZL3CNNXZ : ¬(Finite (sp3CQ4LFQEV3FM)) :=
  propLogicEORSNBC7IGRK _ _ _ factFQKAQDVCYZC7 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem factNH7KPIHDA3OR : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared01.factJNCWB67SN4MT factY44TPLLBPOZS (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factM3DE7QZNJN5U : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factNH7KPIHDA3OR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2YMTXO4BB7ZN : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factM3DE7QZNJN5U (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact7G5KHQULP5BU : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factNH7KPIHDA3OR (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factS6FQRX2SPULT : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space :=
  propLogicCMPIRBUYC3IY _ _ Shared01.factER7QJZGDO7KY (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
private theorem fact5PIXLTPCU7LF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space) :=
  propLogicNXLAYIACK4BU _ _ _ Shared01.fact4WJLSJXGPYTC Shared01.factZVCKO4AFFPXF (fun _ _ ↦ «conditional_rule.compact-admits-group-implies-ccc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factGHTAYTMPYPSB : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact5LKO5SUSXEU2 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factGHTAYTMPYPSB (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factVNEYAVCNQRSQ : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogicDPJCKFJ5PK3S _ _ _ _ fact5LKO5SUSXEU2 Shared01.factCYRCHJDVSCFT Shared01.factJNCWB67SN4MT (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factO3RXC6SJKCZ2 : ¬(IndiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factCE5UAIGJQ7HE (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem factYNUVKO4TE2EY : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factVNEYAVCNQRSQ factO3RXC6SJKCZ2 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact63TMKE75MUPF : CompactSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne := inferInstance
private theorem factNNWQJUQAR7B6 : T2Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne := inferInstance
private theorem factOOFMO6R2UKGT : TopologyByExample.HomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne := inferInstance
private theorem fact62MBHKMQRXW2 : ¬(Finite TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_finite
private theorem factNERBD2KL7A7K : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicBJIOELIN6UBV _ _ _ _ _ fact63TMKE75MUPF factNNWQJUQAR7B6 factOOFMO6R2UKGT fact62MBHKMQRXW2 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factGKJIKBXVC6U7 : ¬(TopologyByExample.RigidSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicBTI3WTX5LYSO _ _ factNERBD2KL7A7K (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factZF6EN46LQ3A7 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_torsionHomeomorphismGroup
private theorem factIE6S4EKSMQB3 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicHSOW4744KAQM _ _ factZF6EN46LQ3A7 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factM4U455D7CMYA : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicEORCPFT4ULHM _ _ _ _ _ fact63TMKE75MUPF factNNWQJUQAR7B6 factOOFMO6R2UKGT fact62MBHKMQRXW2 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factCWYJ7T7EU6J2 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicB6XQEAJICZUX _ _ _ fact63TMKE75MUPF factNNWQJUQAR7B6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factXSNVPNX7LFLA : ZeroDimensionalSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne := inferInstance
private theorem factFGCHATHVPDZA : TopologyByExample.OpenOrbitsSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogic2ONNXVYZFURY _ _ factOOFMO6R2UKGT (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factY2TKEPH26UHY : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicILAKSUV5ZV37 _ _ _ factXSNVPNX7LFLA factFGCHATHVPDZA (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factUYGQ5QDBAZH6 : TopologyByExample.BihomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicRKC4E7XHHBN2 _ _ _ _ _ fact63TMKE75MUPF factNNWQJUQAR7B6 factOOFMO6R2UKGT factY2TKEPH26UHY (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-slh-implies-bihomogeneous» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factGRBB6UZGGFF3 : T1Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNNWQJUQAR7B6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factQM5MLT7UYYFK : T0Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGRBB6UZGGFF3 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factBMCJFGUCNV77 : TotallySeparatedSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicILAKSUV5ZV37 _ _ _ factXSNVPNX7LFLA factQM5MLT7UYYFK (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factJMX2N3SKQ4RX : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicILAKSUV5ZV37 _ _ _ factBMCJFGUCNV77 factOOFMO6R2UKGT (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factILSMDEYPS5R3 : ¬(PreconnectedSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_preconnected
private theorem fact62SWLWXZ6XUC : ¬(DiscreteTopology TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicYBXLQPAK6EFF _ _ _ fact63TMKE75MUPF fact62MBHKMQRXW2 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factWO2W2TSQESYG : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicLWJE4IVQAAPA _ _ _ factILSMDEYPS5R3 fact62SWLWXZ6XUC (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) (h2 := h2))
private theorem factM355JL5OT34G : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicOVQ5B3QYRHE2 _ _ factOOFMO6R2UKGT (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factEUMPCMMOCUJJ : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicIKPKEEQQCJIO _ _ _ _ fact63TMKE75MUPF factOOFMO6R2UKGT factILSMDEYPS5R3 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem fact7S2CB7XWWJDY : ¬(∀ S : Set (Set TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
private theorem factNHCXSXMAUE4V : ¬(TopologicalSpace.SeparableSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicBTI3WTX5LYSO _ _ fact7S2CB7XWWJDY (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factUFCIWOKWLMLA : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne :=
  propLogicCMPIRBUYC3IY _ _ factNHCXSXMAUE4V (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) (h1 := h1))
private theorem factGSVGN7ZLFL6A : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicNXLAYIACK4BU _ _ _ fact63TMKE75MUPF fact7S2CB7XWWJDY (fun _ _ ↦ «conditional_rule.compact-admits-group-implies-ccc» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem fact32752LO4N4ZQ : ¬(TopologyByExample.DyadicSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogicBTI3WTX5LYSO _ _ fact7S2CB7XWWJDY (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
private theorem factVRS7K2KKBYJR : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) :=
  propLogic35ABAMOZBBM3 _ _ _ fact63TMKE75MUPF fact32752LO4N4ZQ (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)))
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨factGOYCARJO7WQC, factMECETXTIHLPL, factKHSF6RJBIL34, factN5JK2PFRLX2E, fact5TDVA633UOBR, fact2F6T66SQYDKL, factGHFYLGAEHIHA, factNE7PUE5PAYOX, factO7I5LTEUSGRI, factGGKSIZPEOKGK, fact6YQ2CVJ7FFXC, factTT3YYW5BMNEP, factDIH35IZLCEFG, factKVL3SNBGL46G, factLVGQBSJXU7K4, factUWCTUBNE2TDN, factGCTJROMKMIPN, factJF3DWPSMVNWZ, factGM2SUR5TCZ4G, fact27OEVUT4K334, fact4CPIDOOYWNTW, factSHOD5GNJDRI7, factZH4C6Q566WM7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false factGOYCARJO7WQC) (dec_false factMECETXTIHLPL) (dec_false factKHSF6RJBIL34) (dec_false factN5JK2PFRLX2E) (dec_false fact5TDVA633UOBR) (dec_true fact2F6T66SQYDKL) (dec_false factGHFYLGAEHIHA) (dec_false factNE7PUE5PAYOX) (dec_false factO7I5LTEUSGRI) (dec_false factGGKSIZPEOKGK) (dec_false fact6YQ2CVJ7FFXC) (dec_false factTT3YYW5BMNEP) (dec_true factDIH35IZLCEFG) (dec_false factKVL3SNBGL46G) (dec_false factLVGQBSJXU7K4) (dec_false factUWCTUBNE2TDN) (dec_true factGCTJROMKMIPN) (dec_true factJF3DWPSMVNWZ) (dec_false factGM2SUR5TCZ4G) (dec_false fact27OEVUT4K334) (dec_true fact4CPIDOOYWNTW) (dec_false factSHOD5GNJDRI7) (dec_false factZH4C6Q566WM7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, factYEBQRING7MW7, realises9⟩
-- 01101100000010001110100: sum(three-point-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨factP7R3PHZRBEDV, factUKTPDAUUK7Q7, factMWRQNQDQV4VZ, factCS65BBTTKPGM, factIONKU6P3VSPQ, factRDNECOFDLWL3, factLI2RULANX7DU, fact23C5R4DWS6CJ, factOGZOMJEEWYRJ, factZV3JKAUOVR5G, factTRNLAIKIYU2C, fact5O2DZ2CLDH5R, factCZEUBXKJ5ADF, factBZAC7F4G5URJ, factW3SGHUKIM2H7, factQDKMU4J6CM4F, factTHSMWA7WQUBC, factIDLBEXJJHJ2W, fact3QBKT2FVQWBL, factBVESP5OFPNQ5, factHLU5UIJK2QWN, factTTHEX7SZSPJ3, factXZ4KOL2B6ZCR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  Core.mk_realises 1511478 (dec_false factP7R3PHZRBEDV) (dec_true factUKTPDAUUK7Q7) (dec_true factMWRQNQDQV4VZ) (dec_false factCS65BBTTKPGM) (dec_true factIONKU6P3VSPQ) (dec_true factRDNECOFDLWL3) (dec_false factLI2RULANX7DU) (dec_false fact23C5R4DWS6CJ) (dec_false factOGZOMJEEWYRJ) (dec_false factZV3JKAUOVR5G) (dec_false factTRNLAIKIYU2C) (dec_false fact5O2DZ2CLDH5R) (dec_true factCZEUBXKJ5ADF) (dec_false factBZAC7F4G5URJ) (dec_false factW3SGHUKIM2H7) (dec_false factQDKMU4J6CM4F) (dec_true factTHSMWA7WQUBC) (dec_true factIDLBEXJJHJ2W) (dec_true fact3QBKT2FVQWBL) (dec_false factBVESP5OFPNQ5) (dec_true factHLU5UIJK2QWN) (dec_false factTTHEX7SZSPJ3) (dec_false factXZ4KOL2B6ZCR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511478 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThreePointDiscrete) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, factQFEAH7ANV2KK, realises37⟩
-- 01101111101101111110111: three-point-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness39 : (¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreePointDiscrete) ∧ (T1Space TopologyByExample.ThreePointDiscrete) ∧ (T2Space TopologyByExample.ThreePointDiscrete) ∧ (CompactSpace TopologyByExample.ThreePointDiscrete) ∧ (¬(PreconnectedSpace TopologyByExample.ThreePointDiscrete)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete) ∧ (DiscreteTopology TopologyByExample.ThreePointDiscrete) ∧ (Finite TopologyByExample.ThreePointDiscrete) := ⟨factU6LJ5W4NBRVZ, factV4W4CFVUWXHM, factORW4JCE4BICN, factTMBKODIPO373, factUASYWSYX2TAT, factRYZ3RF3L54AU, factQSQRV6F7FCDL, factYARHOTBOUNAV, factWCRNVERV7H6N, factCA3AFPEGKJRX, fact2LSAG477G2VW, factA4EXYK4LNHWJ, factAFY5EKNV56VH, factNX2NQ7RVH2BT, fact3IC7UME24QNE, factOGAPWDQZOWYG, factQNRP5KRPUAUJ, factM6SN5B7K5D2G, factMBYX262O5IPR, factUMDGNWERUT5Y, fact77B7L6Z6Z3JL, factSDAF2PBZ4M5X, fact4WAQDYPCMDYQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises39 : Core.studyRow (TopologyByExample.ThreePointDiscrete) = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  Core.mk_realises 7859702 (dec_false factU6LJ5W4NBRVZ) (dec_true factV4W4CFVUWXHM) (dec_true factORW4JCE4BICN) (dec_false factTMBKODIPO373) (dec_true factUASYWSYX2TAT) (dec_true factRYZ3RF3L54AU) (dec_true factQSQRV6F7FCDL) (dec_true factYARHOTBOUNAV) (dec_true factWCRNVERV7H6N) (dec_false factCA3AFPEGKJRX) (dec_true fact2LSAG477G2VW) (dec_true factA4EXYK4LNHWJ) (dec_false factAFY5EKNV56VH) (dec_true factNX2NQ7RVH2BT) (dec_true fact3IC7UME24QNE) (dec_true factOGAPWDQZOWYG) (dec_true factQNRP5KRPUAUJ) (dec_true factM6SN5B7K5D2G) (dec_true factMBYX262O5IPR) (dec_false factUMDGNWERUT5Y) (dec_true fact77B7L6Z6Z3JL) (dec_true factSDAF2PBZ4M5X) (dec_true fact4WAQDYPCMDYQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow39 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7859702 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThreePointDiscrete), inferInstance, fact3UMCGYROPJMU, realises39⟩
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨factWSBJWPDV4DEK, fact6752EIK4C65M, factMEJ5WMAJZKAR, fact4JFJ6LKWIRWB, factEXEPZ5O7AGQM, factI3CQYM2GCNFO, fact32YUXLCQPC7I, factSDHG2VTE7FOM, fact75UWAXBS5JTB, factBE6YA3PFWQM3, factEWGNGAM4ULOM, factIPOLYJ6HIXPM, factHC3NGUZYWNCZ, fact6D4O2LP7PDSQ, factX4C5SEGWG7YV, fact5L6IZFUIIQS7, factACWQUHLFSLCB, factEWC7D3ETDVX3, fact5ZGEYMTXWADT, factM4HYHQMDOVPM, factDZJCMOFLIUFO, factHMX6PXLTAGI3, factQ3ACBUYAWUE4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false factWSBJWPDV4DEK) (dec_true fact6752EIK4C65M) (dec_true factMEJ5WMAJZKAR) (dec_true fact4JFJ6LKWIRWB) (dec_true factEXEPZ5O7AGQM) (dec_true factI3CQYM2GCNFO) (dec_false fact32YUXLCQPC7I) (dec_false factSDHG2VTE7FOM) (dec_false fact75UWAXBS5JTB) (dec_false factBE6YA3PFWQM3) (dec_false factEWGNGAM4ULOM) (dec_false factIPOLYJ6HIXPM) (dec_true factHC3NGUZYWNCZ) (dec_false fact6D4O2LP7PDSQ) (dec_false factX4C5SEGWG7YV) (dec_false fact5L6IZFUIIQS7) (dec_true factACWQUHLFSLCB) (dec_true factEWC7D3ETDVX3) (dec_true fact5ZGEYMTXWADT) (dec_false factM4HYHQMDOVPM) (dec_true factDZJCMOFLIUFO) (dec_false factHMX6PXLTAGI3) (dec_false factQ3ACBUYAWUE4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, factBUUYX5GRSK6S, realises44⟩
-- 11111100000010001111100: rigid-dendrite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (TopologyByExample.RigidSpace TopologyByExample.RigidDendrite) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RigidDendrite) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RigidDendrite)) ∧ (T1Space TopologyByExample.RigidDendrite) ∧ (T2Space TopologyByExample.RigidDendrite) ∧ (CompactSpace TopologyByExample.RigidDendrite) ∧ (PreconnectedSpace TopologyByExample.RigidDendrite) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite) ∧ (¬(DiscreteTopology TopologyByExample.RigidDendrite)) ∧ (¬(Finite TopologyByExample.RigidDendrite)) := ⟨Shared01.factFDPGZ3E24H55, Shared01.factMAVZJS7AY3QH, Shared01.factAQ7LD2JMBBD4, Shared01.factPHJ3POTOXQDZ, Shared01.factNK5X2I7OBCKB, Shared01.factYZHUYVP3R4CV, factBJXPWUP5ICTL, fact3TRYZNQGSJ3Z, factER447LQVJWSK, factPYP5KU7HH55M, Shared01.factHP2HSHM6QWXE, Shared01.factVXCSWHPJNGPV, Shared01.fact2B6SZR7KNOQT, Shared01.factKGFNC57YATKV, Shared01.factKWMVFUOKVHNZ, factOKZO7AQEPLQW, Shared01.factZOR4BNRAW66J, Shared01.factMKBUQYRUGJAX, Shared01.factJ3UC2RHH7UXC, Shared01.fact23SI44P6WRE5, Shared01.factBNF5MKGZRWIZ, Shared01.factTVPPVCXOZJQN, Shared01.factAXQSEXQ7OBXG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow (TopologyByExample.RigidDendrite) = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  Core.mk_realises 2035775 (dec_true Shared01.factFDPGZ3E24H55) (dec_true Shared01.factMAVZJS7AY3QH) (dec_true Shared01.factAQ7LD2JMBBD4) (dec_true Shared01.factPHJ3POTOXQDZ) (dec_true Shared01.factNK5X2I7OBCKB) (dec_true Shared01.factYZHUYVP3R4CV) (dec_false factBJXPWUP5ICTL) (dec_false fact3TRYZNQGSJ3Z) (dec_false factER447LQVJWSK) (dec_false factPYP5KU7HH55M) (dec_false Shared01.factHP2HSHM6QWXE) (dec_false Shared01.factVXCSWHPJNGPV) (dec_true Shared01.fact2B6SZR7KNOQT) (dec_false Shared01.factKGFNC57YATKV) (dec_false Shared01.factKWMVFUOKVHNZ) (dec_false factOKZO7AQEPLQW) (dec_true Shared01.factZOR4BNRAW66J) (dec_true Shared01.factMKBUQYRUGJAX) (dec_true Shared01.factJ3UC2RHH7UXC) (dec_true Shared01.fact23SI44P6WRE5) (dec_true Shared01.factBNF5MKGZRWIZ) (dec_false Shared01.factTVPPVCXOZJQN) (dec_false Shared01.factAXQSEXQ7OBXG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2035775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite), inferInstance, Shared01.factID4V6FQ3TMB4, realises53⟩
-- 01101100001010000010001: sum(sierpinski-cube, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.SierpinskiCube) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.SierpinskiCube) ⊕ (Bool))) := ⟨factDVUAHY3KEPWF, fact2LLI3VTJ7P5H, factEOHQ6XVLHYCF, factPDN23FPZZUJB, factPARYSOTU5VAE, factFFZ3V6PHNW43, factG22ZO2GYQA6N, fact2E7TVF7DQIKX, factVMW6XFUCCHQM, fact2TGYQ3OJ35PJ, fact3D3D5E7IUGV4, factHG7JBTSCHW3K, factJNMSBXLIWXLR, factI4Y5HKAKA5OA, fact7CA65FOL3RI7, factXWVEYA77UACR, factQNNBPFLQHMZH, factBN2USI7D75YA, fact7NJZVY366RIQ, factGSAVWOKKSLOW, factEKKVOOYXBG33, factZCH7EOGCMRJ3, factOHBX45O7H3OG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow ((TopologyByExample.SierpinskiCube) ⊕ (Bool)) = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  Core.mk_realises 4461622 (dec_false factDVUAHY3KEPWF) (dec_true fact2LLI3VTJ7P5H) (dec_true factEOHQ6XVLHYCF) (dec_false factPDN23FPZZUJB) (dec_true factPARYSOTU5VAE) (dec_true factFFZ3V6PHNW43) (dec_false factG22ZO2GYQA6N) (dec_false fact2E7TVF7DQIKX) (dec_false factVMW6XFUCCHQM) (dec_false fact2TGYQ3OJ35PJ) (dec_true fact3D3D5E7IUGV4) (dec_false factHG7JBTSCHW3K) (dec_true factJNMSBXLIWXLR) (dec_false factI4Y5HKAKA5OA) (dec_false fact7CA65FOL3RI7) (dec_false factXWVEYA77UACR) (dec_false factQNNBPFLQHMZH) (dec_false factBN2USI7D75YA) (dec_true fact7NJZVY366RIQ) (dec_false factGSAVWOKKSLOW) (dec_false factEKKVOOYXBG33) (dec_false factZCH7EOGCMRJ3) (dec_true factOHBX45O7H3OG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461622 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SierpinskiCube) ⊕ (Bool)), inferInstance, factOXUF6MPLRA77, realises66⟩
-- 00000100000000101110000: product(closed-ordinal-c-plus, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness125 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)))) := ⟨factNAJTEFRZSDOK, fact2RPHN5QAP5VT, factBAGRWBOCNOPV, factP6KYOLBPGNRI, factTKH2OQDCWAIU, factR4I6PH4WLLA7, fact5LIUZZKL4W5H, factVS2SWC2TXD3S, fact7E4PORIXRDFQ, factEDQKU7GUMCKA, factRROAQNT3LIBH, factMFKPNDJXGQQR, factKMDK3F5PHBJR, factAC4ZEDNZ5DLJ, factF5YYHAPKCVDP, factVUEO3YTGGKGB, factVW7ALU6SODE3, factGJ5V7C4K64KF, factPITJAABTUISI, fact7VCVRLIMH4S2, factM5HHM3USJVJB, fact64RCVIRONZJO, factVZPNZKTOIIFM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises125 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)) = (fun i ↦ (475168 : Nat).testBit i.val) :=
  Core.mk_realises 475168 (dec_false factNAJTEFRZSDOK) (dec_false fact2RPHN5QAP5VT) (dec_false factBAGRWBOCNOPV) (dec_false factP6KYOLBPGNRI) (dec_false factTKH2OQDCWAIU) (dec_true factR4I6PH4WLLA7) (dec_false fact5LIUZZKL4W5H) (dec_false factVS2SWC2TXD3S) (dec_false fact7E4PORIXRDFQ) (dec_false factEDQKU7GUMCKA) (dec_false factRROAQNT3LIBH) (dec_false factMFKPNDJXGQQR) (dec_false factKMDK3F5PHBJR) (dec_false factAC4ZEDNZ5DLJ) (dec_true factF5YYHAPKCVDP) (dec_false factVUEO3YTGGKGB) (dec_true factVW7ALU6SODE3) (dec_true factGJ5V7C4K64KF) (dec_true factPITJAABTUISI) (dec_false fact7VCVRLIMH4S2) (dec_false factM5HHM3USJVJB) (dec_false fact64RCVIRONZJO) (dec_false factVZPNZKTOIIFM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (475168 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (Bool)), inferInstance, fact7ADQCLRMMUPZ, realises125⟩
-- 00000100000010100010000: sum(four-point-crown, closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨factUWXRJZF6QLYJ, fact4EQOWPYKKQSB, factRUNDJQOXXKFH, factVF4XUFP4YQRF, fact6L4XPCRRSZOY, fact6BBFROOPPL3N, factTXL6TENJVTRR, factMHLHITOZKQIC, factJDO54KRHMZ2P, factEYHZ2ICDXOK7, factQNFC7RJ5CHM6, factALK3IUFV2WU5, factIE3IG77OUIWJ, fact4GQCF36UDXZS, factEN3ZW3XF6THM, factWGS2B64AIUIF, factOLCYYZY6YV5H, factVHB6NCIVI25E, factA4RIBKJXCTHO, factRGGBCGOY7UHW, factFHLWGWME3TBY, factND6645KKCLBF, factLNU76T6TECTT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (282656 : Nat).testBit i.val) :=
  Core.mk_realises 282656 (dec_false factUWXRJZF6QLYJ) (dec_false fact4EQOWPYKKQSB) (dec_false factRUNDJQOXXKFH) (dec_false factVF4XUFP4YQRF) (dec_false fact6L4XPCRRSZOY) (dec_true fact6BBFROOPPL3N) (dec_false factTXL6TENJVTRR) (dec_false factMHLHITOZKQIC) (dec_false factJDO54KRHMZ2P) (dec_false factEYHZ2ICDXOK7) (dec_false factQNFC7RJ5CHM6) (dec_false factALK3IUFV2WU5) (dec_true factIE3IG77OUIWJ) (dec_false fact4GQCF36UDXZS) (dec_true factEN3ZW3XF6THM) (dec_false factWGS2B64AIUIF) (dec_false factOLCYYZY6YV5H) (dec_false factVHB6NCIVI25E) (dec_true factA4RIBKJXCTHO) (dec_false factRGGBCGOY7UHW) (dec_false factFHLWGWME3TBY) (dec_false factND6645KKCLBF) (dec_false factLNU76T6TECTT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (282656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, fact5SPYNCE5NLEB, realises131⟩
-- 00000100000010100011000: open-extension(closed-ordinal-c-plus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness132 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)))) := ⟨factXDVHVVMLOLIF, factJEGGW2MX4S5U, factBH3HXB7HV3DW, factZI7MLYOY7E6A, factN3B7V57TLVQP, factYYSFMM3PFIYK, fact56E5YIPUEGEV, factRPTHJT4V4DFS, factIROIBJZNMEVK, fact7DG3CXLMKLGG, fact3DAPEGPVIEAK, factRXFYU3AWM5NA, factSFRV3MPER2WU, factTTCQFJLPLXPJ, factHXN6XDYC464W, factW6Y24B5C6QVF, factOUW7RKLEEWGW, factLX5TKU5KQIRK, factAZDEF7WD2DRU, factUZBUMKQO7KYE, factUIUZTY77R4N6, fact2DNAI5LHV7S3, fact7UTRW7D7TB4A⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises132 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)) = (fun i ↦ (806944 : Nat).testBit i.val) :=
  Core.mk_realises 806944 (dec_false factXDVHVVMLOLIF) (dec_false factJEGGW2MX4S5U) (dec_false factBH3HXB7HV3DW) (dec_false factZI7MLYOY7E6A) (dec_false factN3B7V57TLVQP) (dec_true factYYSFMM3PFIYK) (dec_false fact56E5YIPUEGEV) (dec_false factRPTHJT4V4DFS) (dec_false factIROIBJZNMEVK) (dec_false fact7DG3CXLMKLGG) (dec_false fact3DAPEGPVIEAK) (dec_false factRXFYU3AWM5NA) (dec_true factSFRV3MPER2WU) (dec_false factTTCQFJLPLXPJ) (dec_true factHXN6XDYC464W) (dec_false factW6Y24B5C6QVF) (dec_false factOUW7RKLEEWGW) (dec_false factLX5TKU5KQIRK) (dec_true factAZDEF7WD2DRU) (dec_true factUZBUMKQO7KYE) (dec_false factUIUZTY77R4N6) (dec_false fact2DNAI5LHV7S3) (dec_false fact7UTRW7D7TB4A)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow132 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (806944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ClosedOrdinalCPlus.Space)), inferInstance, factOIT2NOBV6WQT, realises132⟩
-- 00000100001000000000000: sum(four-point-crown, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) := ⟨factB7S537AEF6XQ, factVWVGDVE4OBL6, factT5I4RSZPSAHZ, factU3LSP7GRON6W, factCG33HO2FLA5L, factLOXXU35OYOLO, factAJFSF54ER7XF, factALIUWQLMRB6Q, fact5TCWLKDOJFUX, factMFXUWEVWKDTC, factOFMW5II5AU46, factFLGOGHTDRSRF, factBRPQUJPWX3PN, factOQZYH7VQJ3OJ, factAC7IPM2F3PYG, fact655LWWXSXKHJ, fact7BQ2YOLYOTNE, fact3RXBOLBDZ6LD, factKNEXMAE5MLMT, factACQKL5NYBXPN, factYQOL6BWZH5DF, factINUULSVGZEOI, factD6JWOLGH5IHU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ)) = (fun i ↦ (1056 : Nat).testBit i.val) :=
  Core.mk_realises 1056 (dec_false factB7S537AEF6XQ) (dec_false factVWVGDVE4OBL6) (dec_false factT5I4RSZPSAHZ) (dec_false factU3LSP7GRON6W) (dec_false factCG33HO2FLA5L) (dec_true factLOXXU35OYOLO) (dec_false factAJFSF54ER7XF) (dec_false factALIUWQLMRB6Q) (dec_false fact5TCWLKDOJFUX) (dec_false factMFXUWEVWKDTC) (dec_true factOFMW5II5AU46) (dec_false factFLGOGHTDRSRF) (dec_false factBRPQUJPWX3PN) (dec_false factOQZYH7VQJ3OJ) (dec_false factAC7IPM2F3PYG) (dec_false fact655LWWXSXKHJ) (dec_false fact7BQ2YOLYOTNE) (dec_false fact3RXBOLBDZ6LD) (dec_false factKNEXMAE5MLMT) (dec_false factACQKL5NYBXPN) (dec_false factYQOL6BWZH5DF) (dec_false factINUULSVGZEOI) (dec_false factD6JWOLGH5IHU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ)), inferInstance, fact36YYZE6W6MKA, realises136⟩
-- 00000100001010100010000: sum(four-point-crown, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)))) := ⟨factADSQ3CFP56ZK, factMMB764AMWWOA, factBZGN2V7K7E35, fact2R5GVFQHYY3H, factZSSIMIHQXUWR, fact3UIRWSXXAOAZ, factQFIBO7CEUWQ7, fact3NO4A3BQTAZ5, fact4FQI4R6JBNZW, factXG3MHXLKLERS, factOGTZ435SUAIW, factHWWKLGTNTYSD, factVSQBH5EWVJS5, factOQXEQP4HTGVP, factNEW67BSPFFZY, factZ7FU2DSBJI5A, factLRL22TLGSYEM, factWQQ2ACW7GOVS, factKIMY6K4XEVXM, factPWPUXI3EIQP3, factDFVM3CI7QRKL, factVZMHQ7KY6QTK, fact2WKZZL3CNNXZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (283680 : Nat).testBit i.val) :=
  Core.mk_realises 283680 (dec_false factADSQ3CFP56ZK) (dec_false factMMB764AMWWOA) (dec_false factBZGN2V7K7E35) (dec_false fact2R5GVFQHYY3H) (dec_false factZSSIMIHQXUWR) (dec_true fact3UIRWSXXAOAZ) (dec_false factQFIBO7CEUWQ7) (dec_false fact3NO4A3BQTAZ5) (dec_false fact4FQI4R6JBNZW) (dec_false factXG3MHXLKLERS) (dec_true factOGTZ435SUAIW) (dec_false factHWWKLGTNTYSD) (dec_true factVSQBH5EWVJS5) (dec_false factOQXEQP4HTGVP) (dec_true factNEW67BSPFFZY) (dec_false factZ7FU2DSBJI5A) (dec_false factLRL22TLGSYEM) (dec_false factWQQ2ACW7GOVS) (dec_true factKIMY6K4XEVXM) (dec_false factPWPUXI3EIQP3) (dec_false factDFVM3CI7QRKL) (dec_false factVZMHQ7KY6QTK) (dec_false fact2WKZZL3CNNXZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (283680 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.FortTwoToC.Space)), inferInstance, factDLHV2VH6RARZ, realises149⟩
-- 00000100001010101110000: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness154 : (¬(TopologyByExample.RigidSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FortTwoToC.Space)) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(DiscreteTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) := ⟨factD3EJH3UCDTMI, factKM2SIBZ3R2ZI, factH3MYETP5T4XP, factX2S4PLFPWB6H, factVUH6KXIJ5KJS, Shared01.factCF62K4ADZ5CI, factNH7KPIHDA3OR, factM3DE7QZNJN5U, fact2YMTXO4BB7ZN, fact7G5KHQULP5BU, Shared01.factSZH3P2X2HONA, Shared01.factUII2SGJ2ZBQP, Shared01.factNLUTKD456HMZ, Shared01.factRN7RGYRBR2SH, factS6FQRX2SPULT, fact5PIXLTPCU7LF, Shared01.factFQRKGSYNHZJO, Shared01.factCYRCHJDVSCFT, Shared01.fact4WJLSJXGPYTC, factYNUVKO4TE2EY, Shared01.factPR5S4H7ZNX2D, factY44TPLLBPOZS, factFQKAQDVCYZC7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises154 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (480288 : Nat).testBit i.val) :=
  Core.mk_realises 480288 (dec_false factD3EJH3UCDTMI) (dec_false factKM2SIBZ3R2ZI) (dec_false factH3MYETP5T4XP) (dec_false factX2S4PLFPWB6H) (dec_false factVUH6KXIJ5KJS) (dec_true Shared01.factCF62K4ADZ5CI) (dec_false factNH7KPIHDA3OR) (dec_false factM3DE7QZNJN5U) (dec_false fact2YMTXO4BB7ZN) (dec_false fact7G5KHQULP5BU) (dec_true Shared01.factSZH3P2X2HONA) (dec_false Shared01.factUII2SGJ2ZBQP) (dec_true Shared01.factNLUTKD456HMZ) (dec_false Shared01.factRN7RGYRBR2SH) (dec_true factS6FQRX2SPULT) (dec_false fact5PIXLTPCU7LF) (dec_true Shared01.factFQRKGSYNHZJO) (dec_true Shared01.factCYRCHJDVSCFT) (dec_true Shared01.fact4WJLSJXGPYTC) (dec_false factYNUVKO4TE2EY) (dec_false Shared01.factPR5S4H7ZNX2D) (dec_false factY44TPLLBPOZS) (dec_false factFQKAQDVCYZC7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow154 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (480288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, Shared01.factTU6RBZIMIH3Y, realises154⟩
-- 00000111101101101110000: homogeneous-cellularity-aleph-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness204 : (¬(TopologyByExample.RigidSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (T1Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (T2Space TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (CompactSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) ∧ (¬(PreconnectedSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(DiscreteTopology TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) ∧ (¬(Finite TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne)) := ⟨factGKJIKBXVC6U7, factIE6S4EKSMQB3, factM4U455D7CMYA, factNERBD2KL7A7K, factZF6EN46LQ3A7, factCWYJ7T7EU6J2, factOOFMO6R2UKGT, factUYGQ5QDBAZH6, factJMX2N3SKQ4RX, factWO2W2TSQESYG, factM355JL5OT34G, factFGCHATHVPDZA, factEUMPCMMOCUJJ, factY2TKEPH26UHY, factUFCIWOKWLMLA, factGSVGN7ZLFL6A, factGRBB6UZGGFF3, factNNWQJUQAR7B6, fact63TMKE75MUPF, factILSMDEYPS5R3, factVRS7K2KKBYJR, fact62SWLWXZ6XUC, fact62MBHKMQRXW2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises204 : Core.studyRow (TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne) = (fun i ↦ (486880 : Nat).testBit i.val) :=
  Core.mk_realises 486880 (dec_false factGKJIKBXVC6U7) (dec_false factIE6S4EKSMQB3) (dec_false factM4U455D7CMYA) (dec_false factNERBD2KL7A7K) (dec_false factZF6EN46LQ3A7) (dec_true factCWYJ7T7EU6J2) (dec_true factOOFMO6R2UKGT) (dec_true factUYGQ5QDBAZH6) (dec_true factJMX2N3SKQ4RX) (dec_false factWO2W2TSQESYG) (dec_true factM355JL5OT34G) (dec_true factFGCHATHVPDZA) (dec_false factEUMPCMMOCUJJ) (dec_true factY2TKEPH26UHY) (dec_true factUFCIWOKWLMLA) (dec_false factGSVGN7ZLFL6A) (dec_true factGRBB6UZGGFF3) (dec_true factNNWQJUQAR7B6) (dec_true fact63TMKE75MUPF) (dec_false factILSMDEYPS5R3) (dec_false factVRS7K2KKBYJR) (dec_false fact62SWLWXZ6XUC) (dec_false fact62MBHKMQRXW2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow204 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne), inferInstance, factQM5MLT7UYYFK, realises204⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
