/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
import TopologyByExample.Spaces.CountableCofinalityTopology
public import TopologyByExample.Spaces.CountableUltrafilterGroup
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.BridgeClassical
import TopologyByExample.Theorems.BridgeTreeHomeoFixed
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClopenExamples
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
import TopologyByExample.Theorems.CpDefinitions
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FreeTopologicalGroups
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
import TopologyByExample.Theorems.MediumCluster7MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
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
import TopologyByExample.Theorems.UniqueSequentialLimits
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
private noncomputable abbrev spYXZBPX7ICHIR := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev spJXNPEBKCE3F4 := (TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev spQTSO47OIFHWZ := TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)
private noncomputable abbrev spAUMBOLC4UPU5 := TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
private noncomputable abbrev spZDVIDUK2ME4L := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev spGJQGBEJUVKVB := TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)
private noncomputable abbrev spWI3E7YQQYO3K := (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)
private noncomputable abbrev sp73W25KI6PJHM := TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite
private noncomputable abbrev spP7D75XENPS2U := (Bool) ⊕ (Topology.WithUpper ℕ)
private noncomputable abbrev spFJJS6RZB6UM6 := (ℕ) ⊕ (Topology.WithUpper ℕ)
private theorem factD6VS4KLUUTHM : ¬(TopologyByExample.RigidSpace (spWI3E7YQQYO3K)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factUTSKXFQES4JM : ¬(TopologyByExample.FiniteHomeomorphismGroup (spWI3E7YQQYO3K)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem fact5JVU7V3LN2AC : ¬(TopologyByExample.CountableHomeomorphismGroup (spWI3E7YQQYO3K)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factWAYEWVP7MH7S : ¬(TopologyByExample.AbelianHomeomorphismGroup (spWI3E7YQQYO3K)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factF6FYI5SEK4F5 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spWI3E7YQQYO3K)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factSPFYPMAGQ4JE : TopologyByExample.FiniteHomeomorphismGroup (sp73W25KI6PJHM) := TopologyByExample.HomeoGroups.twoRigidDendrites_finiteHomeo
private theorem factMZ4VCYOU4GIB : TopologyByExample.CompactOpenHomeoGroup (sp73W25KI6PJHM) :=
  propLogicOVQ5B3QYRHE2 _ _ factSPFYPMAGQ4JE (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (sp73W25KI6PJHM)))
private theorem factRHFXDT2UNJ3I : ¬(Subsingleton TopologyByExample.RigidDendrite) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factTVPPVCXOZJQN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
private theorem factMHQJOWJFUAW4 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RigidDendrite) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ Shared00.fact23SI44P6WRE5 Shared00.factZOR4BNRAW66J factRHFXDT2UNJ3I (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RigidDendrite)))
private theorem factJL5EURG3HKXH : ¬(TopologyByExample.HasIsolatedPoint (sp73W25KI6PJHM)) :=
  propLogicUJMSL3HGKMLX _ _ factMHQJOWJFUAW4 factMHQJOWJFUAW4 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h21 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionODMVXS4WBZOV : Nonempty (sp73W25KI6PJHM) := by
  have h22 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  let : Nonempty TopologyByExample.RigidDendrite := h22
  have h20 : Nonempty (sp73W25KI6PJHM) := inferInstance
  exact h20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h25 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h25
  have h24 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h25
    exact (inferInstance))
  exact h24
private theorem factJKKZCV7CAGVP : TopologyByExample.CompactOpenHomeoGroup (spWI3E7YQQYO3K) :=
  have _h23 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  have _h26 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.factRSWT63ZE73VV factMZ4VCYOU4GIB Shared00.fact7CFA3XEKTBXX factJL5EURG3HKXH («conditional_rule.sum-nd-compact-open» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factOIYSSWCMXD3X : ¬(TotallyDisconnectedSpace (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factM4PZJ2ZUL7AE («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factEH3KTTPDM77I : ¬(TopologyByExample.HomogeneousSpace (spWI3E7YQQYO3K)) :=
  have _h31 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  have _h32 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicYKPW44Q5KJOU _ _ _ _ _ factOIYSSWCMXD3X Shared00.factUVHLNSEAZAAW («conditional_rule.sum-mismatch-not-homogeneous» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factQ6MFCWGPAL5P : ¬(TopologyByExample.BihomogeneousSpace (spWI3E7YQQYO3K)) :=
  propLogicHSOW4744KAQM _ _ factEH3KTTPDM77I (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spWI3E7YQQYO3K)))
private theorem fact6JXD44QINTTC : ¬(PreconnectedSpace (spWI3E7YQQYO3K)) :=
  have _h38 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  have _h39 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factPGSCVOOS7VWG : ¬(TotallySeparatedSpace (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factLPZVFEOALC4Y : ¬(TotallySeparatedSpace (spWI3E7YQQYO3K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPGSCVOOS7VWG («conditional_rule.sum-totally-separated» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factCENPDEGMK5SA : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spWI3E7YQQYO3K)) :=
  propLogicYFONIEFLNX4A _ _ _ fact6JXD44QINTTC factLPZVFEOALC4Y (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spWI3E7YQQYO3K)) (h2 := h2))
private theorem factUUYRVYLZDV6U : ¬(DiscreteTopology (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factLBFUHC4ICSYN : ¬(DiscreteTopology (spWI3E7YQQYO3K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factUUYRVYLZDV6U («conditional_rule.sum-discrete» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factMREMUTAXGKO5 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spWI3E7YQQYO3K)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact6JXD44QINTTC factLBFUHC4ICSYN (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spWI3E7YQQYO3K)) (h2 := h2))
private theorem factFZDBJHSPQAFU : TopologyByExample.CountableHomeomorphismGroup (sp73W25KI6PJHM) :=
  propLogicOVQ5B3QYRHE2 _ _ factSPFYPMAGQ4JE (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (sp73W25KI6PJHM)))
private theorem factW7S2JA2EL5UI : ¬(Countable (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factEEO7UPNIHAN2 («conditional_rule.sum-countable» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factB23NG4QE56KD : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp73W25KI6PJHM)) :=
  propLogicHXGCY2TARWSJ _ _ _ factFZDBJHSPQAFU factW7S2JA2EL5UI (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (sp73W25KI6PJHM)))
private theorem fact7FZUIQ7UR6H5 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spWI3E7YQQYO3K)) :=
  have _h59 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  have _h60 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.factRSWT63ZE73VV factJL5EURG3HKXH factB23NG4QE56KD («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factVSEI77K4JRKM : ¬(TopologyByExample.OpenOrbitsSpace (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factFI7PJJ6OUV6P : ¬(TopologyByExample.OpenOrbitsSpace (spWI3E7YQQYO3K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factVSEI77K4JRKM («conditional_rule.sum-open-orbits» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem fact5CEJLQMX5ZZR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp73W25KI6PJHM)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_hfpp
private theorem fact5J4BPTVSZWVO : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spWI3E7YQQYO3K)) :=
  propLogic6XSIBGJM5SVG _ _ _ fact5CEJLQMX5ZZR Shared00.factGFKFR5NLJZ3A («conditional_rule.sum-hfpp-reflects» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factO6HNSU2G7LKO : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factHR2PZFTJJIZM : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spWI3E7YQQYO3K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factO6HNSU2G7LKO («conditional_rule.sum-strongly-locally-homogeneous» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factLT5G5T75NDS3 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp73W25KI6PJHM)) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared00.factSUC74I3AR5ZB factVSEI77K4JRKM (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp73W25KI6PJHM)))
private theorem factIOLSSAGJ7ROS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spWI3E7YQQYO3K)) :=
  propLogicUB7C3OOHYYQS _ _ _ _ _ _ _ _ _ _ Shared00.factOWAGXQLRBYW5 Shared00.factDA5EWWZ2Q4L7 factJL5EURG3HKXH Shared00.factRSWT63ZE73VV factLT5G5T75NDS3 («conditional_rule.sum-crowded-discrete-symmetry» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factYW3NI74ITVZK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spWI3E7YQQYO3K)) :=
  propLogicHSOW4744KAQM _ _ factQ6MFCWGPAL5P (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spWI3E7YQQYO3K)))
private theorem factZ2MZBA75QGIC : T1Space (spWI3E7YQQYO3K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factA7O262FVSGHC Shared00.factJLP57V5TYRIU («conditional_rule.sum-t1» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factECSNRWDXASN5 : T2Space (spWI3E7YQQYO3K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWHHTYFLZWBOH Shared00.factSKNEE3JBF5W7 («conditional_rule.sum-t2» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factCVHHS45CVDIR : ¬(CompactSpace (spWI3E7YQQYO3K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem fact2HEUZX4FMCCW : TopologicalSpace.MetrizableSpace (spWI3E7YQQYO3K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJHXSLHNNIFEL Shared00.fact3PQJRGBLGRZY («conditional_rule.sum-metrizable» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factQFOOZI4QFIRG : ¬(Finite (spWI3E7YQQYO3K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factAN7NXBBBEETZ : T0Space (spWI3E7YQQYO3K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7GFDSKSVWJPT Shared00.fact653MRF5ZY6ZJ («conditional_rule.sum-t0» (X := (sp73W25KI6PJHM)) (Y := (ℕ)))
private theorem factBDIO5CAMVCXU : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ Shared00.factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem factECCDRE7LBHV6 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic35ABAMOZBBM3 _ _ _ Shared00.factRSWT63ZE73VV Shared00.fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
private theorem factIWUWUFMEXRVS : ¬(TopologyByExample.RigidSpace (sp73W25KI6PJHM)) := TopologyByExample.HomeoGroups.twoRigidDendrites_not_rigid
private theorem fact3A5ZGO5XVEYK : TopologyByExample.AbelianHomeomorphismGroup (sp73W25KI6PJHM) := TopologyByExample.HomeoGroups.twoRigidDendrites_abelian
private theorem factVBU3H7EAKRD2 : TopologyByExample.TorsionHomeomorphismGroup (sp73W25KI6PJHM) :=
  propLogic2ONNXVYZFURY _ _ factSPFYPMAGQ4JE (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (sp73W25KI6PJHM)))
private theorem fact4WC4NRVBDCLR : ¬(TopologyByExample.HomogeneousSpace (sp73W25KI6PJHM)) :=
  propLogicHSOW4744KAQM _ _ factVSEI77K4JRKM (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (sp73W25KI6PJHM)))
private theorem factBWNZ7PMVKQM3 : ¬(TopologyByExample.BihomogeneousSpace (sp73W25KI6PJHM)) :=
  propLogicHSOW4744KAQM _ _ fact4WC4NRVBDCLR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp73W25KI6PJHM)))
private theorem factS2ZAWSDWOUAV : ¬(PreconnectedSpace (sp73W25KI6PJHM)) :=
  have _h102 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h103 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factPALV72EPYTSU : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp73W25KI6PJHM)) :=
  propLogicYFONIEFLNX4A _ _ _ factS2ZAWSDWOUAV factPGSCVOOS7VWG (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp73W25KI6PJHM)) (h2 := h2))
private theorem factLEALS2CQ3QLU : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp73W25KI6PJHM)) :=
  propLogicLWJE4IVQAAPA _ _ _ factS2ZAWSDWOUAV factUUYRVYLZDV6U (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp73W25KI6PJHM)) (h2 := h2))
private theorem factDSALTSWBQUN2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp73W25KI6PJHM)) :=
  propLogicHSOW4744KAQM _ _ factBWNZ7PMVKQM3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp73W25KI6PJHM)))
private theorem factEIBHFQMH3ASB : ¬(Finite (sp73W25KI6PJHM)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factAXQSEXQ7OBXG («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factPGMNYHHPNSNB : ¬(TopologyByExample.RigidSpace (spAUMBOLC4UPU5)) :=
  propLogic65OWCPMFE6TS _ _ factIWUWUFMEXRVS («conditional_rule.open-extension-rigid» (X := (sp73W25KI6PJHM)))
private theorem factOHWFCG6KM7H2 : TopologyByExample.FiniteHomeomorphismGroup (spAUMBOLC4UPU5) :=
  propLogicKYWSBY647C7G _ _ factSPFYPMAGQ4JE («conditional_rule.open-extension-finite-homeo» (X := (sp73W25KI6PJHM)))
private theorem factYB6CET7S6PS4 : TopologyByExample.CountableHomeomorphismGroup (spAUMBOLC4UPU5) :=
  propLogicKYWSBY647C7G _ _ factFZDBJHSPQAFU («conditional_rule.open-extension-countable-homeo» (X := (sp73W25KI6PJHM)))
private theorem factGECVQPKT2IM2 : TopologyByExample.AbelianHomeomorphismGroup (spAUMBOLC4UPU5) :=
  propLogicKYWSBY647C7G _ _ fact3A5ZGO5XVEYK («conditional_rule.open-extension-abelian-homeo» (X := (sp73W25KI6PJHM)))
private theorem fact3ZMWO5NIPSUJ : TopologyByExample.TorsionHomeomorphismGroup (spAUMBOLC4UPU5) :=
  propLogicKYWSBY647C7G _ _ factVBU3H7EAKRD2 («conditional_rule.open-extension-torsion-homeo» (X := (sp73W25KI6PJHM)))
private theorem fact3U27KKSN5UBS : TopologyByExample.CompactOpenHomeoGroup (spAUMBOLC4UPU5) :=
  propLogicKYWSBY647C7G _ _ factMZ4VCYOU4GIB («conditional_rule.open-extension-compact-open-homeo-group» (X := (sp73W25KI6PJHM)))
private theorem factPUURN6RZSN3E : ¬(TopologyByExample.HomogeneousSpace (spAUMBOLC4UPU5)) :=
  have _h125 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp73W25KI6PJHM)))
private theorem fact7JJM3HVNX4DC : T0Space (spAUMBOLC4UPU5) :=
  propLogicKYWSBY647C7G _ _ Shared00.fact7GFDSKSVWJPT («conditional_rule.open-extension-t0» (X := (sp73W25KI6PJHM)))
private theorem fact2WDAY3HTROUP : ¬(T1Space (spAUMBOLC4UPU5)) :=
  have _h131 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (sp73W25KI6PJHM)))
private theorem fact3U7G4X3KEIAT : ¬(TopologyByExample.BihomogeneousSpace (spAUMBOLC4UPU5)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7JJM3HVNX4DC fact2WDAY3HTROUP (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spAUMBOLC4UPU5)))
private theorem factBTIN6FEXZLHX : ¬(T2Space (spAUMBOLC4UPU5)) :=
  have _h136 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (sp73W25KI6PJHM)))
private theorem fact3FC4VAVWPXB5 : ¬(PreirreducibleSpace (sp73W25KI6PJHM)) :=
  have _h140 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  have _h141 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (TopologyByExample.RigidDendrite)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factD44OT3PY4ZNR : ¬(PreirreducibleSpace (spAUMBOLC4UPU5)) :=
  propLogic65OWCPMFE6TS _ _ fact3FC4VAVWPXB5 («conditional_rule.open-extension-hyperconnected» (X := (sp73W25KI6PJHM)))
private theorem factA4CSYKWZK57D : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spAUMBOLC4UPU5)) :=
  propLogicMOXRQAPASZVF _ _ _ factBTIN6FEXZLHX factD44OT3PY4ZNR (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spAUMBOLC4UPU5)) (h2 := h2))
private theorem factRKELW6RQ7MZP : ¬(TopologyByExample.UniquelyHomogeneousSpace (spAUMBOLC4UPU5)) :=
  propLogicBTI3WTX5LYSO _ _ factPUURN6RZSN3E (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spAUMBOLC4UPU5)))
private theorem factII4ZSPRCFNV5 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spAUMBOLC4UPU5)) :=
  propLogic65OWCPMFE6TS _ _ factB23NG4QE56KD («conditional_rule.open-extension-finitely-many-orbits» (X := (sp73W25KI6PJHM)))
private theorem factH5XY6MNAKUFT : ¬(TopologyByExample.OpenOrbitsSpace (spAUMBOLC4UPU5)) :=
  have _h150 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.open-extension-not-open-orbits» (X := (sp73W25KI6PJHM)))
private theorem factUF7C3O2FQC45 : TopologyByExample.HomeomorphismFixedPointProperty (spAUMBOLC4UPU5) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-hfpp» (X := (sp73W25KI6PJHM)))
private theorem factVW6S7ZQ2D2EF : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spAUMBOLC4UPU5)) :=
  propLogicBTI3WTX5LYSO _ _ factH5XY6MNAKUFT (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spAUMBOLC4UPU5)))
private theorem factZD4FJ2B4NSZ5 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spAUMBOLC4UPU5)) :=
  have _h157 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicQA3ETDHLA3MO _ _ Shared00.factOWAGXQLRBYW5 («conditional_rule.open-extension-not-cdh» (X := (sp73W25KI6PJHM)))
private theorem factJU7FVDKPXNCF : ¬(CompletelyRegularSpace (spAUMBOLC4UPU5)) :=
  have _h161 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (sp73W25KI6PJHM)))
private theorem factWXGB4DMW4GYY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spAUMBOLC4UPU5)) :=
  propLogicHSOW4744KAQM _ _ factJU7FVDKPXNCF (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spAUMBOLC4UPU5)))
private theorem factW27AFBSXGQD2 : CompactSpace (spAUMBOLC4UPU5) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (sp73W25KI6PJHM)))
private theorem factNPIRZHEOKVA5 : PreconnectedSpace (spAUMBOLC4UPU5) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (sp73W25KI6PJHM)))
private theorem factC4NIPOOZZEZG : ¬(TopologicalSpace.MetrizableSpace (spAUMBOLC4UPU5)) :=
  have _h169 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (sp73W25KI6PJHM)))
private theorem factGTPRXVT5RJU5 : ¬(DiscreteTopology (spAUMBOLC4UPU5)) :=
  have _h172 : Nonempty (sp73W25KI6PJHM) := conditionODMVXS4WBZOV
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (sp73W25KI6PJHM)))
private theorem factZ2V5NGQC4OZZ : ¬(Finite (spAUMBOLC4UPU5)) :=
  propLogic65OWCPMFE6TS _ _ factEIBHFQMH3ASB («conditional_rule.open-extension-finite» (X := (sp73W25KI6PJHM)))
private theorem factGO33QBL52SBC : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPCZV5UHOKDFN : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h178 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h177 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factGO33QBL52SBC h178
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQZ6QLJ2E523Q : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h179 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h176 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) factPCZV5UHOKDFN h179
  exact h176
private theorem factORUPVBA3MSB2 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.abelian
private theorem fact5EZ67SFXUDXU : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV5U6DNR4DFU5 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h183 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h182 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact5EZ67SFXUDXU h183
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYOFHPSW7ODOQ : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h184 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h181 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) factV5U6DNR4DFU5 h184
  exact h181
private theorem factCU6LHEQOWAB3 : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.t0Space
private theorem factC3H3XHHUVJP4 : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXZASI7VMGCRP : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h188 : (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-p-space» (X := X) : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h187 : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) factC3H3XHHUVJP4 h188
  exact h187
private theorem factH6PEC26FUJKB : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4WHRISJFV4YJ : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h190 : (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.anticompact-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h189 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH6PEC26FUJKB h190
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6XLJLNNENMY6 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h191 : (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.p-space-t1-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h186 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHXGCY2TARWSJ (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factXZASI7VMGCRP fact4WHRISJFV4YJ h191
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPAYGQYPVE5SX : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h192 : (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h185 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicPO62FX7M2V75 (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 fact6XLJLNNENMY6 h192
  exact h185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQEVLZX5V6RIB : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h193 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h180 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic35ABAMOZBBM3 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factYOFHPSW7ODOQ factPAYGQYPVE5SX h193
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNXVAM5TB4US3 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h195 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h194 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicAWLGMXG4S3EI (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) factYOFHPSW7ODOQ factORUPVBA3MSB2 factPAYGQYPVE5SX h195
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTOVF6GOZP33D : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h197 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h196 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicNXLAYIACK4BU (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 fact6XLJLNNENMY6 h197
  exact h196
private theorem fact5UZOTC5W62CW : ¬(CompletelyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIARIUYXPV3AR : ¬(PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h201 : (PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (CompletelyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.perfectly-normal-implies-completely-normal» (X := X) : CompletelyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h200 : ¬(PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact5UZOTC5W62CW h201
  exact h200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7RXWM3ZSB4H6 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h202 : (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.indiscrete-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h199 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) factIARIUYXPV3AR h202
  exact h199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6XERZUOJIP46 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h203 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) → (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-indiscrete» (X := X) (h2 := h2) : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h198 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicMOXRQAPASZVF (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact6XLJLNNENMY6 fact7RXWM3ZSB4H6 h203
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRFUVA66ZVZ2L : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h205 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h204 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) factV5U6DNR4DFU5 h205
  exact h204
private theorem factXNWBUXCX37EW : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact46XOMTHPK6I7 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h208 : (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h207 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) factXNWBUXCX37EW h208
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSQ4E6CP4MHI3 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h209 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h206 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicNDFIW4KYMVYV (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact5EZ67SFXUDXU fact46XOMTHPK6I7 h209
  exact h206
private theorem factHF5PXKWRBRGG : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH2VVRYUFPPA2 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h213 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := X) : TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h212 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic7P4VMALEVM6E (TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factHF5PXKWRBRGG factXNWBUXCX37EW h213
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTD4CD5CW56L2 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h214 : (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.discrete-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h211 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH2VVRYUFPPA2 h214
  exact h211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ7TA5SN35XXZ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h215 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h210 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) factORUPVBA3MSB2 factCU6LHEQOWAB3 factTD4CD5CW56L2 h215
  exact h210
private theorem factJTK2GMT2IQAM : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.separable
private theorem factKWKUPX6CWBZY : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_hasCountableDispersionSet
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOOQUC7URSG7J : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h218 : (Countable TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Countable TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.countable-implies-countable-dispersion-set» (X := X) : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X)
  have h217 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) factKWKUPX6CWBZY h218
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTGZWXOBQLZJW : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h219 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h216 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic5BCOJZKOQKEX (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) factJTK2GMT2IQAM factORUPVBA3MSB2 factOOQUC7URSG7J h219
  exact h216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPZDPQ3MSCLBD : ¬(RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h223 : (RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.regular-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h222 : ¬(RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) (RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH6PEC26FUJKB h223
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSALOYNXLNTKD : ¬(CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h224 : (CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.completely-regular-implies-regular» (X := X) : RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h221 : ¬(CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) (RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) factPZDPQ3MSCLBD h224
  exact h221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD5DEQAKYWQRI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h225 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) → (CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h220 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X) (CompletelyRegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) factSALOYNXLNTKD h225
  exact h220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factG4E76NXK5ARK : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h228 : (TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.kc-implies-coherent» (X := X) : TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h227 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH6PEC26FUJKB h228
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRT2DP3UAYUGQ : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h229 : (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : T2Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h226 : ¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T2Space TopologyByExample.Spaces.RealLayeredSpace.X) factG4E76NXK5ARK h229
  exact h226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR6WCG22IBOBS : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h231 : (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h230 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic2SQ2YRDKP7F7 (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 factYOFHPSW7ODOQ fact6XLJLNNENMY6 h231
  exact h230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDE2V6JL5GTOR : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h234 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h233 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factHF5PXKWRBRGG h234
  exact h233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOKN4H4S7YXKZ : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h235 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h232 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factDE2V6JL5GTOR h235
  exact h232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDCMXDY52A3I2 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h237 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.metrizable-implies-regular» (X := X) : RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h236 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X) (RegularSpace TopologyByExample.Spaces.RealLayeredSpace.X) factPZDPQ3MSCLBD h237
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3IAXZEGLEQAL : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h239 : (Finite TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h238 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicBTI3WTX5LYSO (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) factOOQUC7URSG7J h239
  exact h238
private theorem factUPZSGHNXCF44 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
private theorem factDSOVBDQBOUPZ : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
private theorem factHXRM3Q3NJDJM : T1Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factDSOVBDQBOUPZ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact34K4LFVVH34K : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
private theorem fact5FSCT6YC2AEC : ¬(DiscreteTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicHSOW4744KAQM _ _ fact34K4LFVVH34K (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factUYTPEVPFJQRV : ¬(TopologyByExample.RigidSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factUPZSGHNXCF44 factHXRM3Q3NJDJM fact5FSCT6YC2AEC (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factPGNCHYD7XZOS : ¬(TopologyByExample.RigidSpace (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ factUYTPEVPFJQRV («conditional_rule.closed-extension-rigid» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factQ5XCJUTI6ZEM : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicHSOW4744KAQM _ _ fact34K4LFVVH34K (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact5NQ2MTHTDVUI : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicBTI3WTX5LYSO _ _ factQ5XCJUTI6ZEM (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factCCNE2AJDQKNF : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicSVMN6TSMX6EO _ _ _ _ factUPZSGHNXCF44 factHXRM3Q3NJDJM fact5NQ2MTHTDVUI (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factTEBLG3FBF7ZI : ¬(TopologyByExample.FiniteHomeomorphismGroup (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ factCCNE2AJDQKNF («conditional_rule.closed-extension-finite-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOAB3OSE4JKTZ : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.countableCofinality_zeroDimensional
private theorem factQDQJPKCCTABA : CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factOAB3OSE4JKTZ (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factDWOZ55BMCK5Y : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic2ONNXVYZFURY _ _ factQDQJPKCCTABA (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact2X2X3AFOHB4H : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicDYFBLI66A5FD _ _ _ _ factDWOZ55BMCK5Y factUPZSGHNXCF44 fact5NQ2MTHTDVUI (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factS4Q2Y5PAQAC5 : ¬(TopologyByExample.CountableHomeomorphismGroup (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ fact2X2X3AFOHB4H («conditional_rule.closed-extension-countable-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factRKIJTPBCDBQH : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicDYFBLI66A5FD _ _ _ _ factUPZSGHNXCF44 factHXRM3Q3NJDJM fact5NQ2MTHTDVUI (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factF7FLJXUCKNPX : ¬(TopologyByExample.AbelianHomeomorphismGroup (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ factRKIJTPBCDBQH («conditional_rule.closed-extension-abelian-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact6AX2HJMW6X3X : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicUNCZWYDJPNVJ _ _ _ _ factDWOZ55BMCK5Y factUPZSGHNXCF44 fact5NQ2MTHTDVUI (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact6TCMNP5BDIMN : ¬(TopologyByExample.TorsionHomeomorphismGroup (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ fact6AX2HJMW6X3X («conditional_rule.closed-extension-torsion-homeo» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factLGYZBRDYEA6U : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
private theorem fact2KTEFJLWBHER : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic2ONNXVYZFURY _ _ factLGYZBRDYEA6U (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factR7C3QMWSW3NG : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicOZGEHFF4T52M _ _ _ _ _ factUPZSGHNXCF44 factDWOZ55BMCK5Y fact2KTEFJLWBHER fact34K4LFVVH34K (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factHWP6AVG4UXTV : ¬(TopologyByExample.CompactOpenHomeoGroup (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ factR7C3QMWSW3NG («conditional_rule.closed-extension-compact-open-homeo-group» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBV5U36MIH7DO : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have h279 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
  exact h279
private theorem factK4SCI2JSQ3F4 : ¬(TopologyByExample.HomogeneousSpace (spQTSO47OIFHWZ)) :=
  have _h280 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factPZBACMYYACC4 : T0Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic2ONNXVYZFURY _ _ factUPZSGHNXCF44 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact6SVV6OWIPQHQ : T0Space (spQTSO47OIFHWZ) :=
  propLogicKYWSBY647C7G _ _ factPZBACMYYACC4 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOPHQOVRDY7XQ : ¬(T1Space (spQTSO47OIFHWZ)) :=
  have _h288 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOPQBIE7BZRP6 : ¬(TopologyByExample.BihomogeneousSpace (spQTSO47OIFHWZ)) :=
  propLogicNXLAYIACK4BU _ _ _ fact6SVV6OWIPQHQ factOPHQOVRDY7XQ (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spQTSO47OIFHWZ)))
private theorem factUSHGNCONMBQK : TopologyByExample.HasClosedPoint TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  have _h294 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicOVQ5B3QYRHE2 _ _ factHXRM3Q3NJDJM (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factN53DTGVVEAHA : TopologyByExample.HasClosedPoint (spQTSO47OIFHWZ) :=
  propLogicOVQ5B3QYRHE2 _ _ factUSHGNCONMBQK (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact7QE4IDRQ5WJ4 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spQTSO47OIFHWZ)) :=
  propLogicWXQKIVGF57I7 _ _ _ factOPHQOVRDY7XQ factN53DTGVVEAHA (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (spQTSO47OIFHWZ)) (h2 := h2))
private theorem factALA7EQIP5DXK : ¬(TopologyByExample.UniquelyHomogeneousSpace (spQTSO47OIFHWZ)) :=
  propLogicBTI3WTX5LYSO _ _ factK4SCI2JSQ3F4 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spQTSO47OIFHWZ)))
private theorem fact42TAHD6DXOBB : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
private theorem factYXPTZBAZOVB7 : CountablyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact42TAHD6DXOBB (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factELTQDVUW3FKX : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic2ONNXVYZFURY _ _ factYXPTZBAZOVB7 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factTFR4ZJG2SLSH : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogicOVQ5B3QYRHE2 _ _ factELTQDVUW3FKX (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h1 := h1))
private theorem factLIVRX5MAENRL : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYXPTZBAZOVB7 factQ5XCJUTI6ZEM (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factIAQOF2QHYBTK : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicYBXLQPAK6EFF _ _ _ factTFR4ZJG2SLSH factLIVRX5MAENRL (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h2 := h2))
private theorem factE75OQUVCRBXZ : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factUPZSGHNXCF44 factIAQOF2QHYBTK (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factGEFUBQ5ET57K : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ factE75OQUVCRBXZ («conditional_rule.closed-extension-finitely-many-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factP6Y2WZJ5BBWW : ¬(TopologyByExample.OpenOrbitsSpace (spQTSO47OIFHWZ)) :=
  have _h315 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factNMXMPHBLKIS4 : TopologyByExample.HomeomorphismFixedPointProperty (spQTSO47OIFHWZ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact5RZAEIWYYIJM : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spQTSO47OIFHWZ)) :=
  propLogicBTI3WTX5LYSO _ _ factP6Y2WZJ5BBWW (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spQTSO47OIFHWZ)))
private theorem factXDQGS2M5GXQF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spQTSO47OIFHWZ)) :=
  have _h322 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact5JKX7MNCWDM5 : ¬(T2Space (spQTSO47OIFHWZ)) :=
  have _h326 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factRQXDYD5SANXE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQTSO47OIFHWZ)) :=
  propLogicNXLAYIACK4BU _ _ _ fact6SVV6OWIPQHQ fact5JKX7MNCWDM5 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spQTSO47OIFHWZ)))
private theorem factBYALSSOU3DAU : ¬(CompactSpace (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ factQ5XCJUTI6ZEM («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factEKG2ZJMN7GEU : TopologyByExample.PathPreconnectedSpace (spQTSO47OIFHWZ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factZX7J7RQ63VT2 : PreconnectedSpace (spQTSO47OIFHWZ) :=
  propLogicOVQ5B3QYRHE2 _ _ factEKG2ZJMN7GEU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spQTSO47OIFHWZ)))
private theorem factGSMVYENFDO6Z : ¬(TopologicalSpace.MetrizableSpace (spQTSO47OIFHWZ)) :=
  propLogicHSOW4744KAQM _ _ fact5JKX7MNCWDM5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spQTSO47OIFHWZ)))
private theorem factRRMPT7YB623T : ¬(WeaklyLocallyCompactSpace (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ fact34K4LFVVH34K («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factQ4AJVMG4FNGP : ¬(DiscreteTopology (spQTSO47OIFHWZ)) :=
  propLogicHSOW4744KAQM _ _ factRRMPT7YB623T (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (spQTSO47OIFHWZ)))
private theorem factWAPN67GM43CB : ¬(Finite (spQTSO47OIFHWZ)) :=
  propLogic65OWCPMFE6TS _ _ fact5NQ2MTHTDVUI («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factQNOEP5Y6PP2U : ¬(TopologyByExample.RigidSpace (spYXZBPX7ICHIR)) :=
  propLogicJTINVRQPEKBV _ _ _ factUYTPEVPFJQRV («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factBDRO42PGZFT7 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spYXZBPX7ICHIR)) :=
  propLogicJTINVRQPEKBV _ _ _ factCCNE2AJDQKNF («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factQJIST6EHREV7 : ¬(TopologyByExample.CountableHomeomorphismGroup (spYXZBPX7ICHIR)) :=
  propLogicJTINVRQPEKBV _ _ _ fact2X2X3AFOHB4H («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factCIJA2ERM3IEW : ¬(TopologyByExample.AbelianHomeomorphismGroup (spYXZBPX7ICHIR)) :=
  propLogicJTINVRQPEKBV _ _ _ factRKIJTPBCDBQH («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOVKTYRABAVAY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spYXZBPX7ICHIR)) :=
  propLogicJTINVRQPEKBV _ _ _ fact6AX2HJMW6X3X («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factGVGY23HNUWY6 : ¬(TopologyByExample.CompactOpenHomeoGroup (spYXZBPX7ICHIR)) :=
  propLogicJTINVRQPEKBV _ _ _ factR7C3QMWSW3NG («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factZPWJHLIODKBR : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
private theorem factDVIQFRYLBBPB : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZPWJHLIODKBR (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factS5M3O553AUBD : TotallyDisconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factUPZSGHNXCF44 factHXRM3Q3NJDJM (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBPCX7DVOF76G : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h361 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := inferInstance
  exact h361
private theorem factVHIIMU564EEL : ¬(TopologyByExample.HomogeneousSpace (spYXZBPX7ICHIR)) :=
  have _h362 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := conditionBPCX7DVOF76G
  have _h363 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factDVIQFRYLBBPB factS5M3O553AUBD («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOQL5UKD66PWE : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
private theorem factDAHOKE5WZH7T : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factOQL5UKD66PWE (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factQS2PMIXKDZSE : T0Space (spYXZBPX7ICHIR) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factDAHOKE5WZH7T factPZBACMYYACC4 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factPXPO3DXUVYN7 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact5DJWZLU455TW : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h375 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h375
  have h376 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h375
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h376
  have h377 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h375
    let h_nontrivial := h376
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h377
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h375
    let h_nontrivial := h376
    let h_nonempty := h377
    exact (inferInstance))
private theorem factW6ZHWGC7QQYW : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5WFBFOOQH3TN _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factZNHBCYACZYT5 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic35ABAMOZBBM3 _ _ _ factPXPO3DXUVYN7 factW6ZHWGC7QQYW (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factTUURGTBLPKPF : ¬(T1Space (spYXZBPX7ICHIR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZNHBCYACZYT5 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factK3RC5FPS3ATX : ¬(TopologyByExample.BihomogeneousSpace (spYXZBPX7ICHIR)) :=
  propLogicNXLAYIACK4BU _ _ _ factQS2PMIXKDZSE factTUURGTBLPKPF (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spYXZBPX7ICHIR)))
private theorem factMRGJWBC45D5O : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact4LP54FY4YGVE : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factG7FXEVAEKDH4 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factPXPO3DXUVYN7 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factOUNDMQSGEZZB : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h391 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h391
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h391
    exact (not_countable))
private theorem factK4LAMM77I6I6 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicECFLC7Y7R4XN _ _ _ _ _ factMRGJWBC45D5O fact4LP54FY4YGVE factG7FXEVAEKDH4 factOUNDMQSGEZZB (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factNGHLO2BV5P3P : ¬(T2Space (spYXZBPX7ICHIR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factK4LAMM77I6I6 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2MHIT5FDXR5X : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h395 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h395
private theorem factWJVRWABQPO3L : ¬(PreirreducibleSpace (spYXZBPX7ICHIR)) :=
  have _h396 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition2MHIT5FDXR5X
  have _h397 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact2DTO6ZIMLDRX : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spYXZBPX7ICHIR)) :=
  propLogicMOXRQAPASZVF _ _ _ factNGHLO2BV5P3P factWJVRWABQPO3L (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spYXZBPX7ICHIR)) (h2 := h2))
private theorem factUEJK3FC6OI3K : ¬(PreconnectedSpace (spYXZBPX7ICHIR)) :=
  have _h402 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition2MHIT5FDXR5X
  have _h403 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact5LRFMVCPKEAU : ¬(DiscreteTopology (spYXZBPX7ICHIR)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact5FSCT6YC2AEC («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factSPIGO3TJHVFN : ¬(TopologyByExample.UniquelyHomogeneousSpace (spYXZBPX7ICHIR)) :=
  propLogicLWJE4IVQAAPA _ _ _ factUEJK3FC6OI3K fact5LRFMVCPKEAU (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spYXZBPX7ICHIR)) (h2 := h2))
private theorem factPP2EGU3RUYVO : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spYXZBPX7ICHIR)) :=
  have _h409 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := conditionBPCX7DVOF76G
  have _h410 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicNBBD4STOB2LB _ _ _ _ factDVIQFRYLBBPB factS5M3O553AUBD factE75OQUVCRBXZ («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factSAGRZBHRW2AE : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factUPZSGHNXCF44 fact5FSCT6YC2AEC (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factQFOSPOOWXKVO : ¬(TopologyByExample.OpenOrbitsSpace (spYXZBPX7ICHIR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSAGRZBHRW2AE («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factLSBECTOGQPLE : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact5DJWZLU455TW (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factCHWUGVYAL4CK : TopologyByExample.HomeomorphismFixedPointProperty (spYXZBPX7ICHIR) :=
  have _h419 : Nontrivial (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := conditionBPCX7DVOF76G
  have _h420 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicV6SBFFCWOE6F _ _ _ _ factDVIQFRYLBBPB factS5M3O553AUBD factLSBECTOGQPLE («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factQ6FEXJEOSIKD : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicBTI3WTX5LYSO _ _ factSAGRZBHRW2AE (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factHK4Y6XBOPEE4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spYXZBPX7ICHIR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQ6FEXJEOSIKD («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factIOHEEH4DMIYW : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic35ABAMOZBBM3 _ _ _ fact5DJWZLU455TW factOUNDMQSGEZZB (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
private theorem factY22RLXH2WGMU : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factIOHEEH4DMIYW (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factDXCIKQ3LS6K3 : TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicCMPIRBUYC3IY _ _ factY22RLXH2WGMU (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h1 := h1))
private theorem fact4KMJBG4YO46F : ¬(∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenProblemSpacesMainClosures.countableCofinalityOrdinals_not_ccc
private theorem factNUN4QHOEGHC6 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact4KMJBG4YO46F (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact3GMCAOIXOO7E : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogicCMPIRBUYC3IY _ _ factNUN4QHOEGHC6 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h1 := h1))
private theorem factO2NIH224YXYY : TopologyByExample.CountableDenseHomogeneousSpace (spYXZBPX7ICHIR) :=
  propLogicNA4FZDH3CX7X _ _ _ factDXCIKQ3LS6K3 fact3GMCAOIXOO7E (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factFZPCOER6U6BD : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem factBLINDDT54WNE : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factFZPCOER6U6BD (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem factRGHPRULUKBQZ : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
private theorem fact5ISUPKXLX2DH : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicHSOW4744KAQM _ _ factRGHPRULUKBQZ (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact7KSZJO2SL3LN : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogicNDFIW4KYMVYV _ _ _ factBLINDDT54WNE fact5ISUPKXLX2DH (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
private theorem fact6HRJENO2OH3C : ¬(CompletelyRegularSpace (spYXZBPX7ICHIR)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7KSZJO2SL3LN («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOZ5HOBRRAWO2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYXZBPX7ICHIR)) :=
  propLogicHSOW4744KAQM _ _ fact6HRJENO2OH3C (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spYXZBPX7ICHIR)))
private theorem factZZNMZVAZ6TOV : ¬(CompactSpace (spYXZBPX7ICHIR)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQ5XCJUTI6ZEM («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact2NEQQZWEAWYZ : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.not_perfectlyNormalSpace
private theorem fact35BVI7HBC7IK : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogicHSOW4744KAQM _ _ fact2NEQQZWEAWYZ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factBNSNOTTFACVN : ¬(TopologicalSpace.MetrizableSpace (spYXZBPX7ICHIR)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact35BVI7HBC7IK («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factCFBVDD3KYZ3I : ¬(Finite (spYXZBPX7ICHIR)) :=
  propLogicFV2LFWBCLOWO _ _ _ fact5NQ2MTHTDVUI («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact6IJG7TFU6A6S : ¬(TopologyByExample.RigidSpace (spJXNPEBKCE3F4)) :=
  propLogicJTINVRQPEKBV _ _ _ factUYTPEVPFJQRV («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factRXH6AMG5ZAO2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJXNPEBKCE3F4)) :=
  propLogicJTINVRQPEKBV _ _ _ factCCNE2AJDQKNF («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factWVSMXLIUGECV : ¬(TopologyByExample.CountableHomeomorphismGroup (spJXNPEBKCE3F4)) :=
  propLogicJTINVRQPEKBV _ _ _ fact2X2X3AFOHB4H («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact4YOVL25CPRVK : ¬(TopologyByExample.AbelianHomeomorphismGroup (spJXNPEBKCE3F4)) :=
  propLogicJTINVRQPEKBV _ _ _ factRKIJTPBCDBQH («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factSR7HKLKZF7WK : ¬(TopologyByExample.TorsionHomeomorphismGroup (spJXNPEBKCE3F4)) :=
  propLogicJTINVRQPEKBV _ _ _ fact6AX2HJMW6X3X («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factBKMXCFKAC6RE : ¬(TopologyByExample.CompactOpenHomeoGroup (spJXNPEBKCE3F4)) :=
  propLogicJTINVRQPEKBV _ _ _ factR7C3QMWSW3NG («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factNR2RHDUZV4IF : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.biconnectedSpace
private theorem factSZ2TA7H5YSUO : PreconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogic2ONNXVYZFURY _ _ factNR2RHDUZV4IF (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionY6XK2W3YCCN5 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h472 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h472
private theorem factRTZEYKTIKQ7A : ¬(TopologyByExample.HomogeneousSpace (spJXNPEBKCE3F4)) :=
  have _h473 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := conditionY6XK2W3YCCN5
  have _h474 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ factSZ2TA7H5YSUO factS5M3O553AUBD («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factNU7RZ6QYWBV5 : ¬(TopologyByExample.BihomogeneousSpace (spJXNPEBKCE3F4)) :=
  propLogicHSOW4744KAQM _ _ factRTZEYKTIKQ7A (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJXNPEBKCE3F4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionF4XKQVDPJ3WI : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := by
  have h480 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
  exact h480
private theorem fact2LB32MDHRCKW : ¬(PreconnectedSpace (spJXNPEBKCE3F4)) :=
  have _h481 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := conditionF4XKQVDPJ3WI
  have _h482 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factJ5PRNJSCJOW5 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_hasDispersionPoint
private theorem fact4O6LWBIGJS3K : ¬(Subsingleton TopologyByExample.BridgeProfiles.BaloghOnly) :=
  have _h488 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly := conditionF4XKQVDPJ3WI
  propLogicBTI3WTX5LYSO _ _ factJ5PRNJSCJOW5 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factONCXQHHGYROO : ¬(TotallyDisconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic35ABAMOZBBM3 _ _ _ factSZ2TA7H5YSUO fact4O6LWBIGJS3K (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factQI4SJ4UG77YU : ¬(TotallySeparatedSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicBTI3WTX5LYSO _ _ factONCXQHHGYROO (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factJB72G4Q6JXHI : ¬(TotallySeparatedSpace (spJXNPEBKCE3F4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQI4SJ4UG77YU («conditional_rule.sum-totally-separated» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact46EH5Q3O2JCH : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJXNPEBKCE3F4)) :=
  propLogicYFONIEFLNX4A _ _ _ fact2LB32MDHRCKW factJB72G4Q6JXHI (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spJXNPEBKCE3F4)) (h2 := h2))
private theorem factZOONVUZ3KDF2 : T2Space TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BridgeProfiles.BaloghOnly.t2Space
private theorem factCRRSHGSLAGKT : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_sequentiallyDiscreteSpace
private theorem factEX2OY2LBPNAZ : ¬(ExtremallyDisconnected TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZOONVUZ3KDF2 factCRRSHGSLAGKT (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factXY53VV72TJD6 : ¬(DiscreteTopology TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicHSOW4744KAQM _ _ factEX2OY2LBPNAZ (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factR7GYWAERQ2CV : ¬(DiscreteTopology (spJXNPEBKCE3F4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factXY53VV72TJD6 («conditional_rule.sum-discrete» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factHBELCCNT7AHX : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJXNPEBKCE3F4)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact2LB32MDHRCKW factR7GYWAERQ2CV (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spJXNPEBKCE3F4)) (h2 := h2))
private theorem factGOTOMMPDM4CK : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJXNPEBKCE3F4)) :=
  have _h503 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := conditionY6XK2W3YCCN5
  have _h504 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicNBBD4STOB2LB _ _ _ _ factSZ2TA7H5YSUO factS5M3O553AUBD factE75OQUVCRBXZ («conditional_rule.sum-ctd-finitely-many-orbits-right» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact26POYX4CI2BD : ¬(TopologyByExample.OpenOrbitsSpace (spJXNPEBKCE3F4)) :=
  propLogicFV2LFWBCLOWO _ _ _ factSAGRZBHRW2AE («conditional_rule.sum-open-orbits» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factT6OE37LASZKE : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
private theorem factZZOLZAHFDE3T : TopologyByExample.HomeomorphismFixedPointProperty (spJXNPEBKCE3F4) :=
  have _h509 : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly := conditionY6XK2W3YCCN5
  have _h510 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := conditionBV5U36MIH7DO
  propLogicV6SBFFCWOE6F _ _ _ _ factSZ2TA7H5YSUO factS5M3O553AUBD factT6OE37LASZKE («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact6LVUELKWQKPC : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJXNPEBKCE3F4)) :=
  propLogicFV2LFWBCLOWO _ _ _ factQ6FEXJEOSIKD («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factWFM27ZNDB4QS : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BiconnectedBridgeTree.not_ccc
private theorem factNOUQBP6CMLHM : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicBTI3WTX5LYSO _ _ factWFM27ZNDB4QS (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factABEAN2OK644I : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogicCMPIRBUYC3IY _ _ factNOUQBP6CMLHM (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (h1 := h1))
private theorem factT5JUDXGHCSWU : TopologyByExample.CountableDenseHomogeneousSpace (spJXNPEBKCE3F4) :=
  propLogicNA4FZDH3CX7X _ _ _ factABEAN2OK644I fact3GMCAOIXOO7E (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factYS3FR4OIURMI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJXNPEBKCE3F4)) :=
  propLogicHSOW4744KAQM _ _ factNU7RZ6QYWBV5 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJXNPEBKCE3F4)))
private theorem factMFFS366JQE4D : T1Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogicOVQ5B3QYRHE2 _ _ factZOONVUZ3KDF2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factIX5KUF63DV2I : T1Space (spJXNPEBKCE3F4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factMFFS366JQE4D factHXRM3Q3NJDJM («conditional_rule.sum-t1» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factPZKF42R66NLH : T2Space (spJXNPEBKCE3F4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factZOONVUZ3KDF2 factDSOVBDQBOUPZ («conditional_rule.sum-t2» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factKZNOD7OCTJKT : ¬(CompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicIC6WYX7FFY7B _ _ _ _ factZOONVUZ3KDF2 factNR2RHDUZV4IF fact4O6LWBIGJS3K (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factZOL3WB3I25TH : ¬(CompactSpace (spJXNPEBKCE3F4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKZNOD7OCTJKT («conditional_rule.sum-compact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factGWZ36ATMYCUJ : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) := TopologyByExample.BridgeProfiles.BaloghOnly.not_countablyMetacompactSpace
private theorem factT4HBBYXHYKAT : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicBTI3WTX5LYSO _ _ factGWZ36ATMYCUJ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factUIZL5SCZYXPA : ¬(PerfectlyNormalSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicBTI3WTX5LYSO _ _ factT4HBBYXHYKAT (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factJGNPPMPIVZNL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogicHSOW4744KAQM _ _ factUIZL5SCZYXPA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact7HF3U2F3YGZ5 : ¬(TopologicalSpace.MetrizableSpace (spJXNPEBKCE3F4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factJGNPPMPIVZNL («conditional_rule.sum-metrizable» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem fact6SSCSFXTTBXI : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BaloghOnly := TopologyByExample.BiconnectedBridgeTree.has_sequence
private theorem factZB4EDJAD7NDX : ¬(Finite TopologyByExample.BridgeProfiles.BaloghOnly) :=
  propLogic2LID34P6SCUI _ _ fact6SSCSFXTTBXI (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem fact3UFOQ5TCYSMQ : ¬(Finite (spJXNPEBKCE3F4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZB4EDJAD7NDX («conditional_rule.sum-finite» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factNENS2BD7BGFP : T0Space TopologyByExample.BridgeProfiles.BaloghOnly :=
  propLogicOVQ5B3QYRHE2 _ _ factMFFS366JQE4D (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)))
private theorem factX6DWZZZJSIBG : T0Space (spJXNPEBKCE3F4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factNENS2BD7BGFP factPZBACMYYACC4 («conditional_rule.sum-t0» (X := (TopologyByExample.BridgeProfiles.BaloghOnly)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
private theorem factOASMXYP7RHNB : ¬(TopologyByExample.RigidSpace (spFJJS6RZB6UM6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factRHOQJCC7R4IO («conditional_rule.sum-not-rigid-clauses» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factK6VSDHRFEBNE : ¬(TopologyByExample.FiniteHomeomorphismGroup (spFJJS6RZB6UM6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factKRZ7YSPDVLIO («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factG2RAAARWPDDY : ¬(TopologyByExample.CountableHomeomorphismGroup (spFJJS6RZB6UM6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFITWG6JSBWWP («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factQCYDOIB3WYM2 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spFJJS6RZB6UM6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factH5K62LYUTHVU («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact7HF2OYQFJVI2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spFJJS6RZB6UM6)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factATAFY2U5HCXZ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRNG5JAPE2NLA : Nonempty (Topology.WithUpper ℕ) := by
  have h561 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h562 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h561
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h562
  have h560 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h561
    let h_nonempty := h562
    exact (inferInstance))
  exact h560
private theorem factUWNNL7QYY52N : TopologyByExample.CompactOpenHomeoGroup (spFJJS6RZB6UM6) :=
  have _h559 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h563 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.fact7CFA3XEKTBXX Shared00.factEOTKRTHPXSIE Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-compact-open» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factFN4FOVNUZRJA : ¬(TopologyByExample.HomogeneousSpace (spFJJS6RZB6UM6)) :=
  have _h566 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h567 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.factUVHLNSEAZAAW Shared00.factYQBSQFWHFF4H («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factMZEI3MKSON45 : T0Space (spFJJS6RZB6UM6) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact653MRF5ZY6ZJ Shared00.fact6J6AB4EJOSYN («conditional_rule.sum-t0» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factRFREQFV25SZ3 : ¬(T1Space (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factP4GFTUJCGUGC («conditional_rule.sum-t1» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factZJF7AE7CBU6L : ¬(TopologyByExample.BihomogeneousSpace (spFJJS6RZB6UM6)) :=
  propLogicNXLAYIACK4BU _ _ _ factMZEI3MKSON45 factRFREQFV25SZ3 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spFJJS6RZB6UM6)))
private theorem factT23KAIAF4G75 : ¬(TopologyByExample.SemiregularSpace (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factVYTWD7DD2G2Q («conditional_rule.sum-semiregular» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factP3KO3ZXNUNQF : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spFJJS6RZB6UM6)) :=
  propLogicMOXRQAPASZVF _ _ _ factRFREQFV25SZ3 factT23KAIAF4G75 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spFJJS6RZB6UM6)) (h2 := h2))
private theorem factFNBZCDGB65RJ : ¬(PreconnectedSpace (spFJJS6RZB6UM6)) :=
  have _h581 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h582 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factIHRN4ET6MCLK : ¬(DiscreteTopology (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEP43X7FUS7WX («conditional_rule.sum-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factHHLK7PNOOG56 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spFJJS6RZB6UM6)) :=
  propLogicLWJE4IVQAAPA _ _ _ factFNBZCDGB65RJ factIHRN4ET6MCLK (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spFJJS6RZB6UM6)) (h2 := h2))
private theorem factKAYODLYLSAN3 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spFJJS6RZB6UM6)) :=
  have _h588 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h589 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factB3BM5OBHFZXW Shared00.fact4SQXT4WFTJOB («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact5KU75QX6DFCX : ¬(TopologyByExample.OpenOrbitsSpace (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOBPQDXOOEFL7 («conditional_rule.sum-open-orbits» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact6XWNH64SOI3C : TopologyByExample.HomeomorphismFixedPointProperty (spFJJS6RZB6UM6) :=
  have _h594 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h595 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.factRSWT63ZE73VV Shared00.factZKXEGNCDF6AW Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-hfpp-right» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factLAZOKOLTWZY5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDXAEVN2CUJIK («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factBGBKMAJGPPTC : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spFJJS6RZB6UM6)) :=
  propLogicKNQCX7CQS3S3 _ _ _ _ _ _ _ Shared00.factQKYQHGSQS6WJ Shared00.factRZWHITGI7DSG Shared00.factG53ZYRBW6B3R Shared00.factEP43X7FUS7WX («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factBFAQZTSESB5S : ¬(CompletelyRegularSpace (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factANESE6XELUI2 («conditional_rule.sum-completely-regular» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem fact3VTJPIXKHLUJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spFJJS6RZB6UM6)) :=
  propLogicHSOW4744KAQM _ _ factBFAQZTSESB5S (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spFJJS6RZB6UM6)))
private theorem factMG3NGUH6FZTN : ¬(T2Space (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factDTRVG5C5L56X («conditional_rule.sum-t2» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factTUXAMRSHGIZB : ¬(CompactSpace (spFJJS6RZB6UM6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factVFGF4EY7LHEF («conditional_rule.sum-compact» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factVSSXZS5T3R57 : ¬(TopologicalSpace.MetrizableSpace (spFJJS6RZB6UM6)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factZ5MJHZ4BVFKG («conditional_rule.sum-metrizable» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
private theorem factJJAWTDCCGBY3 : ¬(Finite (spFJJS6RZB6UM6)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact4Z7JRZS7IMMT («conditional_rule.sum-finite» (X := (ℕ)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6BZ4D7JHJHUW : ¬(TopologyByExample.RigidSpace (spZDVIDUK2ME4L)) := by
  have h614 : ((TopologyByExample.RigidSpace (spZDVIDUK2ME4L)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spZDVIDUK2ME4L)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h613 : ¬(TopologyByExample.RigidSpace (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spZDVIDUK2ME4L)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) factQZ6QLJ2E523Q h614
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUDDELF2RG64Y : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZDVIDUK2ME4L)) := by
  have h616 : ((TopologyByExample.FiniteHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h615 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spZDVIDUK2ME4L)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factPCZV5UHOKDFN h616
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVFXDIX47M6HN : ¬(TopologyByExample.CountableHomeomorphismGroup (spZDVIDUK2ME4L)) := by
  have h618 : ((TopologyByExample.CountableHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h617 : ¬(TopologyByExample.CountableHomeomorphismGroup (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (TopologyByExample.CountableHomeomorphismGroup (spZDVIDUK2ME4L)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factGO33QBL52SBC h618
  exact h617
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTPIRVBMNADTW : TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L) := by
  have h620 : ((TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h619 : TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L) := propLogicKYWSBY647C7G (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factORUPVBA3MSB2 h620
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factN537B3AZWYWA : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) := by
  have h622 : ((TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h621 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factQEVLZX5V6RIB h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIPVUZQQ3Y6NA : ¬(TopologyByExample.CompactOpenHomeoGroup (spZDVIDUK2ME4L)) := by
  have h624 : ((TopologyByExample.CompactOpenHomeoGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spZDVIDUK2ME4L)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h623 : ¬(TopologyByExample.CompactOpenHomeoGroup (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (TopologyByExample.CompactOpenHomeoGroup (spZDVIDUK2ME4L)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) factNXVAM5TB4US3 h624
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKLTXHM3W3KFO : TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L) := by
  have h627 : (((TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-isolated-point» (X := X) : ((TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L))))
  have h626 : TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L)) h627
  exact h626
private theorem factIDKWJVVOGNZY : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RealLayeredSpace.X)) := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAFUM46WQK6OR : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h632 : (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X) → (¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.isolated-point-implies-second-category» (X := X) : ¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RealLayeredSpace.X))
  have h631 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicHSOW4744KAQM (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X) (¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RealLayeredSpace.X)) factIDKWJVVOGNZY h632
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLHOJE7CKRA5D : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h633 : (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X)) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := X) (h2 := h2) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h630 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicYFONIEFLNX4A (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) factAFUM46WQK6OR fact46XOMTHPK6I7 h633
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYHTKQUKVAASQ : ¬(TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) := by
  have h634 : ((TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h629 : ¬(TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) factLHOJE7CKRA5D h634
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNBEWBQEMHMXB : ¬(DiscreteTopology (spZDVIDUK2ME4L)) := by
  have h635 : (DiscreteTopology (spZDVIDUK2ME4L)) → (TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1
    let : DiscreteTopology (spZDVIDUK2ME4L) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L))
  have h628 : ¬(DiscreteTopology (spZDVIDUK2ME4L)) := propLogicHSOW4744KAQM (DiscreteTopology (spZDVIDUK2ME4L)) (TopologyByExample.ScatteredSpace (spZDVIDUK2ME4L)) factYHTKQUKVAASQ h635
  exact h628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXJVE3RVACNID : ¬(TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L)) := by
  have h636 : (TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L)) → (TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L)) → (DiscreteTopology (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L) := h1
    let : TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (spZDVIDUK2ME4L))
  have h625 : ¬(TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L)) := propLogic4Y7JZ2XRXGXJ (DiscreteTopology (spZDVIDUK2ME4L)) (TopologyByExample.HasIsolatedPoint (spZDVIDUK2ME4L)) (TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L)) factKLTXHM3W3KFO factNBEWBQEMHMXB h636
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMX5JDOUDFWSL : ¬(TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L)) := by
  have h638 : (TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L)) → (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) → (TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L))
  have h637 : ¬(TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) (TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L)) (TopologyByExample.TorsionHomeomorphismGroup (spZDVIDUK2ME4L)) factTPIRVBMNADTW factN537B3AZWYWA h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUDAJH5S6WUJ3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZDVIDUK2ME4L)) := by
  have h640 : (TopologyByExample.StronglyTwoHomogeneousSpace (spZDVIDUK2ME4L)) → (TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spZDVIDUK2ME4L) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L))
  have h639 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZDVIDUK2ME4L)) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace (spZDVIDUK2ME4L)) (TopologyByExample.StronglyTwoHomogeneousSpace (spZDVIDUK2ME4L)) factMX5JDOUDFWSL h640
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62APE4UEYDUW : TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L) := by
  have h643 : (((TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L))))
  have h642 : TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L)) h643
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factW2YZHQVNDYGY : ¬(Finite (spZDVIDUK2ME4L)) := by
  have h645 : ((Finite (spZDVIDUK2ME4L)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (spZDVIDUK2ME4L)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h644 : ¬(Finite (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (Finite (spZDVIDUK2ME4L)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact3IAXZEGLEQAL h645
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC6SIIUJDI2LG : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZDVIDUK2ME4L)) := by
  have h646 : (TopologyByExample.UniquelyHomogeneousSpace (spZDVIDUK2ME4L)) → (TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L)) → (Finite (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spZDVIDUK2ME4L) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spZDVIDUK2ME4L))
  have h641 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZDVIDUK2ME4L)) := propLogic4Y7JZ2XRXGXJ (Finite (spZDVIDUK2ME4L)) (TopologyByExample.HomeomorphismFixedPointProperty (spZDVIDUK2ME4L)) (TopologyByExample.UniquelyHomogeneousSpace (spZDVIDUK2ME4L)) fact62APE4UEYDUW factW2YZHQVNDYGY h646
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factH25ARTU5JCHG : TopologyByExample.FinitelyManyOrbitsSpace (spZDVIDUK2ME4L) := by
  have h648 : ((TopologyByExample.FinitelyManyOrbitsSpace (spZDVIDUK2ME4L)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spZDVIDUK2ME4L)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h647 : TopologyByExample.FinitelyManyOrbitsSpace (spZDVIDUK2ME4L) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spZDVIDUK2ME4L)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) factRFUVA66ZVZ2L h648
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX3Z5FDA5R7AR : TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L) := by
  have h652 : (((TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L))))
  have h651 : TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L)) h652
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTYPM7LYIGXPW : PreconnectedSpace (spZDVIDUK2ME4L) := by
  have h653 : (TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L)) → (PreconnectedSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (spZDVIDUK2ME4L))
  have h650 : PreconnectedSpace (spZDVIDUK2ME4L) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spZDVIDUK2ME4L)) (TopologyByExample.PathPreconnectedSpace (spZDVIDUK2ME4L)) factX3Z5FDA5R7AR h653
  exact h650
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAZ77YEBKCLMJ : ¬(TopologyByExample.OpenOrbitsSpace (spZDVIDUK2ME4L)) := by
  have h654 : (TopologyByExample.OpenOrbitsSpace (spZDVIDUK2ME4L)) → (PreconnectedSpace (spZDVIDUK2ME4L)) → (TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace (spZDVIDUK2ME4L) := h1
    let : PreconnectedSpace (spZDVIDUK2ME4L) := h2
    exact («conditional_rule.open-orbits-connected-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L))
  have h649 : ¬(TopologyByExample.OpenOrbitsSpace (spZDVIDUK2ME4L)) := propLogicCEAWPNL42FWE (PreconnectedSpace (spZDVIDUK2ME4L)) (TopologyByExample.HomogeneousSpace (spZDVIDUK2ME4L)) (TopologyByExample.OpenOrbitsSpace (spZDVIDUK2ME4L)) factTYPM7LYIGXPW factXJVE3RVACNID h654
  exact h649
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6WY4OEHR7NYJ : T0Space (spZDVIDUK2ME4L) := by
  have h657 : ((T0Space (spZDVIDUK2ME4L)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (spZDVIDUK2ME4L)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h656 : T0Space (spZDVIDUK2ME4L) := propLogicKYWSBY647C7G (T0Space (spZDVIDUK2ME4L)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 h657
  exact h656
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVGIY6CN2WBMY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spZDVIDUK2ME4L)) := by
  have h658 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spZDVIDUK2ME4L)) → (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) → (T0Space (spZDVIDUK2ME4L)) → (DiscreteTopology (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spZDVIDUK2ME4L) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L) := h2
    let : T0Space (spZDVIDUK2ME4L) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (spZDVIDUK2ME4L))
  have h655 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spZDVIDUK2ME4L)) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) (DiscreteTopology (spZDVIDUK2ME4L)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spZDVIDUK2ME4L)) (T0Space (spZDVIDUK2ME4L)) factTPIRVBMNADTW fact6WY4OEHR7NYJ factNBEWBQEMHMXB h658
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3V6VAXWCZRFU : TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L) := by
  have h661 : (((TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-separable» (X := X) : ((TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L))))
  have h660 : TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L) := propLogicQ2XXCAEDUIB6 (TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L)) h661
  exact h660
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6UO2TJXUZFMO : ¬(Countable (spZDVIDUK2ME4L)) := by
  have h663 : ((Countable (spZDVIDUK2ME4L)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (spZDVIDUK2ME4L)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h662 : ¬(Countable (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (Countable (spZDVIDUK2ME4L)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) factOOQUC7URSG7J h663
  exact h662
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIBNRS6EYESMB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZDVIDUK2ME4L)) := by
  have h664 : (TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L)) → (TopologyByExample.CountableDenseHomogeneousSpace (spZDVIDUK2ME4L)) → (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) → (Countable (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (spZDVIDUK2ME4L) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (spZDVIDUK2ME4L))
  have h659 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZDVIDUK2ME4L)) := propLogic5BCOJZKOQKEX (TopologyByExample.AbelianHomeomorphismGroup (spZDVIDUK2ME4L)) (Countable (spZDVIDUK2ME4L)) (TopologyByExample.CountableDenseHomogeneousSpace (spZDVIDUK2ME4L)) (TopologicalSpace.SeparableSpace (spZDVIDUK2ME4L)) fact3V6VAXWCZRFU factTPIRVBMNADTW fact6UO2TJXUZFMO h664
  exact h659
private theorem fact55ANHGL2FOOB : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.sigmaLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXPNLSEFSKXA2 : WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h668 : (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := X) (h1 := h1) : WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h667 : WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact55ANHGL2FOOB h668
  exact h667
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPPRBNCUYFAIO : WeaklyLocallyCompactSpace (spZDVIDUK2ME4L) := by
  have h669 : ((WeaklyLocallyCompactSpace (spZDVIDUK2ME4L)) ↔ (WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-weakly-locally-compact» (X := X) : (WeaklyLocallyCompactSpace (spZDVIDUK2ME4L)) ↔ (WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h666 : WeaklyLocallyCompactSpace (spZDVIDUK2ME4L) := propLogicKYWSBY647C7G (WeaklyLocallyCompactSpace (spZDVIDUK2ME4L)) (WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) factXPNLSEFSKXA2 h669
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKWUJEVS6PR7Z : ¬(ParacompactSpace (spZDVIDUK2ME4L)) := by
  have h671 : (((ParacompactSpace (spZDVIDUK2ME4L)) → (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (ParacompactSpace (spZDVIDUK2ME4L)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-paracompact» (X := X) : ((ParacompactSpace (spZDVIDUK2ME4L)) → (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (ParacompactSpace (spZDVIDUK2ME4L))))
  have h670 : ¬(ParacompactSpace (spZDVIDUK2ME4L)) := propLogic5ZRIUPBRTMDM (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (ParacompactSpace (spZDVIDUK2ME4L)) factR6WCG22IBOBS h671
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZU3TMSDA32T7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZDVIDUK2ME4L)) := by
  have h672 : (TopologyByExample.AdmitsTopologicalGroupStructure (spZDVIDUK2ME4L)) → (WeaklyLocallyCompactSpace (spZDVIDUK2ME4L)) → (ParacompactSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spZDVIDUK2ME4L) := h1
    let : WeaklyLocallyCompactSpace (spZDVIDUK2ME4L) := h2
    exact («conditional_rule.admits-group-structure-weakly-locally-compact-implies-paracompact» (X := X) : ParacompactSpace (spZDVIDUK2ME4L))
  have h665 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZDVIDUK2ME4L)) := propLogicT6Q6UI2ZKA6R (TopologyByExample.AdmitsTopologicalGroupStructure (spZDVIDUK2ME4L)) (ParacompactSpace (spZDVIDUK2ME4L)) (WeaklyLocallyCompactSpace (spZDVIDUK2ME4L)) factPPRBNCUYFAIO factKWUJEVS6PR7Z h672
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBP4SHA4MZG5G : ∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h676 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-limit-point-compact» (X := X) : ∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s))
  have h675 : ∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogicOVQ5B3QYRHE2 (∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factHF5PXKWRBRGG h676
  exact h675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDRDTJ36PDOKT : ∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have h677 : (((∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-limit-point-compact» (X := X) : ((∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s))))
  have h674 : ∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s) := propLogicQM2ZADIZB74N (∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s)) (∀ s : Set TopologyByExample.Spaces.RealLayeredSpace.X, s.Infinite → ∃ x, AccPt x (𝓟 s)) factBP4SHA4MZG5G h677
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOTW3LWZYIJ6E : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h682 : (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    exact («conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := X) (h1 := h1) : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h681 : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact55ANHGL2FOOB h682
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFAJH2J6IHMBM : LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h683 : (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.sigma-compact-implies-lindelof» (X := X) : LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h680 : LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X) (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) factOTW3LWZYIJ6E h683
  exact h680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUOAFXTBZREEF : ¬(CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h684 : (LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.lindelof-countably-compact-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h679 : ¬(CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic7P4VMALEVM6E (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (LindelofSpace TopologyByExample.Spaces.RealLayeredSpace.X) factFAJH2J6IHMBM factR6WCG22IBOBS h684
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUMJKU76CEQVT : ¬(CountablyCompactSpace (spZDVIDUK2ME4L)) := by
  have h685 : ((CountablyCompactSpace (spZDVIDUK2ME4L)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-countably-compact» (X := X) : (CountablyCompactSpace (spZDVIDUK2ME4L)) ↔ (CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h678 : ¬(CountablyCompactSpace (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (CountablyCompactSpace (spZDVIDUK2ME4L)) (CountablyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) factUOAFXTBZREEF h685
  exact h678
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYOP2ZHYWH475 : ¬(T1Space (spZDVIDUK2ME4L)) := by
  have h686 : (T1Space (spZDVIDUK2ME4L)) → (∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : T1Space (spZDVIDUK2ME4L) := h1
    exact («conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := X) (h2 := h2) : CountablyCompactSpace (spZDVIDUK2ME4L))
  have h673 : ¬(T1Space (spZDVIDUK2ME4L)) := propLogic4Y7JZ2XRXGXJ (CountablyCompactSpace (spZDVIDUK2ME4L)) (∀ s : Set (spZDVIDUK2ME4L), s.Infinite → ∃ x, AccPt x (𝓟 s)) (T1Space (spZDVIDUK2ME4L)) factDRDTJ36PDOKT factUMJKU76CEQVT h686
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factN3MAKMGD2I43 : SigmaCompactSpace (spZDVIDUK2ME4L) := by
  have h689 : ((SigmaCompactSpace (spZDVIDUK2ME4L)) ↔ (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-sigma-compact» (X := X) : (SigmaCompactSpace (spZDVIDUK2ME4L)) ↔ (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h688 : SigmaCompactSpace (spZDVIDUK2ME4L) := propLogicKYWSBY647C7G (SigmaCompactSpace (spZDVIDUK2ME4L)) (SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) factOTW3LWZYIJ6E h689
  exact h688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGEHTAPYFTATY : ¬(TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) := by
  have h691 : (((TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) → (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-metacompact» (X := X) : ((TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) → (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L))))
  have h690 : ¬(TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) := propLogic5ZRIUPBRTMDM (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) factR6WCG22IBOBS h691
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXU4WPJHMQGPM : ¬(T2Space (spZDVIDUK2ME4L)) := by
  have h692 : (SigmaCompactSpace (spZDVIDUK2ME4L)) → (T2Space (spZDVIDUK2ME4L)) → (TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1 h2
    let : SigmaCompactSpace (spZDVIDUK2ME4L) := h1
    let : T2Space (spZDVIDUK2ME4L) := h2
    exact («conditional_rule.sigma-compact-t2-implies-metacompact» (X := X) : TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L))
  have h687 : ¬(T2Space (spZDVIDUK2ME4L)) := propLogicHXGCY2TARWSJ (TopologyByExample.MetacompactSpace (spZDVIDUK2ME4L)) (SigmaCompactSpace (spZDVIDUK2ME4L)) (T2Space (spZDVIDUK2ME4L)) factN3MAKMGD2I43 factGEHTAPYFTATY h692
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAVFNZP4P3L35 : ¬(CompactSpace (spZDVIDUK2ME4L)) := by
  have h694 : ((CompactSpace (spZDVIDUK2ME4L)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (spZDVIDUK2ME4L)) ↔ (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h693 : ¬(CompactSpace (spZDVIDUK2ME4L)) := propLogic65OWCPMFE6TS (CompactSpace (spZDVIDUK2ME4L)) (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) factR6WCG22IBOBS h694
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHBALYY32VLEN : ¬(TopologicalSpace.MetrizableSpace (spZDVIDUK2ME4L)) := by
  have h696 : (TopologicalSpace.MetrizableSpace (spZDVIDUK2ME4L)) → (ParacompactSpace (spZDVIDUK2ME4L)) := by
    clear * -
    let X : Type _ := spZDVIDUK2ME4L
    intro h1
    let : TopologicalSpace.MetrizableSpace (spZDVIDUK2ME4L) := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace (spZDVIDUK2ME4L))
  have h695 : ¬(TopologicalSpace.MetrizableSpace (spZDVIDUK2ME4L)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spZDVIDUK2ME4L)) (ParacompactSpace (spZDVIDUK2ME4L)) factKWUJEVS6PR7Z h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY24AM3FKV7EE : ¬(TopologyByExample.RigidSpace (spGJQGBEJUVKVB)) := by
  have h698 : ((TopologyByExample.RigidSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h697 : ¬(TopologyByExample.RigidSpace (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spGJQGBEJUVKVB)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) factQZ6QLJ2E523Q h698
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5JQEKKMY74IJ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGJQGBEJUVKVB)) := by
  have h700 : ((TopologyByExample.FiniteHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h699 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spGJQGBEJUVKVB)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factPCZV5UHOKDFN h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6Z2MXRJA4BAO : ¬(TopologyByExample.CountableHomeomorphismGroup (spGJQGBEJUVKVB)) := by
  have h702 : ((TopologyByExample.CountableHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h701 : ¬(TopologyByExample.CountableHomeomorphismGroup (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.CountableHomeomorphismGroup (spGJQGBEJUVKVB)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factGO33QBL52SBC h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQIWF6KNARBQJ : TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB) := by
  have h704 : ((TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h703 : TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB) := propLogicKYWSBY647C7G (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factORUPVBA3MSB2 h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDQMFNEBODAUY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) := by
  have h706 : ((TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h705 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) factQEVLZX5V6RIB h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD3MHLL2A5VG2 : ¬(TopologyByExample.CompactOpenHomeoGroup (spGJQGBEJUVKVB)) := by
  have h708 : ((TopologyByExample.CompactOpenHomeoGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spGJQGBEJUVKVB)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X))
  have h707 : ¬(TopologyByExample.CompactOpenHomeoGroup (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.CompactOpenHomeoGroup (spGJQGBEJUVKVB)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) factNXVAM5TB4US3 h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHF7BEEP2MFZA : TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB) := by
  have h711 : (((TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-has-closed-point» (X := X) : ((TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB))))
  have h710 : TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB)) h711
  exact h710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPS62UUEFSH7X : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h715 : (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.d-space-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h714 : ¬(TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicPO62FX7M2V75 (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) factYOFHPSW7ODOQ fact6XLJLNNENMY6 h715
  exact h714
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTK6PN57CSN3A : ¬(TopologyByExample.DSpace (spGJQGBEJUVKVB)) := by
  have h716 : ((TopologyByExample.DSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-d-space» (X := X) : (TopologyByExample.DSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h713 : ¬(TopologyByExample.DSpace (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.DSpace (spGJQGBEJUVKVB)) (TopologyByExample.DSpace TopologyByExample.Spaces.RealLayeredSpace.X) factPS62UUEFSH7X h716
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factERXOLVMKCKQU : ¬(T1Space (spGJQGBEJUVKVB)) := by
  have h717 : (T1Space (spGJQGBEJUVKVB)) → (TopologyByExample.DSpace (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1
    let : T1Space (spGJQGBEJUVKVB) := h1
    exact («conditional_rule.t1-implies-d-space» (X := X) : TopologyByExample.DSpace (spGJQGBEJUVKVB))
  have h712 : ¬(T1Space (spGJQGBEJUVKVB)) := propLogicBTI3WTX5LYSO (TopologyByExample.DSpace (spGJQGBEJUVKVB)) (T1Space (spGJQGBEJUVKVB)) factTK6PN57CSN3A h717
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIUUVSCPNUYVZ : ¬(TopologyByExample.HomogeneousSpace (spGJQGBEJUVKVB)) := by
  have h718 : (TopologyByExample.HomogeneousSpace (spGJQGBEJUVKVB)) → (TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB)) → (T1Space (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spGJQGBEJUVKVB) := h1
    let : TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB) := h2
    exact («conditional_rule.homogeneous-has-closed-point-implies-t1» (X := X) : T1Space (spGJQGBEJUVKVB))
  have h709 : ¬(TopologyByExample.HomogeneousSpace (spGJQGBEJUVKVB)) := propLogicYBXLQPAK6EFF (TopologyByExample.HasClosedPoint (spGJQGBEJUVKVB)) (TopologyByExample.HomogeneousSpace (spGJQGBEJUVKVB)) (T1Space (spGJQGBEJUVKVB)) factHF7BEEP2MFZA factERXOLVMKCKQU h718
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3Z4EPCODDCU7 : ¬(TopologyByExample.BihomogeneousSpace (spGJQGBEJUVKVB)) := by
  have h720 : (TopologyByExample.BihomogeneousSpace (spGJQGBEJUVKVB)) → (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) → (TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spGJQGBEJUVKVB) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB))
  have h719 : ¬(TopologyByExample.BihomogeneousSpace (spGJQGBEJUVKVB)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) (TopologyByExample.BihomogeneousSpace (spGJQGBEJUVKVB)) (TopologyByExample.TorsionHomeomorphismGroup (spGJQGBEJUVKVB)) factQIWF6KNARBQJ factDQMFNEBODAUY h720
  exact h719
private theorem factXV7P7B7YL4BZ : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factE4VKMJRKNNDD : ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h725 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X)
  have h724 : ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X := propLogicOVQ5B3QYRHE2 (ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X) (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) factXV7P7B7YL4BZ h725
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV4S5BEVSTZ5F : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h728 : (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h727 : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factXV7P7B7YL4BZ h728
  exact h727
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR4F4TGWOPQDO : ¬(ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h729 : (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := X) : PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h726 : ¬(ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic35ABAMOZBBM3 (LocallyConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (PerfectlyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) (ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X) factV4S5BEVSTZ5F factIARIUYXPV3AR h729
  exact h726
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJMWTTACYCLR3 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h730 : (ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := X) : ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h723 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogicZZGHTQPGM6GV (ExtremallyDisconnected TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X) (ZeroDimensionalSpace TopologyByExample.Spaces.RealLayeredSpace.X) factE4VKMJRKNNDD factR4F4TGWOPQDO h730
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3HJGAKEHJULO : ¬(TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) := by
  have h731 : (((TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) → (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-semiregular-subspace» (X := X) : ((TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) → (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X)))
  have h722 : ¬(TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) := propLogicFMFBO3QBI4TO (TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) (TopologyByExample.SemiregularSpace TopologyByExample.Spaces.RealLayeredSpace.X) factJMWTTACYCLR3 h731
  exact h722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFBK2D4G4JQ3X : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGJQGBEJUVKVB)) := by
  have h732 : (TopologyByExample.StronglyTwoHomogeneousSpace (spGJQGBEJUVKVB)) → (¬(T1Space (spGJQGBEJUVKVB))) → (TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spGJQGBEJUVKVB) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := X) (h2 := h2) : TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB))
  have h721 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGJQGBEJUVKVB)) := propLogicMOXRQAPASZVF (TopologyByExample.SemiregularSpace (spGJQGBEJUVKVB)) (TopologyByExample.StronglyTwoHomogeneousSpace (spGJQGBEJUVKVB)) (T1Space (spGJQGBEJUVKVB)) factERXOLVMKCKQU fact3HJGAKEHJULO h732
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMBH7472LBAYG : TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB) := by
  have h735 : (((TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB))))
  have h734 : TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB)) h735
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX5BXJZJH3CBM : ¬(Finite (spGJQGBEJUVKVB)) := by
  have h737 : ((Finite (spGJQGBEJUVKVB)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finite» (X := X) : (Finite (spGJQGBEJUVKVB)) ↔ (Finite TopologyByExample.Spaces.RealLayeredSpace.X))
  have h736 : ¬(Finite (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (Finite (spGJQGBEJUVKVB)) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact3IAXZEGLEQAL h737
  exact h736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4UGVBM2QYRNP : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGJQGBEJUVKVB)) := by
  have h738 : (TopologyByExample.UniquelyHomogeneousSpace (spGJQGBEJUVKVB)) → (TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB)) → (Finite (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spGJQGBEJUVKVB) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spGJQGBEJUVKVB))
  have h733 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGJQGBEJUVKVB)) := propLogic4Y7JZ2XRXGXJ (Finite (spGJQGBEJUVKVB)) (TopologyByExample.HomeomorphismFixedPointProperty (spGJQGBEJUVKVB)) (TopologyByExample.UniquelyHomogeneousSpace (spGJQGBEJUVKVB)) factMBH7472LBAYG factX5BXJZJH3CBM h738
  exact h733
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCWYCUC6R3C2B : TopologyByExample.FinitelyManyOrbitsSpace (spGJQGBEJUVKVB) := by
  have h740 : ((TopologyByExample.FinitelyManyOrbitsSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h739 : TopologyByExample.FinitelyManyOrbitsSpace (spGJQGBEJUVKVB) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spGJQGBEJUVKVB)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) factRFUVA66ZVZ2L h740
  exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEGMXJR5B25QG : CompactSpace (spGJQGBEJUVKVB) := by
  have h743 : (((CompactSpace (spGJQGBEJUVKVB)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-compact» (X := X) : ((CompactSpace (spGJQGBEJUVKVB))))
  have h742 : CompactSpace (spGJQGBEJUVKVB) := propLogicQ2XXCAEDUIB6 (CompactSpace (spGJQGBEJUVKVB)) h743
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPJRA2BTDGGZD : T0Space (spGJQGBEJUVKVB) := by
  have h745 : ((T0Space (spGJQGBEJUVKVB)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-t0» (X := X) : (T0Space (spGJQGBEJUVKVB)) ↔ (T0Space TopologyByExample.Spaces.RealLayeredSpace.X))
  have h744 : T0Space (spGJQGBEJUVKVB) := propLogicKYWSBY647C7G (T0Space (spGJQGBEJUVKVB)) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 h745
  exact h744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGKMYAG7C6E6L : ¬(TopologyByExample.OpenOrbitsSpace (spGJQGBEJUVKVB)) := by
  have h746 : (CompactSpace (spGJQGBEJUVKVB)) → (T0Space (spGJQGBEJUVKVB)) → (TopologyByExample.OpenOrbitsSpace (spGJQGBEJUVKVB)) → (T1Space (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2 h3
    let : CompactSpace (spGJQGBEJUVKVB) := h1
    let : T0Space (spGJQGBEJUVKVB) := h2
    let : TopologyByExample.OpenOrbitsSpace (spGJQGBEJUVKVB) := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space (spGJQGBEJUVKVB))
  have h741 : ¬(TopologyByExample.OpenOrbitsSpace (spGJQGBEJUVKVB)) := propLogic2VY7WH4Z3PC5 (CompactSpace (spGJQGBEJUVKVB)) (TopologyByExample.OpenOrbitsSpace (spGJQGBEJUVKVB)) (T0Space (spGJQGBEJUVKVB)) (T1Space (spGJQGBEJUVKVB)) factEGMXJR5B25QG factPJRA2BTDGGZD factERXOLVMKCKQU h746
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHEEDJAVTL4WV : ¬(TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) := by
  have h750 : ((TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h749 : ¬(TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.RealLayeredSpace.X) factLHOJE7CKRA5D h750
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDZOFV7XU2GQZ : ¬(DiscreteTopology (spGJQGBEJUVKVB)) := by
  have h751 : (DiscreteTopology (spGJQGBEJUVKVB)) → (TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1
    let : DiscreteTopology (spGJQGBEJUVKVB) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB))
  have h748 : ¬(DiscreteTopology (spGJQGBEJUVKVB)) := propLogicHSOW4744KAQM (DiscreteTopology (spGJQGBEJUVKVB)) (TopologyByExample.ScatteredSpace (spGJQGBEJUVKVB)) factHEEDJAVTL4WV h751
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBBL6OBVZPHD7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGJQGBEJUVKVB)) := by
  have h752 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spGJQGBEJUVKVB)) → (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) → (T0Space (spGJQGBEJUVKVB)) → (DiscreteTopology (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spGJQGBEJUVKVB) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB) := h2
    let : T0Space (spGJQGBEJUVKVB) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (spGJQGBEJUVKVB))
  have h747 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGJQGBEJUVKVB)) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) (DiscreteTopology (spGJQGBEJUVKVB)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spGJQGBEJUVKVB)) (T0Space (spGJQGBEJUVKVB)) factQIWF6KNARBQJ factPJRA2BTDGGZD factDZOFV7XU2GQZ h752
  exact h747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factONRVGLIVDN3J : TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB) := by
  have h755 : ((TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-separable» (X := X) : (TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB)) ↔ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h754 : TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB) := propLogicKYWSBY647C7G (TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) factJTK2GMT2IQAM h755
  exact h754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV2X3S37ACRKB : ¬(Countable (spGJQGBEJUVKVB)) := by
  have h757 : ((Countable (spGJQGBEJUVKVB)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-countable» (X := X) : (Countable (spGJQGBEJUVKVB)) ↔ (Countable TopologyByExample.Spaces.RealLayeredSpace.X))
  have h756 : ¬(Countable (spGJQGBEJUVKVB)) := propLogic65OWCPMFE6TS (Countable (spGJQGBEJUVKVB)) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) factOOQUC7URSG7J h757
  exact h756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFB7LPCNUSMVF : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGJQGBEJUVKVB)) := by
  have h758 : (TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB)) → (TopologyByExample.CountableDenseHomogeneousSpace (spGJQGBEJUVKVB)) → (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) → (Countable (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2 h3
    let : TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace (spGJQGBEJUVKVB) := h2
    let : TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB) := h3
    exact («conditional_rule.separable-cdh-abelian-implies-countable» (X := X) : Countable (spGJQGBEJUVKVB))
  have h753 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGJQGBEJUVKVB)) := propLogic5BCOJZKOQKEX (TopologyByExample.AbelianHomeomorphismGroup (spGJQGBEJUVKVB)) (Countable (spGJQGBEJUVKVB)) (TopologyByExample.CountableDenseHomogeneousSpace (spGJQGBEJUVKVB)) (TopologicalSpace.SeparableSpace (spGJQGBEJUVKVB)) factONRVGLIVDN3J factQIWF6KNARBQJ factV2X3S37ACRKB h758
  exact h753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7EVOYCN23AJY : LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h763 : (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.alexandrov-implies-locally-path-connected» (X := X) : LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h762 : LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic2ONNXVYZFURY (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factC3H3XHHUVJP4 h763
  exact h762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4RMJURMP5LY4 : LocallyPathConnectedSpace (spGJQGBEJUVKVB) := by
  have h764 : ((LocallyPathConnectedSpace (spGJQGBEJUVKVB)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-locally-path-connected» (X := X) : (LocallyPathConnectedSpace (spGJQGBEJUVKVB)) ↔ (LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X))
  have h761 : LocallyPathConnectedSpace (spGJQGBEJUVKVB) := propLogicKYWSBY647C7G (LocallyPathConnectedSpace (spGJQGBEJUVKVB)) (LocallyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact7EVOYCN23AJY h764
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2SYSMZWW6FPD : ¬(TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) := by
  have h766 : (((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.ArcConnectedSpace (spGJQGBEJUVKVB)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-locally-arc-connected» (X := X) : ((TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.ArcConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB))) ∧ ((TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.ArcConnectedSpace (spGJQGBEJUVKVB))))
  have h765 : ¬(TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) := propLogicDTGWMEEG6FMV (TopologyByExample.ArcConnectedSpace (spGJQGBEJUVKVB)) (TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) (TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) factH2VVRYUFPPA2 h766
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX44VOJ2OOUBG : ¬(T2Space (spGJQGBEJUVKVB)) := by
  have h767 : (T2Space (spGJQGBEJUVKVB)) → (LocallyPathConnectedSpace (spGJQGBEJUVKVB)) → (TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2
    let : T2Space (spGJQGBEJUVKVB) := h1
    let : LocallyPathConnectedSpace (spGJQGBEJUVKVB) := h2
    exact («conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := X) : TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB))
  have h760 : ¬(T2Space (spGJQGBEJUVKVB)) := propLogic4Y7JZ2XRXGXJ (TopologyByExample.LocallyArcConnectedSpace (spGJQGBEJUVKVB)) (LocallyPathConnectedSpace (spGJQGBEJUVKVB)) (T2Space (spGJQGBEJUVKVB)) fact4RMJURMP5LY4 fact2SYSMZWW6FPD h767
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2EGJTOAKWP5N : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGJQGBEJUVKVB)) := by
  have h768 : (T0Space (spGJQGBEJUVKVB)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spGJQGBEJUVKVB)) → (T2Space (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1 h2
    let : T0Space (spGJQGBEJUVKVB) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spGJQGBEJUVKVB) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spGJQGBEJUVKVB))
  have h759 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGJQGBEJUVKVB)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spGJQGBEJUVKVB)) (T0Space (spGJQGBEJUVKVB)) (T2Space (spGJQGBEJUVKVB)) factPJRA2BTDGGZD factX44VOJ2OOUBG h768
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMDEP6FZAMAOZ : PreconnectedSpace (spGJQGBEJUVKVB) := by
  have h770 : (((PreconnectedSpace (spGJQGBEJUVKVB)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-connected» (X := X) : ((PreconnectedSpace (spGJQGBEJUVKVB))))
  have h769 : PreconnectedSpace (spGJQGBEJUVKVB) := propLogicQ2XXCAEDUIB6 (PreconnectedSpace (spGJQGBEJUVKVB)) h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCYBKLYOXREBU : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h774 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h773 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic45JJHDLPM3R5 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) factCU6LHEQOWAB3 factC3H3XHHUVJP4 factOOQUC7URSG7J h774
  exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXO6VQFZD673F : ¬(TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) := by
  have h775 : (((TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    exact («conditional_rule.open-extension-sigma-locally-finite-base» (X := X) : ((TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ ((SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB))))
  have h772 : ¬(TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) := propLogic5ZRIUPBRTMDM (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) factCYBKLYOXREBU h775
  exact h772
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact25RKHUCMVZMM : ¬(TopologicalSpace.MetrizableSpace (spGJQGBEJUVKVB)) := by
  have h776 : (TopologicalSpace.MetrizableSpace (spGJQGBEJUVKVB)) → (TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) := by
    clear * -
    let X : Type _ := spGJQGBEJUVKVB
    intro h1
    let : TopologicalSpace.MetrizableSpace (spGJQGBEJUVKVB) := h1
    exact («conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := X) : TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB))
  have h771 : ¬(TopologicalSpace.MetrizableSpace (spGJQGBEJUVKVB)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spGJQGBEJUVKVB)) (TopologyByExample.SigmaLocallyFiniteBase (spGJQGBEJUVKVB)) factXO6VQFZD673F h776
  exact h771
private theorem factKCUFKBMHFXSK : ¬(TopologyByExample.RigidSpace (spP7D75XENPS2U)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h781 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h781
  have h780 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h781
    exact (inferInstance))
  exact h780
private theorem factCWRJXMTBFQPZ : TopologyByExample.FiniteHomeomorphismGroup (spP7D75XENPS2U) :=
  have _h782 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h783 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicFGIVXA4EXIYB _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factVVDGSHEDHXAW Shared00.factTS3VGRYKRB63 Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factNDXQWVBODKJ4 : TopologyByExample.CountableHomeomorphismGroup (spP7D75XENPS2U) :=
  have _h786 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h787 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factY2JJ42KV6553 Shared00.factO4F3HPVC3DI7 Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact476FPWQKBCG2 : TopologyByExample.AbelianHomeomorphismGroup (spP7D75XENPS2U) :=
  have _h790 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h791 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.fact63YOKCFWM37N Shared00.factVUS2JXEP5C2Q Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact266JESSGFZFH : TopologyByExample.TorsionHomeomorphismGroup (spP7D75XENPS2U) :=
  have _h794 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h795 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicGBWBT2LMWUJE _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factIOQ6Q43AIWP6 Shared00.factDDGRKHXCHTX2 Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factT5S2WIGSBBLN : TopologyByExample.CompactOpenHomeoGroup (spP7D75XENPS2U) :=
  have _h798 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h799 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factR2C7GIIIXY3Z Shared00.factEOTKRTHPXSIE Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factT4BXGWL62UCT : ¬(TopologyByExample.HomogeneousSpace (spP7D75XENPS2U)) :=
  have _h802 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h803 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared00.factZ3ROQCLJ63DT Shared00.factYQBSQFWHFF4H («conditional_rule.sum-mismatch-not-homogeneous» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factFJ4UEPV5I5XF : T0Space (spP7D75XENPS2U) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKP2X2MM4NWXY Shared00.fact6J6AB4EJOSYN («conditional_rule.sum-t0» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact4B2EQ7OGXD7A : ¬(T1Space (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factP4GFTUJCGUGC («conditional_rule.sum-t1» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factXNB6YQGVUCPV : ¬(TopologyByExample.BihomogeneousSpace (spP7D75XENPS2U)) :=
  propLogicNXLAYIACK4BU _ _ _ factFJ4UEPV5I5XF fact4B2EQ7OGXD7A (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spP7D75XENPS2U)))
private theorem factXIMBBHUT5O73 : ¬(TopologyByExample.SemiregularSpace (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVYTWD7DD2G2Q («conditional_rule.sum-semiregular» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factCTHNLVICF3FH : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spP7D75XENPS2U)) :=
  propLogicMOXRQAPASZVF _ _ _ fact4B2EQ7OGXD7A factXIMBBHUT5O73 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spP7D75XENPS2U)) (h2 := h2))
private theorem fact76NWJGVMCEBJ : ¬(PreconnectedSpace (spP7D75XENPS2U)) :=
  have _h817 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h818 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factWPJRSNPVI65A : ¬(DiscreteTopology (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factEP43X7FUS7WX («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factYGXU6N3LNY2H : ¬(TopologyByExample.UniquelyHomogeneousSpace (spP7D75XENPS2U)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact76NWJGVMCEBJ factWPJRSNPVI65A (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spP7D75XENPS2U)) (h2 := h2))
private theorem factFLGZ5PZJEECQ : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spP7D75XENPS2U)) :=
  have _h824 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h825 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factB3BM5OBHFZXW Shared00.fact4SQXT4WFTJOB («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factQ2STBEH4BZP3 : ¬(TopologyByExample.OpenOrbitsSpace (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factOBPQDXOOEFL7 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factFAUBMXEVSLRK : TopologyByExample.HomeomorphismFixedPointProperty (spP7D75XENPS2U) :=
  have _h830 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h831 : Nonempty (Topology.WithUpper ℕ) := conditionRNG5JAPE2NLA
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factZKXEGNCDF6AW Shared00.factB3BM5OBHFZXW («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factPETF7VFADUBB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDXAEVN2CUJIK («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factROMUGF62FBYX : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spP7D75XENPS2U)) :=
  propLogic32KA62QMV477 _ _ _ _ _ _ _ Shared00.factXPUREMU64WBM Shared00.factRZWHITGI7DSG Shared00.factG53ZYRBW6B3R Shared00.factEP43X7FUS7WX («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factGUT377KXGEB5 : ¬(CompletelyRegularSpace (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factANESE6XELUI2 («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem fact2S5HMMJXSW6H : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spP7D75XENPS2U)) :=
  propLogicHSOW4744KAQM _ _ factGUT377KXGEB5 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spP7D75XENPS2U)))
private theorem factKQQMJ7ANOW4M : ¬(T2Space (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDTRVG5C5L56X («conditional_rule.sum-t2» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factGXDTYJFRW6L6 : CompactSpace (spP7D75XENPS2U) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDQORMFDCDOSA Shared00.factE6JDVBMRUZZL («conditional_rule.sum-compact» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factJEUNHCML3MTP : ¬(TopologicalSpace.MetrizableSpace (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZ5MJHZ4BVFKG («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factCVDYWFMVTX75 : ¬(Finite (spP7D75XENPS2U)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCBIGCUGCEZEU («conditional_rule.sum-finite» (X := (Bool)) (Y := (Topology.WithUpper ℕ)))
private theorem factNOE2H2A5NSGZ : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CountableUltrafilterGroup := TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
private theorem factSP4GIJGTWBOJ : TopologyByExample.BihomogeneousSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogic2ONNXVYZFURY _ _ factNOE2H2A5NSGZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factQBJNY7QA36LQ : TopologyByExample.HomogeneousSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogic2ONNXVYZFURY _ _ factSP4GIJGTWBOJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factBE3YN7GQZ7WP : ¬(DiscreteTopology TopologyByExample.CountableUltrafilterGroup) := TopologyByExample.CountableUltrafilterGroup.not_discreteTopology
private theorem factARJREODHILIC : ¬(Subsingleton TopologyByExample.CountableUltrafilterGroup) :=
  propLogicBTI3WTX5LYSO _ _ factBE3YN7GQZ7WP (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factRUDFPNKV7IBR : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicZZGHTQPGM6GV _ _ _ factQBJNY7QA36LQ factARJREODHILIC (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem fact2NRXMUSEMENH : T2Space TopologyByExample.CountableUltrafilterGroup := TopologyByExample.CountableUltrafilterGroup.t2Space
private theorem factIXUMR45O24M5 : T1Space TopologyByExample.CountableUltrafilterGroup :=
  propLogicOVQ5B3QYRHE2 _ _ fact2NRXMUSEMENH (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factERTSA74MC2ZU : TopologyByExample.OpenOrbitsSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogic2ONNXVYZFURY _ _ factQBJNY7QA36LQ (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factOQPFZNPNSHH4 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup) :=
  propLogicDRNRPNYXGKFJ _ _ _ _ factIXUMR45O24M5 factERTSA74MC2ZU factBE3YN7GQZ7WP (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factQDSB324OH4J5 : Countable TopologyByExample.CountableUltrafilterGroup := TopologyByExample.CountableUltrafilterGroup.countable
private theorem factH7VS4W2TWMC6 : CompletelyRegularSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogic2ONNXVYZFURY _ _ factNOE2H2A5NSGZ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factXD6ZWKRAOYAS : ZeroDimensionalSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogicIRMZMUXRMMDI _ _ _ factQDSB324OH4J5 factH7VS4W2TWMC6 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factVMQIBA4YFDQC : T0Space TopologyByExample.CountableUltrafilterGroup :=
  propLogicOVQ5B3QYRHE2 _ _ factIXUMR45O24M5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factDIVGZIGR2SEH : TotallySeparatedSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogicILAKSUV5ZV37 _ _ _ factXD6ZWKRAOYAS factVMQIBA4YFDQC (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factGCOJ7YQST3GI : ¬(AlexandrovDiscrete TopologyByExample.CountableUltrafilterGroup) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factIXUMR45O24M5 factBE3YN7GQZ7WP (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factPRDU3N3CDQNE : ¬(Finite TopologyByExample.CountableUltrafilterGroup) :=
  propLogicBTI3WTX5LYSO _ _ factGCOJ7YQST3GI (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factJFARPK7KL5VW : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup) :=
  propLogicWPS4JJWWGAEQ _ _ _ _ factDIVGZIGR2SEH factQBJNY7QA36LQ factPRDU3N3CDQNE (fun _ _ _ ↦ «conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factKCIIO6KBGZTP : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogicILAKSUV5ZV37 _ _ _ factXD6ZWKRAOYAS factERTSA74MC2ZU (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factLHI7NMNJ6HEC : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup) :=
  propLogicZYMMWGFEU2BH _ _ _ _ factKCIIO6KBGZTP factVMQIBA4YFDQC factBE3YN7GQZ7WP (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem fact6EDD6TWCBPGV : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup) :=
  propLogicKOVK2WMUSBS6 _ _ _ _ _ factQDSB324OH4J5 fact2NRXMUSEMENH factKCIIO6KBGZTP factPRDU3N3CDQNE (fun _ _ _ _ ↦ «conditional_rule.countable-t2-slh-torsion-implies-finite» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factVOINQ7NE5SJU : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CountableUltrafilterGroup) := TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
private theorem factMWMMZA2PLK5L : HereditarilyLindelofSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogic2ONNXVYZFURY _ _ factQDSB324OH4J5 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factVXTGTHRYIFXA : TopologyByExample.AnticompactSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogicRLQDD5UWMMFO _ _ _ factVOINQ7NE5SJU factMWMMZA2PLK5L (fun h1 _ ↦ «conditional_rule.hereditarily-lindelof-no-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.CountableUltrafilterGroup)) (h1 := h1))
private theorem fact7FTHWIFGQIXF : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factVXTGTHRYIFXA factIXUMR45O24M5 factBE3YN7GQZ7WP (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem fact2QDQD3MUZOX6 : ¬(LocallyCompactSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicHSOW4744KAQM _ _ fact7FTHWIFGQIXF (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factSVBTTRTHPIBL : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CountableUltrafilterGroup) :=
  propLogicDO3MC2H3PK2H _ _ _ _ factDIVGZIGR2SEH factQBJNY7QA36LQ fact2QDQD3MUZOX6 (fun _ _ _ ↦ «conditional_rule.totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem fact367AXADEIZAL : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogicILAKSUV5ZV37 _ _ _ factDIVGZIGR2SEH factQBJNY7QA36LQ (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem fact7VQOY2JB43S6 : ¬(PreirreducibleSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact2NRXMUSEMENH factARJREODHILIC (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factXPY23SR3DVF4 : ¬(IndiscreteTopology TopologyByExample.CountableUltrafilterGroup) :=
  propLogicBTI3WTX5LYSO _ _ fact7VQOY2JB43S6 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factQVPVSZHYETRX : ¬(PreconnectedSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXD6ZWKRAOYAS factXPY23SR3DVF4 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factESW34VOH77EW : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicLWJE4IVQAAPA _ _ _ factQVPVSZHYETRX factBE3YN7GQZ7WP (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.CountableUltrafilterGroup)) (h2 := h2))
private theorem factBDMUHAPPTUCV : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CountableUltrafilterGroup :=
  propLogicOVQ5B3QYRHE2 _ _ factQBJNY7QA36LQ (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factT4TNPVYZZ734 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CountableUltrafilterGroup) :=
  propLogicZZGHTQPGM6GV _ _ _ factNOE2H2A5NSGZ factARJREODHILIC (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factIMCTFKQHXQYI : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicIILMPSK7RW6E _ _ _ factQDSB324OH4J5 factBE3YN7GQZ7WP (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.CountableUltrafilterGroup)) (h2 := h2))
private theorem factFCH3VPW5FF3J : ¬(CompactSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicHSOW4744KAQM _ _ fact7FTHWIFGQIXF (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableUltrafilterGroup)))
private theorem factAR52VCKGTSB5 : ¬(FirstCountableTopology TopologyByExample.CountableUltrafilterGroup) :=
  propLogicMOXRQAPASZVF _ _ _ factVOINQ7NE5SJU factGCOJ7YQST3GI (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.CountableUltrafilterGroup)) (h2 := h2))
private theorem fact4VG77DYEIXNW : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableUltrafilterGroup) :=
  propLogicBTI3WTX5LYSO _ _ factAR52VCKGTSB5 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableUltrafilterGroup)))
-- 00000100000000001100100: sum(two-rigid-dendrites, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨factD6VS4KLUUTHM, factUTSKXFQES4JM, fact5JVU7V3LN2AC, factWAYEWVP7MH7S, factF6FYI5SEK4F5, factJKKZCV7CAGVP, factEH3KTTPDM77I, factQ6MFCWGPAL5P, factCENPDEGMK5SA, factMREMUTAXGKO5, fact7FZUIQ7UR6H5, factFI7PJJ6OUV6P, fact5J4BPTVSZWVO, factHR2PZFTJJIZM, factIOLSSAGJ7ROS, factYW3NI74ITVZK, factZ2MZBA75QGIC, factECSNRWDXASN5, factCVHHS45CVDIR, fact6JXD44QINTTC, fact2HEUZX4FMCCW, factLBFUHC4ICSYN, factQFOOZI4QFIRG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  Core.mk_realises 1245216 (dec_false factD6VS4KLUUTHM) (dec_false factUTSKXFQES4JM) (dec_false fact5JVU7V3LN2AC) (dec_false factWAYEWVP7MH7S) (dec_false factF6FYI5SEK4F5) (dec_true factJKKZCV7CAGVP) (dec_false factEH3KTTPDM77I) (dec_false factQ6MFCWGPAL5P) (dec_false factCENPDEGMK5SA) (dec_false factMREMUTAXGKO5) (dec_false fact7FZUIQ7UR6H5) (dec_false factFI7PJJ6OUV6P) (dec_false fact5J4BPTVSZWVO) (dec_false factHR2PZFTJJIZM) (dec_false factIOLSSAGJ7ROS) (dec_false factYW3NI74ITVZK) (dec_true factZ2MZBA75QGIC) (dec_true factECSNRWDXASN5) (dec_false factCVHHS45CVDIR) (dec_false fact6JXD44QINTTC) (dec_true fact2HEUZX4FMCCW) (dec_false factLBFUHC4ICSYN) (dec_false factQFOOZI4QFIRG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1245216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, factAN7NXBBBEETZ, realises6⟩
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared00.factRHOQJCC7R4IO, Shared00.factKRZ7YSPDVLIO, Shared00.factFITWG6JSBWWP, Shared00.factH5K62LYUTHVU, Shared00.factATAFY2U5HCXZ, Shared00.fact7CFA3XEKTBXX, Shared00.factHGPMQ6ALBPPA, Shared00.factDK2VU2T23QOX, factBDIO5CAMVCXU, factECCDRE7LBHV6, Shared00.factMBKX3KC6WEL3, Shared00.factNAWIMDTG2VVS, Shared00.factGFKFR5NLJZ3A, Shared00.fact6HY7KDKBXEKP, Shared00.fact5KWQUD5MS5TH, Shared00.factXOBO2ILNO2ST, Shared00.factJLP57V5TYRIU, Shared00.factSKNEE3JBF5W7, Shared00.factVFGF4EY7LHEF, Shared00.factXTPYIX4NOJ7A, Shared00.fact3PQJRGBLGRZY, Shared00.factRSWT63ZE73VV, Shared00.fact4Z7JRZS7IMMT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared00.factRHOQJCC7R4IO) (dec_false Shared00.factKRZ7YSPDVLIO) (dec_false Shared00.factFITWG6JSBWWP) (dec_false Shared00.factH5K62LYUTHVU) (dec_false Shared00.factATAFY2U5HCXZ) (dec_true Shared00.fact7CFA3XEKTBXX) (dec_true Shared00.factHGPMQ6ALBPPA) (dec_true Shared00.factDK2VU2T23QOX) (dec_true factBDIO5CAMVCXU) (dec_false factECCDRE7LBHV6) (dec_true Shared00.factMBKX3KC6WEL3) (dec_true Shared00.factNAWIMDTG2VVS) (dec_false Shared00.factGFKFR5NLJZ3A) (dec_true Shared00.fact6HY7KDKBXEKP) (dec_true Shared00.fact5KWQUD5MS5TH) (dec_true Shared00.factXOBO2ILNO2ST) (dec_true Shared00.factJLP57V5TYRIU) (dec_true Shared00.factSKNEE3JBF5W7) (dec_false Shared00.factVFGF4EY7LHEF) (dec_false Shared00.factXTPYIX4NOJ7A) (dec_true Shared00.fact3PQJRGBLGRZY) (dec_true Shared00.factRSWT63ZE73VV) (dec_false Shared00.fact4Z7JRZS7IMMT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared00.fact653MRF5ZY6ZJ, realises26⟩
-- 01111100000000001110100: two-rigid-dendrites
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.RigidSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (T1Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (T2Space (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (CompactSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(PreconnectedSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologicalSpace.MetrizableSpace (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) ∧ (¬(DiscreteTopology (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(Finite (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) := ⟨factIWUWUFMEXRVS, factSPFYPMAGQ4JE, factFZDBJHSPQAFU, fact3A5ZGO5XVEYK, factVBU3H7EAKRD2, factMZ4VCYOU4GIB, fact4WC4NRVBDCLR, factBWNZ7PMVKQM3, factPALV72EPYTSU, factLEALS2CQ3QLU, factB23NG4QE56KD, factVSEI77K4JRKM, fact5CEJLQMX5ZZR, factO6HNSU2G7LKO, factLT5G5T75NDS3, factDSALTSWBQUN2, Shared00.factA7O262FVSGHC, Shared00.factWHHTYFLZWBOH, Shared00.factOXEHIDFOABD2, factS2ZAWSDWOUAV, Shared00.factJHXSLHNNIFEL, factUUYRVYLZDV6U, factEIBHFQMH3ASB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite) = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  Core.mk_realises 1507390 (dec_false factIWUWUFMEXRVS) (dec_true factSPFYPMAGQ4JE) (dec_true factFZDBJHSPQAFU) (dec_true fact3A5ZGO5XVEYK) (dec_true factVBU3H7EAKRD2) (dec_true factMZ4VCYOU4GIB) (dec_false fact4WC4NRVBDCLR) (dec_false factBWNZ7PMVKQM3) (dec_false factPALV72EPYTSU) (dec_false factLEALS2CQ3QLU) (dec_false factB23NG4QE56KD) (dec_false factVSEI77K4JRKM) (dec_false fact5CEJLQMX5ZZR) (dec_false factO6HNSU2G7LKO) (dec_false factLT5G5T75NDS3) (dec_false factDSALTSWBQUN2) (dec_true Shared00.factA7O262FVSGHC) (dec_true Shared00.factWHHTYFLZWBOH) (dec_true Shared00.factOXEHIDFOABD2) (dec_false factS2ZAWSDWOUAV) (dec_true Shared00.factJHXSLHNNIFEL) (dec_false factUUYRVYLZDV6U) (dec_false factEIBHFQMH3ASB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1507390 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite), inferInstance, Shared00.fact7GFDSKSVWJPT, realises41⟩
-- 01111100000010000011000: open-extension(two-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)))) := ⟨factPGMNYHHPNSNB, factOHWFCG6KM7H2, factYB6CET7S6PS4, factGECVQPKT2IM2, fact3ZMWO5NIPSUJ, fact3U27KKSN5UBS, factPUURN6RZSN3E, fact3U7G4X3KEIAT, factA4CSYKWZK57D, factRKELW6RQ7MZP, factII4ZSPRCFNV5, factH5XY6MNAKUFT, factUF7C3O2FQC45, factVW6S7ZQ2D2EF, factZD4FJ2B4NSZ5, factWXGB4DMW4GYY, fact2WDAY3HTROUP, factBTIN6FEXZLHX, factW27AFBSXGQD2, factNPIRZHEOKVA5, factC4NIPOOZZEZG, factGTPRXVT5RJU5, factZ2V5NGQC4OZZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) = (fun i ↦ (790590 : Nat).testBit i.val) :=
  Core.mk_realises 790590 (dec_false factPGMNYHHPNSNB) (dec_true factOHWFCG6KM7H2) (dec_true factYB6CET7S6PS4) (dec_true factGECVQPKT2IM2) (dec_true fact3ZMWO5NIPSUJ) (dec_true fact3U27KKSN5UBS) (dec_false factPUURN6RZSN3E) (dec_false fact3U7G4X3KEIAT) (dec_false factA4CSYKWZK57D) (dec_false factRKELW6RQ7MZP) (dec_false factII4ZSPRCFNV5) (dec_false factH5XY6MNAKUFT) (dec_true factUF7C3O2FQC45) (dec_false factVW6S7ZQ2D2EF) (dec_false factZD4FJ2B4NSZ5) (dec_false factWXGB4DMW4GYY) (dec_false fact2WDAY3HTROUP) (dec_false factBTIN6FEXZLHX) (dec_true factW27AFBSXGQD2) (dec_true factNPIRZHEOKVA5) (dec_false factC4NIPOOZZEZG) (dec_false factGTPRXVT5RJU5) (dec_false factZ2V5NGQC4OZZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (790590 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)), inferInstance, fact7JJM3HVNX4DC, realises43⟩
-- 00010010011100000001000: real-layered-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness76 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(T2Space TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)) ∧ (¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X)) := ⟨factQZ6QLJ2E523Q, factPCZV5UHOKDFN, factGO33QBL52SBC, factORUPVBA3MSB2, factQEVLZX5V6RIB, factNXVAM5TB4US3, factV5U6DNR4DFU5, factTOVF6GOZP33D, fact6XERZUOJIP46, fact5EZ67SFXUDXU, factRFUVA66ZVZ2L, factYOFHPSW7ODOQ, factSQ4E6CP4MHI3, factZ7TA5SN35XXZ, factTGZWXOBQLZJW, factD5DEQAKYWQRI, fact6XLJLNNENMY6, factRT2DP3UAYUGQ, factR6WCG22IBOBS, factOKN4H4S7YXKZ, factDCMXDY52A3I2, factTD4CD5CW56L2, fact3IAXZEGLEQAL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises76 : Core.studyRow (TopologyByExample.Spaces.RealLayeredSpace.X) = (fun i ↦ (527944 : Nat).testBit i.val) :=
  Core.mk_realises 527944 (dec_false factQZ6QLJ2E523Q) (dec_false factPCZV5UHOKDFN) (dec_false factGO33QBL52SBC) (dec_true factORUPVBA3MSB2) (dec_false factQEVLZX5V6RIB) (dec_false factNXVAM5TB4US3) (dec_true factV5U6DNR4DFU5) (dec_false factTOVF6GOZP33D) (dec_false fact6XERZUOJIP46) (dec_true fact5EZ67SFXUDXU) (dec_true factRFUVA66ZVZ2L) (dec_true factYOFHPSW7ODOQ) (dec_false factSQ4E6CP4MHI3) (dec_false factZ7TA5SN35XXZ) (dec_false factTGZWXOBQLZJW) (dec_false factD5DEQAKYWQRI) (dec_false fact6XLJLNNENMY6) (dec_false factRT2DP3UAYUGQ) (dec_false factR6WCG22IBOBS) (dec_true factOKN4H4S7YXKZ) (dec_false factDCMXDY52A3I2) (dec_false factTD4CD5CW56L2) (dec_false fact3IAXZEGLEQAL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow76 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (527944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.RealLayeredSpace.X), inferInstance, factCU6LHEQOWAB3, realises76⟩
-- 00000000000010000001000: closed-extension(countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨factPGNCHYD7XZOS, factTEBLG3FBF7ZI, factS4Q2Y5PAQAC5, factF7FLJXUCKNPX, fact6TCMNP5BDIMN, factHWP6AVG4UXTV, factK4SCI2JSQ3F4, factOPQBIE7BZRP6, fact7QE4IDRQ5WJ4, factALA7EQIP5DXK, factGEFUBQ5ET57K, factP6Y2WZJ5BBWW, factNMXMPHBLKIS4, fact5RZAEIWYYIJM, factXDQGS2M5GXQF, factRQXDYD5SANXE, factOPHQOVRDY7XQ, fact5JKX7MNCWDM5, factBYALSSOU3DAU, factZX7J7RQ63VT2, factGSMVYENFDO6Z, factQ4AJVMG4FNGP, factWAPN67GM43CB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false factPGNCHYD7XZOS) (dec_false factTEBLG3FBF7ZI) (dec_false factS4Q2Y5PAQAC5) (dec_false factF7FLJXUCKNPX) (dec_false fact6TCMNP5BDIMN) (dec_false factHWP6AVG4UXTV) (dec_false factK4SCI2JSQ3F4) (dec_false factOPQBIE7BZRP6) (dec_false fact7QE4IDRQ5WJ4) (dec_false factALA7EQIP5DXK) (dec_false factGEFUBQ5ET57K) (dec_false factP6Y2WZJ5BBWW) (dec_true factNMXMPHBLKIS4) (dec_false fact5RZAEIWYYIJM) (dec_false factXDQGS2M5GXQF) (dec_false factRQXDYD5SANXE) (dec_false factOPHQOVRDY7XQ) (dec_false fact5JKX7MNCWDM5) (dec_false factBYALSSOU3DAU) (dec_true factZX7J7RQ63VT2) (dec_false factGSMVYENFDO6Z) (dec_false factQ4AJVMG4FNGP) (dec_false factWAPN67GM43CB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, fact6SVV6OWIPQHQ, realises86⟩
-- 00000000000010100000000: sum(excluded-point-uncountable, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness89 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨factQNOEP5Y6PP2U, factBDRO42PGZFT7, factQJIST6EHREV7, factCIJA2ERM3IEW, factOVKTYRABAVAY, factGVGY23HNUWY6, factVHIIMU564EEL, factK3RC5FPS3ATX, fact2DTO6ZIMLDRX, factSPIGO3TJHVFN, factPP2EGU3RUYVO, factQFOSPOOWXKVO, factCHWUGVYAL4CK, factHK4Y6XBOPEE4, factO2NIH224YXYY, factOZ5HOBRRAWO2, factTUURGTBLPKPF, factNGHLO2BV5P3P, factZZNMZVAZ6TOV, factUEJK3FC6OI3K, factBNSNOTTFACVN, fact5LRFMVCPKEAU, factCFBVDD3KYZ3I⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises89 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (20480 : Nat).testBit i.val) :=
  Core.mk_realises 20480 (dec_false factQNOEP5Y6PP2U) (dec_false factBDRO42PGZFT7) (dec_false factQJIST6EHREV7) (dec_false factCIJA2ERM3IEW) (dec_false factOVKTYRABAVAY) (dec_false factGVGY23HNUWY6) (dec_false factVHIIMU564EEL) (dec_false factK3RC5FPS3ATX) (dec_false fact2DTO6ZIMLDRX) (dec_false factSPIGO3TJHVFN) (dec_false factPP2EGU3RUYVO) (dec_false factQFOSPOOWXKVO) (dec_true factCHWUGVYAL4CK) (dec_false factHK4Y6XBOPEE4) (dec_true factO2NIH224YXYY) (dec_false factOZ5HOBRRAWO2) (dec_false factTUURGTBLPKPF) (dec_false factNGHLO2BV5P3P) (dec_false factZZNMZVAZ6TOV) (dec_false factUEJK3FC6OI3K) (dec_false factBNSNOTTFACVN) (dec_false fact5LRFMVCPKEAU) (dec_false factCFBVDD3KYZ3I)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow89 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (20480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, factQS2PMIXKDZSE, realises89⟩
-- 00000000000010101100000: sum(bridge-tree-balogh, countable-cofinality-ordinals-omega1-omega)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (T1Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (T2Space ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) ∧ (¬(Finite ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))) := ⟨fact6IJG7TFU6A6S, factRXH6AMG5ZAO2, factWVSMXLIUGECV, fact4YOVL25CPRVK, factSR7HKLKZF7WK, factBKMXCFKAC6RE, factRTZEYKTIKQ7A, factNU7RZ6QYWBV5, fact46EH5Q3O2JCH, factHBELCCNT7AHX, factGOTOMMPDM4CK, fact26POYX4CI2BD, factZZOLZAHFDE3T, fact6LVUELKWQKPC, factT5JUDXGHCSWU, factYS3FR4OIURMI, factIX5KUF63DV2I, factPZKF42R66NLH, factZOL3WB3I25TH, fact2LB32MDHRCKW, fact7HF3U2F3YGZ5, factR7GYWAERQ2CV, fact3UFOQ5TCYSMQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) = (fun i ↦ (217088 : Nat).testBit i.val) :=
  Core.mk_realises 217088 (dec_false fact6IJG7TFU6A6S) (dec_false factRXH6AMG5ZAO2) (dec_false factWVSMXLIUGECV) (dec_false fact4YOVL25CPRVK) (dec_false factSR7HKLKZF7WK) (dec_false factBKMXCFKAC6RE) (dec_false factRTZEYKTIKQ7A) (dec_false factNU7RZ6QYWBV5) (dec_false fact46EH5Q3O2JCH) (dec_false factHBELCCNT7AHX) (dec_false factGOTOMMPDM4CK) (dec_false fact26POYX4CI2BD) (dec_true factZZOLZAHFDE3T) (dec_false fact6LVUELKWQKPC) (dec_true factT5JUDXGHCSWU) (dec_false factYS3FR4OIURMI) (dec_true factIX5KUF63DV2I) (dec_true factPZKF42R66NLH) (dec_false factZOL3WB3I25TH) (dec_false fact2LB32MDHRCKW) (dec_false fact7HF3U2F3YGZ5) (dec_false factR7GYWAERQ2CV) (dec_false fact3UFOQ5TCYSMQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (217088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.BridgeProfiles.BaloghOnly) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)), inferInstance, factX6DWZZZJSIBG, realises90⟩
-- 00000100000010000000000: sum(discrete-naturals, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness126 : (¬(TopologyByExample.RigidSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(CompactSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(PreconnectedSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((ℕ) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((ℕ) ⊕ (Topology.WithUpper ℕ)))) := ⟨factOASMXYP7RHNB, factK6VSDHRFEBNE, factG2RAAARWPDDY, factQCYDOIB3WYM2, fact7HF2OYQFJVI2, factUWNNL7QYY52N, factFN4FOVNUZRJA, factZJF7AE7CBU6L, factP3KO3ZXNUNQF, factHHLK7PNOOG56, factKAYODLYLSAN3, fact5KU75QX6DFCX, fact6XWNH64SOI3C, factLAZOKOLTWZY5, factBGBKMAJGPPTC, fact3VTJPIXKHLUJ, factRFREQFV25SZ3, factMG3NGUH6FZTN, factTUXAMRSHGIZB, factFNBZCDGB65RJ, factVSSXZS5T3R57, factIHRN4ET6MCLK, factJJAWTDCCGBY3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises126 : Core.studyRow ((ℕ) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (4128 : Nat).testBit i.val) :=
  Core.mk_realises 4128 (dec_false factOASMXYP7RHNB) (dec_false factK6VSDHRFEBNE) (dec_false factG2RAAARWPDDY) (dec_false factQCYDOIB3WYM2) (dec_false fact7HF2OYQFJVI2) (dec_true factUWNNL7QYY52N) (dec_false factFN4FOVNUZRJA) (dec_false factZJF7AE7CBU6L) (dec_false factP3KO3ZXNUNQF) (dec_false factHHLK7PNOOG56) (dec_false factKAYODLYLSAN3) (dec_false fact5KU75QX6DFCX) (dec_true fact6XWNH64SOI3C) (dec_false factLAZOKOLTWZY5) (dec_false factBGBKMAJGPPTC) (dec_false fact3VTJPIXKHLUJ) (dec_false factRFREQFV25SZ3) (dec_false factMG3NGUH6FZTN) (dec_false factTUXAMRSHGIZB) (dec_false factFNBZCDGB65RJ) (dec_false factVSSXZS5T3R57) (dec_false factIHRN4ET6MCLK) (dec_false factJJAWTDCCGBY3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow126 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4128 : Nat).testBit i.val) :=
  ⟨((ℕ) ⊕ (Topology.WithUpper ℕ)), inferInstance, factMZEI3MKSON45, realises126⟩
-- 00010000001010000001000: closed-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness162 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨fact6BZ4D7JHJHUW, factUDDELF2RG64Y, factVFXDIX47M6HN, factTPIRVBMNADTW, factN537B3AZWYWA, factIPVUZQQ3Y6NA, factXJVE3RVACNID, factMX5JDOUDFWSL, factUDAJH5S6WUJ3, factC6SIIUJDI2LG, factH25ARTU5JCHG, factAZ77YEBKCLMJ, fact62APE4UEYDUW, factVGIY6CN2WBMY, factIBNRS6EYESMB, factZU3TMSDA32T7, factYOP2ZHYWH475, factXU4WPJHMQGPM, factAVFNZP4P3L35, factTYPM7LYIGXPW, factHBALYY32VLEN, factNBEWBQEMHMXB, factW2YZHQVNDYGY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises162 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (529416 : Nat).testBit i.val) :=
  Core.mk_realises 529416 (dec_false fact6BZ4D7JHJHUW) (dec_false factUDDELF2RG64Y) (dec_false factVFXDIX47M6HN) (dec_true factTPIRVBMNADTW) (dec_false factN537B3AZWYWA) (dec_false factIPVUZQQ3Y6NA) (dec_false factXJVE3RVACNID) (dec_false factMX5JDOUDFWSL) (dec_false factUDAJH5S6WUJ3) (dec_false factC6SIIUJDI2LG) (dec_true factH25ARTU5JCHG) (dec_false factAZ77YEBKCLMJ) (dec_true fact62APE4UEYDUW) (dec_false factVGIY6CN2WBMY) (dec_false factIBNRS6EYESMB) (dec_false factZU3TMSDA32T7) (dec_false factYOP2ZHYWH475) (dec_false factXU4WPJHMQGPM) (dec_false factAVFNZP4P3L35) (dec_true factTYPM7LYIGXPW) (dec_false factHBALYY32VLEN) (dec_false factNBEWBQEMHMXB) (dec_false factW2YZHQVNDYGY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow162 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, fact6WY4OEHR7NYJ, realises162⟩
-- 00010000001010000011000: open-extension(real-layered-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness163 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)))) := ⟨factY24AM3FKV7EE, fact5JQEKKMY74IJ, fact6Z2MXRJA4BAO, factQIWF6KNARBQJ, factDQMFNEBODAUY, factD3MHLL2A5VG2, factIUUVSCPNUYVZ, fact3Z4EPCODDCU7, factFBK2D4G4JQ3X, fact4UGVBM2QYRNP, factCWYCUC6R3C2B, factGKMYAG7C6E6L, factMBH7472LBAYG, factBBL6OBVZPHD7, factFB7LPCNUSMVF, fact2EGJTOAKWP5N, factERXOLVMKCKQU, factX44VOJ2OOUBG, factEGMXJR5B25QG, factMDEP6FZAMAOZ, fact25RKHUCMVZMM, factDZOFV7XU2GQZ, factX5BXJZJH3CBM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises163 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)) = (fun i ↦ (791560 : Nat).testBit i.val) :=
  Core.mk_realises 791560 (dec_false factY24AM3FKV7EE) (dec_false fact5JQEKKMY74IJ) (dec_false fact6Z2MXRJA4BAO) (dec_true factQIWF6KNARBQJ) (dec_false factDQMFNEBODAUY) (dec_false factD3MHLL2A5VG2) (dec_false factIUUVSCPNUYVZ) (dec_false fact3Z4EPCODDCU7) (dec_false factFBK2D4G4JQ3X) (dec_false fact4UGVBM2QYRNP) (dec_true factCWYCUC6R3C2B) (dec_false factGKMYAG7C6E6L) (dec_true factMBH7472LBAYG) (dec_false factBBL6OBVZPHD7) (dec_false factFB7LPCNUSMVF) (dec_false fact2EGJTOAKWP5N) (dec_false factERXOLVMKCKQU) (dec_false factX44VOJ2OOUBG) (dec_true factEGMXJR5B25QG) (dec_true factMDEP6FZAMAOZ) (dec_false fact25RKHUCMVZMM) (dec_false factDZOFV7XU2GQZ) (dec_false factX5BXJZJH3CBM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow163 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Spaces.RealLayeredSpace.X)), inferInstance, factPJRA2BTDGGZD, realises163⟩
-- 01111100000010000010000: sum(finite-discrete, right-order-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T1Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(T2Space ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (CompactSpace ((Bool) ⊕ (Topology.WithUpper ℕ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Topology.WithUpper ℕ)))) ∧ (¬(Finite ((Bool) ⊕ (Topology.WithUpper ℕ)))) := ⟨factKCUFKBMHFXSK, factCWRJXMTBFQPZ, factNDXQWVBODKJ4, fact476FPWQKBCG2, fact266JESSGFZFH, factT5S2WIGSBBLN, factT4BXGWL62UCT, factXNB6YQGVUCPV, factCTHNLVICF3FH, factYGXU6N3LNY2H, factFLGZ5PZJEECQ, factQ2STBEH4BZP3, factFAUBMXEVSLRK, factPETF7VFADUBB, factROMUGF62FBYX, fact2S5HMMJXSW6H, fact4B2EQ7OGXD7A, factKQQMJ7ANOW4M, factGXDTYJFRW6L6, fact76NWJGVMCEBJ, factJEUNHCML3MTP, factWPJRSNPVI65A, factCVDYWFMVTX75⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((Bool) ⊕ (Topology.WithUpper ℕ)) = (fun i ↦ (266302 : Nat).testBit i.val) :=
  Core.mk_realises 266302 (dec_false factKCUFKBMHFXSK) (dec_true factCWRJXMTBFQPZ) (dec_true factNDXQWVBODKJ4) (dec_true fact476FPWQKBCG2) (dec_true fact266JESSGFZFH) (dec_true factT5S2WIGSBBLN) (dec_false factT4BXGWL62UCT) (dec_false factXNB6YQGVUCPV) (dec_false factCTHNLVICF3FH) (dec_false factYGXU6N3LNY2H) (dec_false factFLGZ5PZJEECQ) (dec_false factQ2STBEH4BZP3) (dec_true factFAUBMXEVSLRK) (dec_false factPETF7VFADUBB) (dec_false factROMUGF62FBYX) (dec_false fact2S5HMMJXSW6H) (dec_false fact4B2EQ7OGXD7A) (dec_false factKQQMJ7ANOW4M) (dec_true factGXDTYJFRW6L6) (dec_false fact76NWJGVMCEBJ) (dec_false factJEUNHCML3MTP) (dec_false factWPJRSNPVI65A) (dec_false factCVDYWFMVTX75)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (266302 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Topology.WithUpper ℕ)), inferInstance, factFJ4UEPV5I5XF, realises179⟩
-- 00000011101101011100000: countable-ultrafilter-group
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness203 : (¬(TopologyByExample.RigidSpace TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CountableUltrafilterGroup)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.CountableUltrafilterGroup) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.CountableUltrafilterGroup) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.CountableUltrafilterGroup) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.CountableUltrafilterGroup)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CountableUltrafilterGroup) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.CountableUltrafilterGroup) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CountableUltrafilterGroup)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CountableUltrafilterGroup) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableUltrafilterGroup)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CountableUltrafilterGroup) ∧ (T1Space TopologyByExample.CountableUltrafilterGroup) ∧ (T2Space TopologyByExample.CountableUltrafilterGroup) ∧ (¬(CompactSpace TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(PreconnectedSpace TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(DiscreteTopology TopologyByExample.CountableUltrafilterGroup)) ∧ (¬(Finite TopologyByExample.CountableUltrafilterGroup)) := ⟨factRUDFPNKV7IBR, factOQPFZNPNSHH4, factJFARPK7KL5VW, factLHI7NMNJ6HEC, fact6EDD6TWCBPGV, factSVBTTRTHPIBL, factQBJNY7QA36LQ, factSP4GIJGTWBOJ, fact367AXADEIZAL, factESW34VOH77EW, factBDMUHAPPTUCV, factERTSA74MC2ZU, factT4TNPVYZZ734, factKCIIO6KBGZTP, factIMCTFKQHXQYI, factNOE2H2A5NSGZ, factIXUMR45O24M5, fact2NRXMUSEMENH, factFCH3VPW5FF3J, factQVPVSZHYETRX, fact4VG77DYEIXNW, factBE3YN7GQZ7WP, factPRDU3N3CDQNE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises203 : Core.studyRow (TopologyByExample.CountableUltrafilterGroup) = (fun i ↦ (241088 : Nat).testBit i.val) :=
  Core.mk_realises 241088 (dec_false factRUDFPNKV7IBR) (dec_false factOQPFZNPNSHH4) (dec_false factJFARPK7KL5VW) (dec_false factLHI7NMNJ6HEC) (dec_false fact6EDD6TWCBPGV) (dec_false factSVBTTRTHPIBL) (dec_true factQBJNY7QA36LQ) (dec_true factSP4GIJGTWBOJ) (dec_true fact367AXADEIZAL) (dec_false factESW34VOH77EW) (dec_true factBDMUHAPPTUCV) (dec_true factERTSA74MC2ZU) (dec_false factT4TNPVYZZ734) (dec_true factKCIIO6KBGZTP) (dec_false factIMCTFKQHXQYI) (dec_true factNOE2H2A5NSGZ) (dec_true factIXUMR45O24M5) (dec_true fact2NRXMUSEMENH) (dec_false factFCH3VPW5FF3J) (dec_false factQVPVSZHYETRX) (dec_false fact4VG77DYEIXNW) (dec_false factBE3YN7GQZ7WP) (dec_false factPRDU3N3CDQNE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow203 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (241088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CountableUltrafilterGroup), inferInstance, factVMQIBA4YFDQC, realises203⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
