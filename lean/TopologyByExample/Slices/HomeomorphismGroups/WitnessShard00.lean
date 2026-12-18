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
public import TopologyByExample.Operators.CofiniteRefinement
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
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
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
Generated witness proof shard 00 for explicit study spaces.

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
private noncomputable abbrev spVKCRNLXUY3VZ := (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)
private noncomputable abbrev spNSCZWI5V4S6P := (ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)
private noncomputable abbrev spTKQERKAUXDO4 := (TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)
private noncomputable abbrev spXWDI53WECEI6 := (Bool) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spFCCQWKSEKHCA := (Bool) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev spNDTAWLQG6YJ2 := (TopologyByExample.FourPointCrown) ⊕ (Bool)
private noncomputable abbrev sp4FFBX7JUFE5G := (ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)
private noncomputable abbrev spLXWIFN2EIMOI := TopologyByExample.ClosedExtension (ℚ)
private theorem factYT33WHPABXG7 : ¬(TopologyByExample.RigidSpace (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factTRGBMFEKJIF7 («conditional_rule.closed-extension-rigid» (X := (ℚ)))
private theorem fact25E73C5ZA7E6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.fact7EQINWRP472L («conditional_rule.closed-extension-finite-homeo» (X := (ℚ)))
private theorem factTGICGY7NI65R : ¬(TopologyByExample.CountableHomeomorphismGroup (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factNDGUE3DKGF5B («conditional_rule.closed-extension-countable-homeo» (X := (ℚ)))
private theorem fact23OLVD7BFNOD : ¬(TopologyByExample.AbelianHomeomorphismGroup (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factVB3OQEJ4QTZB («conditional_rule.closed-extension-abelian-homeo» (X := (ℚ)))
private theorem factDO6GR3VBIJAB : ¬(TopologyByExample.TorsionHomeomorphismGroup (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factSYIHSXRXKQKS («conditional_rule.closed-extension-torsion-homeo» (X := (ℚ)))
private theorem factOINZNPB27EPE : ¬(TopologyByExample.CompactOpenHomeoGroup (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factMRH5ZYG2GP5W («conditional_rule.closed-extension-compact-open-homeo-group» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h14 : Nonempty ℚ := inferInstance
  exact h14
private theorem factMQR3O5YRODLT : ¬(TopologyByExample.HomogeneousSpace (spLXWIFN2EIMOI)) :=
  have _h15 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicX66HUPR2SHCZ _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem factMGHTNKCEDL53 : T0Space (spLXWIFN2EIMOI) :=
  propLogicKYWSBY647C7G _ _ Shared00.factIOM4M4HLG6WU («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem factGJZRSCGAG5JP : ¬(T1Space (spLXWIFN2EIMOI)) :=
  have _h21 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact3VYC47NRSQRZ : ¬(TopologyByExample.BihomogeneousSpace (spLXWIFN2EIMOI)) :=
  propLogicNXLAYIACK4BU _ _ _ factMGHTNKCEDL53 factGJZRSCGAG5JP (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spLXWIFN2EIMOI)))
private theorem factYB4NEOV3YXGC : TopologyByExample.HasClosedPoint ℚ :=
  have _h27 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact4SCEPGJRVRKA (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
private theorem factKYJUHA2S7PML : TopologyByExample.HasClosedPoint (spLXWIFN2EIMOI) :=
  propLogicOVQ5B3QYRHE2 _ _ factYB4NEOV3YXGC (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℚ)))
private theorem factCLTEPMLWBYUI : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spLXWIFN2EIMOI)) :=
  propLogicWXQKIVGF57I7 _ _ _ factGJZRSCGAG5JP factKYJUHA2S7PML (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X := (spLXWIFN2EIMOI)) (h2 := h2))
private theorem factNHQMX33O25AH : ¬(TopologyByExample.UniquelyHomogeneousSpace (spLXWIFN2EIMOI)) :=
  propLogicBTI3WTX5LYSO _ _ factMQR3O5YRODLT (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (spLXWIFN2EIMOI)))
private theorem factA7AHZYG2RORE : TopologyByExample.FinitelyManyOrbitsSpace (spLXWIFN2EIMOI) :=
  propLogicKYWSBY647C7G _ _ Shared00.fact5LPXRI2PJLQO («conditional_rule.closed-extension-finitely-many-orbits» (X := (ℚ)))
private theorem fact544ZLTU2PVRH : ¬(TopologyByExample.OpenOrbitsSpace (spLXWIFN2EIMOI)) :=
  have _h36 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicVN2VKPZH6P2G _ _ («conditional_rule.closed-extension-not-open-orbits» (X := (ℚ)))
private theorem factCBJDSX6XOJUP : TopologyByExample.HomeomorphismFixedPointProperty (spLXWIFN2EIMOI) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hfpp» (X := (ℚ)))
private theorem factDSXMDROJI2GG : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spLXWIFN2EIMOI)) :=
  propLogicBTI3WTX5LYSO _ _ fact544ZLTU2PVRH (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spLXWIFN2EIMOI)))
private theorem factQDGI53WCKHXE : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spLXWIFN2EIMOI)) :=
  have _h43 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-cdh» (X := (ℚ)))
private theorem factQ2WR6HJ34H5S : ¬(T2Space (spLXWIFN2EIMOI)) :=
  have _h47 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem factV7ZEGBQWQZ73 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLXWIFN2EIMOI)) :=
  propLogicNXLAYIACK4BU _ _ _ factMGHTNKCEDL53 factQ2WR6HJ34H5S (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (spLXWIFN2EIMOI)))
private theorem fact2LJKAN4JFEPF : ¬(CompactSpace (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factTHHTKWQCMWS4 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem factHXAT3JSGIG2A : TopologyByExample.PathPreconnectedSpace (spLXWIFN2EIMOI) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (ℚ)))
private theorem fact3K5EDJVTRQE7 : PreconnectedSpace (spLXWIFN2EIMOI) :=
  propLogicOVQ5B3QYRHE2 _ _ factHXAT3JSGIG2A (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spLXWIFN2EIMOI)))
private theorem factYVLZLT66OHND : ¬(TopologicalSpace.MetrizableSpace (spLXWIFN2EIMOI)) :=
  propLogicHSOW4744KAQM _ _ factQ2WR6HJ34H5S (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spLXWIFN2EIMOI)))
private theorem factJQEDAEOPP26L : ¬(WeaklyLocallyCompactSpace (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factRVAMTTVJRMPG («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℚ)))
private theorem factQ7PHYDGTWWWO : ¬(DiscreteTopology (spLXWIFN2EIMOI)) :=
  propLogicHSOW4744KAQM _ _ factJQEDAEOPP26L (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (spLXWIFN2EIMOI)))
private theorem factKJNWDBNO5X6Z : ¬(Finite (spLXWIFN2EIMOI)) :=
  propLogic65OWCPMFE6TS _ _ Shared00.factFZLFXRBMOZVK («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem factGUBNEQQBM3FN : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact373ZIBCGNNOM : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factGLFI637JXYDA («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factYI2QWYRY3EQK : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factVSCMPKVDORVT («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factO4YFCLF7I4BH : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5XGENBAJDT2P («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factV2WMEAVJ7TAC : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factX3D5YINU6XVZ («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factNFWYFAVUKHAK : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
private theorem factEXYMZTG23734 : TopologyByExample.LocalModels.Charts Circle ℝ := TopologyByExample.LocalModels.circle
private theorem factG3RFBMITES34 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic27A7SAUGIGCQ _ _ factEXYMZTG23734 (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (Circle)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h80 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h80
  have h79 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h80
    exact (inferInstance))
  exact h79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h82 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h82
private theorem factLSPSNZW6GY6K : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have _h81 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h83 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factR2C7GIIIXY3Z factNFWYFAVUKHAK factG3RFBMITES34 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHEEW7LU6CTCF : Nontrivial Circle := by
  have h87 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h87
private theorem factJ6U476PKFZIG : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h86 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h88 : Nontrivial Circle := conditionHEEW7LU6CTCF
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared00.factZ3ROQCLJ63DT Shared00.fact7IOEVKABKI3D («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem factG3T7PIHWEDBY : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogicHSOW4744KAQM _ _ factJ6U476PKFZIG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem factPHRXRTIOERRU : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h94 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h95 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem factLLZJ25EBX2ON : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact4J2KYJUDMVB6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogicYFONIEFLNX4A _ _ _ factPHRXRTIOERRU factLLZJ25EBX2ON (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem factER6PAOQ6OADQ : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem factDUV5VWZ7IW2U : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogicLWJE4IVQAAPA _ _ _ factPHRXRTIOERRU factER6PAOQ6OADQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem factRP75FMURJGTY : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
private theorem fact6T5FYDUPE3B7 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factRP75FMURJGTY Shared00.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem factSRZT5OKAQLYX : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
private theorem factG4IIN77EWU3S : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factSRZT5OKAQLYX (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
private theorem factFUMGPL7HXCJ6 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factG4IIN77EWU3S Shared00.fact74C5KRSTCBAD («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem factVYPKQSVEREJR : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared00.fact3XDCPFZ2Y5CU Shared00.factBKJEVG7OKWW4 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factN6FDAD2BQT26 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factSRZT5OKAQLYX Shared00.factNBVA7GFR3M6M («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact5HGB5JK5XPOU : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
private theorem fact3YQHJZTVRGWI : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact5HGB5JK5XPOU Shared00.factWA4Q7P5DOF7M (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem factYU3A3ZTLTSJM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogicHSOW4744KAQM _ _ factG3T7PIHWEDBY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem factZZKM35N5BSHV : T1Space ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIVLTXHFEXM4G Shared00.factOVXCWNN4WN4W («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem factM6HWTJDDAATT : T2Space ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLKYBW25C66W2 Shared00.factWAWTMTDH57HF («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem factMNDF57H7TOUR : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDQORMFDCDOSA Shared00.factZDGZINGKFVX6 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem factJ6TI6QSLJUJI : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGV3FNNNYAAQM Shared00.factIY3QLZ5QH3WA («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem factW3XLASCWFBH7 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact6QPCKNAFKI3I : T0Space ((Bool) ⊕ (Circle)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKP2X2MM4NWXY Shared00.factHJL5TOA66M42 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem factIJ7R42E4FJN5 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h137 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h138 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factKN3MUH4TIKIJ : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h141 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h142 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJTINVRQPEKBV _ _ _ Shared00.factGLFI637JXYDA («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact5MPOZSYGTPOQ : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h145 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h146 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJTINVRQPEKBV _ _ _ Shared00.factVSCMPKVDORVT («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact6MF3Z5LCQDHN : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h149 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h150 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact5XGENBAJDT2P («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factKX2ES6SPGADM : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h153 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h154 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJTINVRQPEKBV _ _ _ Shared00.factX3D5YINU6XVZ («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem factSXUMSCSYUWVI : CompactSpace ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factDQORMFDCDOSA Shared00.factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact7UVGM5IEN7G7 : T2Space ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factLKYBW25C66W2 Shared00.factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem factBYUNMEO4Q7XY : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogicB6XQEAJICZUX _ _ _ factSXUMSCSYUWVI fact7UVGM5IEN7G7 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem factBUWS6JZH63VO : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factZ7X4W6W3XNOM Shared00.fact3YBNUIIUYUH2 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem factDGHGQAO7AB34 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factQ4F3KMPHVJKR Shared00.factO3ML7JGPAGWD (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem factQFNLML24HTQU : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h168 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h169 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factL2AEPAGEGLDJ («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem factG7UAZRSH753D : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h172 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h173 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem factX5Z7OQBXOFSV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogicYFONIEFLNX4A _ _ _ factQFNLML24HTQU factG7UAZRSH753D (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem factIVY3XMVLK3UM : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem factI7IZYWDJXR2T : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogicHXGCY2TARWSJ _ _ _ factIVY3XMVLK3UM Shared00.factJETZUMMSPDJB (fun _ _ ↦ «conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := (Circle)))
private theorem fact2DNH2YDPMXVT : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h179 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h180 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic46MFS6NT5XIC _ _ _ _ _ Shared00.fact3YBNUIIUYUH2 factI7IZYWDJXR2T («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem factNICDYS6S3XQ3 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factRP75FMURJGTY Shared00.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem factSJQYQVUKKKNL : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ factG4IIN77EWU3S Shared00.fact74C5KRSTCBAD (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem factGXXQXTD6E4ZK : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h187 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h188 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicJTINVRQPEKBV _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact6X4U7Z234FLY : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogicVN2ATEGMCXGG _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factNBVA7GFR3M6M («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem factDCV4ZM2TR45Y : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogicCW224JL2XRFV _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factWA4Q7P5DOF7M («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem factXDCMH4555MEE : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factMCX7EKVT3VTI Shared00.factUGFSLWTW37TR (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem factUI47OSZNQXPI : T1Space ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factIVLTXHFEXM4G Shared00.factOVXCWNN4WN4W (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem factZIZLDPF6HENS : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factGV3FNNNYAAQM Shared00.factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem factFBXSNY4KPW3S : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h201 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicFMFBO3QBI4TO _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem factGGIPGMNQPMPN : ¬(Finite ((Bool) × (Circle))) :=
  have _h204 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h205 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem factHER53Q36RPW2 : T0Space ((Bool) × (Circle)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factKP2X2MM4NWXY Shared00.factHJL5TOA66M42 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem factDWDE2TH7222K : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem factRUDCAP4YF2DZ : ¬(3 ≤ Cardinal.mk Bool) := TopologyByExample.SmallCardinalities.not_three Cardinal.mk_bool
private theorem factUYKOTPCIKLWM : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ Shared00.fact7MBE5QM3AHDX factRUDCAP4YF2DZ (fun _ h2 ↦ «conditional_rule.discrete-lt-three-implies-uniquely-homogeneous» (X := (Bool)) (h2 := h2))
private theorem factQYYL6C5RB2M4 : ¬(TopologyByExample.RigidSpace (spNDTAWLQG6YJ2)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionV6Z5A7AKJSVN : Nontrivial TopologyByExample.FourPointCrown := by
  have h216 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h216
private theorem factIFYHXJGMJRYY : TopologyByExample.FiniteHomeomorphismGroup (spNDTAWLQG6YJ2) :=
  have _h217 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h218 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQQCGENASXDHR _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factZ3ROQCLJ63DT Shared00.fact2DZNHHLSYH3Y Shared00.factVVDGSHEDHXAW («conditional_rule.sum-ctd-finite-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factWXVUE4NSDZXQ : TopologyByExample.CountableHomeomorphismGroup (spNDTAWLQG6YJ2) :=
  have _h221 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h222 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQQCGENASXDHR _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factZ3ROQCLJ63DT Shared00.factHYKIANKDYLYO Shared00.factY2JJ42KV6553 («conditional_rule.sum-ctd-countable-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact6IOGPILSJZQI : TopologyByExample.AbelianHomeomorphismGroup (spNDTAWLQG6YJ2) :=
  have _h225 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h226 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic75U42VJDZFPT _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factZ3ROQCLJ63DT Shared00.factHGLFX3G4MJWL Shared00.fact63YOKCFWM37N («conditional_rule.sum-ctd-abelian-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact7ZD4ZNFDE42H : TopologyByExample.TorsionHomeomorphismGroup (spNDTAWLQG6YJ2) :=
  have _h229 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h230 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicQQCGENASXDHR _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factZ3ROQCLJ63DT Shared00.factNJUNQZ2YFFGK Shared00.factIOQ6Q43AIWP6 («conditional_rule.sum-ctd-torsion-homeo» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factGDWHTJABMWBS : TopologyByExample.CompactOpenHomeoGroup (spNDTAWLQG6YJ2) :=
  have _h233 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h234 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic75U42VJDZFPT _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factZ3ROQCLJ63DT Shared00.factYGHIXWDPNMXY Shared00.factR2C7GIIIXY3Z («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factWVRI6SQIJ7BW : ¬(TopologyByExample.HomogeneousSpace (spNDTAWLQG6YJ2)) :=
  have _h237 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h238 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicXU2JIPVDGO4M _ _ _ _ _ _ _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factZ3ROQCLJ63DT («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factNK2J6Q3RY5YU : T0Space (spNDTAWLQG6YJ2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXHRH4IJ4M6QZ Shared00.factKP2X2MM4NWXY («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact2CCNV3R3GIKW : ¬(T1Space (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factIEYQRAKPKJE2 : ¬(TopologyByExample.BihomogeneousSpace (spNDTAWLQG6YJ2)) :=
  propLogicNXLAYIACK4BU _ _ _ factNK2J6Q3RY5YU fact2CCNV3R3GIKW (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spNDTAWLQG6YJ2)))
private theorem factM5HZAFWKLBUD : ¬(TopologyByExample.SemiregularSpace (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factVXQQCBMP2UIW : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spNDTAWLQG6YJ2)) :=
  propLogicMOXRQAPASZVF _ _ _ fact2CCNV3R3GIKW factM5HZAFWKLBUD (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spNDTAWLQG6YJ2)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionT2MQL6PXSS4D : Nonempty TopologyByExample.FourPointCrown := by
  have h252 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h252
private theorem factZBZJ4QFCEGES : ¬(PreconnectedSpace (spNDTAWLQG6YJ2)) :=
  have _h253 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h254 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact2B5K2P2WGHYM : ¬(DiscreteTopology (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factIVJ4QCQ6ARWV («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factQJAIMCZZRVJD : ¬(TopologyByExample.UniquelyHomogeneousSpace (spNDTAWLQG6YJ2)) :=
  propLogicLWJE4IVQAAPA _ _ _ factZBZJ4QFCEGES fact2B5K2P2WGHYM (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spNDTAWLQG6YJ2)) (h2 := h2))
private theorem factDGHUFYYV4XY4 : TopologyByExample.FinitelyManyOrbitsSpace (spNDTAWLQG6YJ2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factL2OVGAPPLGFR factRP75FMURJGTY (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factK3WHMANSLMHO : ¬(TopologyByExample.OpenOrbitsSpace (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factPEVKTCJBHIDK : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spNDTAWLQG6YJ2)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factXYBZ3O7LXMQV Shared00.fact3XDCPFZ2Y5CU («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact4R72Y3SU6BPX : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factMAIUBHV43GZY : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNDTAWLQG6YJ2)) :=
  propLogicO7MRA3QZIUNU _ _ _ _ _ _ _ Shared00.factBZ6KLZQAS5QG Shared00.factXPUREMU64WBM Shared00.factCJF5HOYM4DMP Shared00.factIVJ4QCQ6ARWV («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factEZCEAE7LSERY : ¬(CompletelyRegularSpace (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact5PGU4VYJAX37 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNDTAWLQG6YJ2)) :=
  propLogicHSOW4744KAQM _ _ factEZCEAE7LSERY (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spNDTAWLQG6YJ2)))
private theorem factCT6FHAKHTSB5 : ¬(T2Space (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factSVAW35OM2LLB : CompactSpace (spNDTAWLQG6YJ2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZYAIY5AKYIML Shared00.factDQORMFDCDOSA («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factHLHLSYTXTXOC : ¬(TopologicalSpace.MetrizableSpace (spNDTAWLQG6YJ2)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem factACFQZZAJHY4Z : Finite (spNDTAWLQG6YJ2) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factWURFYKNVL554 Shared00.fact5IWEQYX7BZJ7 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (Bool)))
private theorem fact6BTXTZXFB5GN : ¬(TopologyByExample.RigidSpace (spFCCQWKSEKHCA)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factTZ3IMXXVVU5B : ¬(TopologyByExample.FiniteHomeomorphismGroup (spFCCQWKSEKHCA)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMKX3DZJZH2HN («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factLSQB5TKG4HF5 : ¬(TopologyByExample.CountableHomeomorphismGroup (spFCCQWKSEKHCA)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factD2NF3WVVOWSP («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factMHIO3UV7C35N : ¬(TopologyByExample.AbelianHomeomorphismGroup (spFCCQWKSEKHCA)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factPEBLRJH7LR34 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factK4GBFSHZV5KY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spFCCQWKSEKHCA)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMNYSKP6CXG5B («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factNGWDL6RNV7HR : ¬(TopologyByExample.CompactOpenHomeoGroup (spFCCQWKSEKHCA)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factKP2LYYOEKYBM («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factJIKAH2LTSILV : LocallyConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2NHLIQFXJ7N : Nonempty (TopologyByExample.OpenExtension ℚ) := by
  have h297 : Nonempty (TopologyByExample.OpenExtension ℚ) := inferInstance
  exact h297
private theorem factQGRBGZR7FMPL : ¬(TopologyByExample.HomogeneousSpace (spFCCQWKSEKHCA)) :=
  have _h296 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h298 : Nonempty (TopologyByExample.OpenExtension ℚ) := conditionJ2NHLIQFXJ7N
  propLogicWRSDH7H7KJWP _ _ _ factJIKAH2LTSILV Shared00.factN42FS2TFDE5C («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factFKQR2OR6ZYBP : T0Space (spFCCQWKSEKHCA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKP2X2MM4NWXY Shared00.factENNFTIYRK4HG («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factSF3UZ2FUFDDX : ¬(T1Space (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKYXBGPYB3NBG («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factJ3SFLTWBNUJT : ¬(TopologyByExample.BihomogeneousSpace (spFCCQWKSEKHCA)) :=
  propLogicNXLAYIACK4BU _ _ _ factFKQR2OR6ZYBP factSF3UZ2FUFDDX (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spFCCQWKSEKHCA)))
private theorem factOSMEXVE2TVST : ¬(T2Space (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGYVFI67YXR6J («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factJAGXHL4RGGHI : ¬(PreirreducibleSpace (spFCCQWKSEKHCA)) :=
  have _h310 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h311 : Nonempty (TopologyByExample.OpenExtension ℚ) := conditionJ2NHLIQFXJ7N
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factRVDSKTDLB6UP : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spFCCQWKSEKHCA)) :=
  propLogicMOXRQAPASZVF _ _ _ factOSMEXVE2TVST factJAGXHL4RGGHI (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spFCCQWKSEKHCA)) (h2 := h2))
private theorem factG2SSCLB7BU75 : ¬(PreconnectedSpace (spFCCQWKSEKHCA)) :=
  have _h316 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h317 : Nonempty (TopologyByExample.OpenExtension ℚ) := conditionJ2NHLIQFXJ7N
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factXCEOX3HMI5ZL : ¬(DiscreteTopology (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factCRTZ4OLCFWPG («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factA5IEXAODOYOO : ¬(TopologyByExample.UniquelyHomogeneousSpace (spFCCQWKSEKHCA)) :=
  propLogicLWJE4IVQAAPA _ _ _ factG2SSCLB7BU75 factXCEOX3HMI5ZL (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spFCCQWKSEKHCA)) (h2 := h2))
private theorem factXWVF76DCPFMK : TopologyByExample.FinitelyManyOrbitsSpace (spFCCQWKSEKHCA) :=
  propLogicNA4FZDH3CX7X _ _ _ factRP75FMURJGTY Shared00.factRWKLUTZMIGRK (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factKZGOBJYR2MAT : ¬(TopologyByExample.OpenOrbitsSpace (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factNN73FJAYM26H («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factKQWSF7XA4HDZ : TopologyByExample.HomeomorphismFixedPointProperty (spFCCQWKSEKHCA) :=
  have _h327 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h328 : Nonempty (TopologyByExample.OpenExtension ℚ) := conditionJ2NHLIQFXJ7N
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factCTO5XLHYKVY6 Shared00.factBCUPWVZCLQET («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factJIDSQHKFO44Y : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factYDUAXTKKHYNL («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact2QIFAXZNNS4C : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spFCCQWKSEKHCA)) :=
  propLogic32KA62QMV477 _ _ _ _ _ _ _ Shared00.factXPUREMU64WBM Shared00.factQL6XKASOJGI3 Shared00.factGZU7XC7OOFG4 Shared00.factCRTZ4OLCFWPG («conditional_rule.sum-countable-cdh-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factOANUU4FLKYST : ¬(CompletelyRegularSpace (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factSWELPNVOAP3U («conditional_rule.sum-completely-regular» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factTNQSX7VWFT7N : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spFCCQWKSEKHCA)) :=
  propLogicHSOW4744KAQM _ _ factOANUU4FLKYST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spFCCQWKSEKHCA)))
private theorem factOLVU7GL6WE4I : CompactSpace (spFCCQWKSEKHCA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factDQORMFDCDOSA Shared00.fact3AKF6VV4SQW2 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factBVKRQO53OKIR : ¬(TopologicalSpace.MetrizableSpace (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factUK5OJ2ZUWPLS («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factKRNM5SYALVLJ : ¬(Finite (spFCCQWKSEKHCA)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factPPA7Q463OKXJ («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem factCXU6M7RVLCNJ : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factSCEGUIKQJYDF : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factJNZQUIQNP5H4 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factJXTDI7ZTU7Z3 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factQD4XOBC7PB3Y («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factO4FQKGOSBML3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factCUE3PJ65QAKL («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factKI555EP3NA5V : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factNB64YOUWEL55 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factZZGUYGS6TPJN : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMRH5ZYG2GP5W («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factGPNRJDCK5KFE : AlexandrovDiscrete Bool :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
private theorem factVMBVCLNHS643 : LocallyCompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGPNRJDCK5KFE (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
private theorem factTTOL2UZI6OBG : LocallyCompactSpace (ℕ → Bool) :=
  propLogicSKMTQBF5QEOJ _ _ _ factVMBVCLNHS643 Shared00.factDQORMFDCDOSA («conditional_rule.countable-power-locally-compact» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h363 : Nonempty (ℕ → Bool) := inferInstance
  exact h363
private theorem fact23ZCJXWLH2SW : ¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  have _h364 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h365 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicVSCBQ75JP7AR _ _ _ _ _ factTTOL2UZI6OBG Shared00.factLHNDMJ4TZGKV («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factLPM5PEW745WI : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicHSOW4744KAQM _ _ fact23ZCJXWLH2SW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem factY4FVV5JFIZJ3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicBTI3WTX5LYSO _ _ factLPM5PEW745WI (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem factIYITFDGVXLG5 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  have _h373 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h374 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact5PG7TZ7BKY62 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact3OGYKN4ZM4BM : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicLWJE4IVQAAPA _ _ _ factIYITFDGVXLG5 fact5PG7TZ7BKY62 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → Bool) ⊕ (ℚ))) (h2 := h2))
private theorem factQVWGP4EHJXVD : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact3BELMNYEYRYN Shared00.fact5LPXRI2PJLQO (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact7SDTHFRF2TO2 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factKALV3EJUHS6L (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem factVVDBCYJHMZLV : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7SDTHFRF2TO2 Shared00.factCAS2FOGCFRA2 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factUZWVLN3SRCE6 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factXMEK3QJDUOQB Shared00.factW6TLUGK3QQ6P («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factVRUVMPNL4LPN : TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKALV3EJUHS6L Shared00.factP34UYUP44HC3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factS4Q7FE5J2VDG : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic32KA62QMV477 _ _ _ _ _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.factCZGV3FIIUJKG Shared00.factPTULVT4EMLJ2 Shared00.fact2YZ2OCMPAORA («conditional_rule.sum-countable-cdh-discrete» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact4WZNCQ5W46SD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicHSOW4744KAQM _ _ factLPM5PEW745WI (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((ℕ → Bool) ⊕ (ℚ))))
private theorem fact6LBEGFWIBEYI : T1Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact5GLI347YJ3VN Shared00.fact4SCEPGJRVRKA («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact6SJS2RPRNADF : T2Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factE6LKLEVN3DST Shared00.factSBGRYH22XIHE («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact5IKWYYBMMRMM : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTHHTKWQCMWS4 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factIFD54UPLY4ZX : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ Shared00.factGV3FNNNYAAQM («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem factX7JQEN5CEFPW : TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factIFD54UPLY4ZX Shared00.fact4H27NW7CKQTJ («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem fact4H2YPLQCCSRS : ¬(Finite ((ℕ → Bool) ⊕ (ℚ))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factH3FLZU6XND3X : T0Space ((ℕ → Bool) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXKCA2SNCBRKI Shared00.factIOM4M4HLG6WU («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℚ)))
private theorem factLHUU3BBNGTNC : ¬(TopologyByExample.RigidSpace (sp4FFBX7JUFE5G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factYLEAFUAMOVFW : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4FFBX7JUFE5G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factCMBQSJTINOV2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4FFBX7JUFE5G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact27URWKDMT3FS : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4FFBX7JUFE5G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factQQXWR6SSFVBM : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4FFBX7JUFE5G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factTWP4TPIV6PEE : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4FFBX7JUFE5G)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLMFMKNSDCFTR : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h420 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h420
private theorem factGY2TMA5XJ64C : ¬(TopologyByExample.HomogeneousSpace (sp4FFBX7JUFE5G)) :=
  have _h421 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h422 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic34STBRGUWUMU _ _ _ _ _ Shared00.factU7EIR3FDZGPU factTTOL2UZI6OBG («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factHWBZZKGL2C4F : ¬(TopologyByExample.BihomogeneousSpace (sp4FFBX7JUFE5G)) :=
  propLogicHSOW4744KAQM _ _ factGY2TMA5XJ64C (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4FFBX7JUFE5G)))
private theorem factLZX7RQWGLCAS : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4FFBX7JUFE5G)) :=
  propLogicBTI3WTX5LYSO _ _ factHWBZZKGL2C4F (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4FFBX7JUFE5G)))
private theorem factZFYENBW3C7Z3 : ¬(PreconnectedSpace (sp4FFBX7JUFE5G)) :=
  have _h430 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h431 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact3655EG64FLIC : ¬(DiscreteTopology (sp4FFBX7JUFE5G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factOENVJY5RUUC2 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4FFBX7JUFE5G)) :=
  propLogicLWJE4IVQAAPA _ _ _ factZFYENBW3C7Z3 fact3655EG64FLIC (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4FFBX7JUFE5G)) (h2 := h2))
private theorem fact3XHBTJUBHZS4 : TopologyByExample.FinitelyManyOrbitsSpace (sp4FFBX7JUFE5G) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I Shared00.fact3BELMNYEYRYN (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact77KPKDYOMZCS : TopologyByExample.OpenOrbitsSpace (sp4FFBX7JUFE5G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDY2QQQKSG7ZQ fact7SDTHFRF2TO2 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factWYG3E6VCQHKS : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4FFBX7JUFE5G)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factDO7UM62I33SA Shared00.factXMEK3QJDUOQB («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factKEURULBWX2YW : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4FFBX7JUFE5G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDTZJAAOB7JCX Shared00.factKALV3EJUHS6L («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factVDT2UMRDJT5N : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factKALV3EJUHS6L (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
private theorem factGFFCRQQM54MX : TopologyByExample.CountableDenseHomogeneousSpace (sp4FFBX7JUFE5G) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factRVFYDAIE7BQS factVDT2UMRDJT5N (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factHWWJRUNK5OUC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4FFBX7JUFE5G)) :=
  propLogicHSOW4744KAQM _ _ factHWBZZKGL2C4F (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4FFBX7JUFE5G)))
private theorem factONKABFPFHHUQ : T1Space (sp4FFBX7JUFE5G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZRHZEX2EPO5S Shared00.fact5GLI347YJ3VN («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factSK2OHVQ2OPOD : T2Space (sp4FFBX7JUFE5G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTDS56W6IHSKK Shared00.factE6LKLEVN3DST («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factVNFKQMVAM2SY : ¬(CompactSpace (sp4FFBX7JUFE5G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factIICFCENS3NSM : TopologicalSpace.MetrizableSpace (sp4FFBX7JUFE5G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVFHU6BQV4GG2 factIFD54UPLY4ZX («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factTQOABNZ5PDHU : ¬(Finite (sp4FFBX7JUFE5G)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem factD66LJE722DC2 : T0Space (sp4FFBX7JUFE5G) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFBQU5KX725OI Shared00.factXKCA2SNCBRKI («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → Bool)))
private theorem fact2VAWHQCLAS4A : ¬(TopologyByExample.RigidSpace (spTKQERKAUXDO4)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factXJTNS53AWSOH : ¬(TopologyByExample.FiniteHomeomorphismGroup (spTKQERKAUXDO4)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJNZQUIQNP5H4 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factO2WIU7ZRR674 : ¬(TopologyByExample.CountableHomeomorphismGroup (spTKQERKAUXDO4)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factQD4XOBC7PB3Y («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factYH7PH3AMGHNT : ¬(TopologyByExample.AbelianHomeomorphismGroup (spTKQERKAUXDO4)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factCUE3PJ65QAKL («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factFSNYW427SXNH : ¬(TopologyByExample.TorsionHomeomorphismGroup (spTKQERKAUXDO4)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factNB64YOUWEL55 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factJZTWBWQGSHLJ : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factD66FVHDWD7OV Shared00.factE6LKLEVN3DST (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem factMLSC3HJXJ77H : TopologyByExample.CompactOpenHomeoGroup (spTKQERKAUXDO4) :=
  have _h475 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h476 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factY4JKAKQJQ4AV Shared00.factYGHIXWDPNMXY factJZTWBWQGSHLJ («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact5MJVFVLV7TZ6 : ¬(TopologyByExample.HomogeneousSpace (spTKQERKAUXDO4)) :=
  have _h479 : Nontrivial TopologyByExample.FourPointCrown := conditionV6Z5A7AKJSVN
  have _h480 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factNHK25I5ZVUSG Shared00.factY4JKAKQJQ4AV («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factOMJV6RZY5LPB : T0Space (spTKQERKAUXDO4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factXHRH4IJ4M6QZ Shared00.factXKCA2SNCBRKI («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact44IO3FC2TCXR : ¬(T1Space (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIXL26KKHI4A5 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact525BL4YHSGZR : ¬(TopologyByExample.BihomogeneousSpace (spTKQERKAUXDO4)) :=
  propLogicNXLAYIACK4BU _ _ _ factOMJV6RZY5LPB fact44IO3FC2TCXR (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spTKQERKAUXDO4)))
private theorem factEHZ7WTJ6BGRL : ¬(TopologyByExample.SemiregularSpace (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factS7MFUX6G5PEB («conditional_rule.sum-semiregular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factM4KV7C42XV2E : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spTKQERKAUXDO4)) :=
  propLogicMOXRQAPASZVF _ _ _ fact44IO3FC2TCXR factEHZ7WTJ6BGRL (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-semiregular» (X := (spTKQERKAUXDO4)) (h2 := h2))
private theorem factU4CPISOUI2I5 : ¬(PreconnectedSpace (spTKQERKAUXDO4)) :=
  have _h494 : Nonempty TopologyByExample.FourPointCrown := conditionT2MQL6PXSS4D
  have _h495 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factXF72GBNBIP77 : ¬(DiscreteTopology (spTKQERKAUXDO4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact4OYR77WBX755 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spTKQERKAUXDO4)) :=
  propLogicLWJE4IVQAAPA _ _ _ factU4CPISOUI2I5 factXF72GBNBIP77 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spTKQERKAUXDO4)) (h2 := h2))
private theorem factHDJKAIUGYIPB : TopologyByExample.FinitelyManyOrbitsSpace (spTKQERKAUXDO4) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factL2OVGAPPLGFR Shared00.fact3BELMNYEYRYN (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem fact7CTXU6LPDIDH : ¬(TopologyByExample.OpenOrbitsSpace (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5X55OSTYJJVY («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factOSEZITPCFZZ7 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spTKQERKAUXDO4)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factXYBZ3O7LXMQV Shared00.factXMEK3QJDUOQB («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factLDHIKX7KDNEQ : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factX7CGU5TM5ABT («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factR7EB6F4UNILS : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spTKQERKAUXDO4)) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ Shared00.factBZ6KLZQAS5QG Shared00.factBT7MKTLRPNFQ Shared00.factCJF5HOYM4DMP Shared00.factIVJ4QCQ6ARWV («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factJEXUNGOHWRLX : ¬(CompletelyRegularSpace (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5IJVRQDP2FYT («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factJW4OHIADTVCS : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spTKQERKAUXDO4)) :=
  propLogicHSOW4744KAQM _ _ factJEXUNGOHWRLX (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spTKQERKAUXDO4)))
private theorem fact7R3P3YSIA4IS : ¬(T2Space (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact5OHSU2SD464C («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factNXXLU3G75BM7 : CompactSpace (spTKQERKAUXDO4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZYAIY5AKYIML Shared00.factD66FVHDWD7OV («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factADZNNTABVKQI : ¬(TopologicalSpace.MetrizableSpace (spTKQERKAUXDO4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMSTLCRRLGM5K («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
private theorem factIAXQJW2LF3NU : ¬(Finite (spTKQERKAUXDO4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUV6XQFZTP7RQ : ¬(TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) := by
  have h523 : (((TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) → (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) → (TopologyByExample.RigidSpace Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) → (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) → (TopologyByExample.RigidSpace Bool)))
  have h522 : ¬(TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) := propLogicAQEP42RROULG (TopologyByExample.RigidSpace (spVKCRNLXUY3VZ)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factCM4Q4IFAYPON h523
  exact h522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ2VUSSZ2NJDY : ¬(TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) := by
  have h525 : (((TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.FiniteHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)))
  have h524 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) := propLogicAQEP42RROULG (TopologyByExample.FiniteHomeomorphismGroup (spVKCRNLXUY3VZ)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factQSIABFFHMYRT h525
  exact h524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIXJBNVXWCYD7 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := by
  have h527 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGLAJUU4TA6PR : TopologyByExample.CountableHomeomorphismGroup (spVKCRNLXUY3VZ) := by
  have h528 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := conditionIXJBNVXWCYD7
  have h529 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h530 : (((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∨ (TopologyByExample.CountableHomeomorphismGroup (spVKCRNLXUY3VZ)))) := by
    clear * - h528 h529
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h528
    let : Nonempty Bool := h529
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∨ (TopologyByExample.CountableHomeomorphismGroup (spVKCRNLXUY3VZ))))
  have h526 : TopologyByExample.CountableHomeomorphismGroup (spVKCRNLXUY3VZ) := propLogicLO4KU3IO7IMS (TopologyByExample.CountableHomeomorphismGroup (spVKCRNLXUY3VZ)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.fact7MBE5QM3AHDX Shared00.factJ3WUU2TYBAEO Shared00.factY2JJ42KV6553 Shared00.fact6EJ4CI2KYV2Y h530
  exact h526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factICAN3HTWHGLV : TopologyByExample.AbelianHomeomorphismGroup (spVKCRNLXUY3VZ) := by
  have h532 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := conditionIXJBNVXWCYD7
  have h533 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h534 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spVKCRNLXUY3VZ)))) := by
    clear * - h532 h533
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h532
    let : Nonempty Bool := h533
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (spVKCRNLXUY3VZ))))
  have h531 : TopologyByExample.AbelianHomeomorphismGroup (spVKCRNLXUY3VZ) := propLogicLO4KU3IO7IMS (TopologyByExample.AbelianHomeomorphismGroup (spVKCRNLXUY3VZ)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.fact7MBE5QM3AHDX Shared00.fact6ESMES743OH4 Shared00.fact63YOKCFWM37N Shared00.fact6EJ4CI2KYV2Y h534
  exact h531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC3BHW7RNWWWZ : ¬(TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) := by
  have h536 : (((TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.TorsionHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)))
  have h535 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) := propLogicAQEP42RROULG (TopologyByExample.TorsionHomeomorphismGroup (spVKCRNLXUY3VZ)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factRKMAGYXCFDVR h536
  exact h535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2AQDRNNNVYOH : ¬(TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) := by
  have h538 : (((TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.CompactOpenHomeoGroup Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) → (TopologyByExample.CompactOpenHomeoGroup Bool)))
  have h537 : ¬(TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) := propLogicAQEP42RROULG (TopologyByExample.CompactOpenHomeoGroup (spVKCRNLXUY3VZ)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factHHT4JDKN7YMF h538
  exact h537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHXXSRIZ2BSFW : ¬(TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) := by
  have h540 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := conditionIXJBNVXWCYD7
  have h541 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h542 : (((LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := by
    clear * - h540 h541
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h540
    let : Nonempty Bool := h541
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) → (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))))
  have h539 : ¬(TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) := propLogicFMZQVVX55HZD (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) (LocallyCompactSpace Bool) (LocallyCompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factMLBQL37PHEO2 Shared00.factZ3ROQCLJ63DT h542
  exact h539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4ZK33JXNH7ZW : ¬(TopologyByExample.BihomogeneousSpace (spVKCRNLXUY3VZ)) := by
  have h544 : (TopologyByExample.BihomogeneousSpace (spVKCRNLXUY3VZ)) → (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) := by
    clear * -
    let X : Type _ := spVKCRNLXUY3VZ
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spVKCRNLXUY3VZ) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ))
  have h543 : ¬(TopologyByExample.BihomogeneousSpace (spVKCRNLXUY3VZ)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spVKCRNLXUY3VZ)) (TopologyByExample.HomogeneousSpace (spVKCRNLXUY3VZ)) factHXXSRIZ2BSFW h544
  exact h543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVG24VSIVP7BO : ¬(T2Space (spVKCRNLXUY3VZ)) := by
  have h547 : ((T2Space (spVKCRNLXUY3VZ)) ↔ (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (T2Space Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spVKCRNLXUY3VZ)) ↔ (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (T2Space Bool))
  have h546 : ¬(T2Space (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (T2Space (spVKCRNLXUY3VZ)) (T2Space Bool) (T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factIZW72JJMVT4V h547
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNQSORIYQUIO4 : ¬(PreirreducibleSpace (spVKCRNLXUY3VZ)) := by
  have h549 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := conditionIXJBNVXWCYD7
  have h550 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h551 : (((PreirreducibleSpace (spVKCRNLXUY3VZ)) → False)) := by
    clear * - h549 h550
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h549
    let : Nonempty Bool := h550
    exact («conditional_rule.sum-not-hyperconnected» (X := X) (Y := Y) : ((PreirreducibleSpace (spVKCRNLXUY3VZ)) → False))
  have h548 : ¬(PreirreducibleSpace (spVKCRNLXUY3VZ)) := propLogicR6E4PL2BOPDS (PreirreducibleSpace (spVKCRNLXUY3VZ)) h551
  exact h548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOJ7ZENZWDWD3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spVKCRNLXUY3VZ)) := by
  have h552 : (TopologyByExample.StronglyTwoHomogeneousSpace (spVKCRNLXUY3VZ)) → (¬(T2Space (spVKCRNLXUY3VZ))) → (PreirreducibleSpace (spVKCRNLXUY3VZ)) := by
    clear * -
    let X : Type _ := spVKCRNLXUY3VZ
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spVKCRNLXUY3VZ) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := X) (h2 := h2) : PreirreducibleSpace (spVKCRNLXUY3VZ))
  have h545 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spVKCRNLXUY3VZ)) := propLogicMOXRQAPASZVF (PreirreducibleSpace (spVKCRNLXUY3VZ)) (TopologyByExample.StronglyTwoHomogeneousSpace (spVKCRNLXUY3VZ)) (T2Space (spVKCRNLXUY3VZ)) factVG24VSIVP7BO factNQSORIYQUIO4 h552
  exact h545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU776UIJF2Q54 : ¬(PreconnectedSpace (spVKCRNLXUY3VZ)) := by
  have h555 : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := conditionIXJBNVXWCYD7
  have h556 : Nonempty Bool := conditionQJK7PO5FHGKX
  have h557 : (((PreconnectedSpace (spVKCRNLXUY3VZ)) → False)) := by
    clear * - h555 h556
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    let : Nonempty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h555
    let : Nonempty Bool := h556
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spVKCRNLXUY3VZ)) → False))
  have h554 : ¬(PreconnectedSpace (spVKCRNLXUY3VZ)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spVKCRNLXUY3VZ)) h557
  exact h554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBOCAXUGIQO2M : ¬(DiscreteTopology (spVKCRNLXUY3VZ)) := by
  have h559 : ((DiscreteTopology (spVKCRNLXUY3VZ)) ↔ (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (DiscreteTopology Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spVKCRNLXUY3VZ)) ↔ (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (DiscreteTopology Bool))
  have h558 : ¬(DiscreteTopology (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (DiscreteTopology (spVKCRNLXUY3VZ)) (DiscreteTopology Bool) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factIT5QGQEEZWQH h559
  exact h558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIEPJZIKPJNGD : ¬(TopologyByExample.UniquelyHomogeneousSpace (spVKCRNLXUY3VZ)) := by
  have h560 : (TopologyByExample.UniquelyHomogeneousSpace (spVKCRNLXUY3VZ)) → (¬(PreconnectedSpace (spVKCRNLXUY3VZ))) → (DiscreteTopology (spVKCRNLXUY3VZ)) := by
    clear * -
    let X : Type _ := spVKCRNLXUY3VZ
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spVKCRNLXUY3VZ) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spVKCRNLXUY3VZ))
  have h553 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spVKCRNLXUY3VZ)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spVKCRNLXUY3VZ)) (DiscreteTopology (spVKCRNLXUY3VZ)) (TopologyByExample.UniquelyHomogeneousSpace (spVKCRNLXUY3VZ)) factU776UIJF2Q54 factBOCAXUGIQO2M h560
  exact h553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEDKKRQA4BKFM : TopologyByExample.FinitelyManyOrbitsSpace (spVKCRNLXUY3VZ) := by
  have h562 : (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (spVKCRNLXUY3VZ)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (spVKCRNLXUY3VZ))
  have h561 : TopologyByExample.FinitelyManyOrbitsSpace (spVKCRNLXUY3VZ) := propLogicZ5QG5UVBVFQI (TopologyByExample.FinitelyManyOrbitsSpace (spVKCRNLXUY3VZ)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factM2YDUXESEJBR factRP75FMURJGTY h562
  exact h561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXPREZLIQQCS6 : TopologyByExample.OpenOrbitsSpace (spVKCRNLXUY3VZ) := by
  have h564 : ((TopologyByExample.OpenOrbitsSpace (spVKCRNLXUY3VZ)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.OpenOrbitsSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spVKCRNLXUY3VZ)) ↔ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.OpenOrbitsSpace Bool))
  have h563 : TopologyByExample.OpenOrbitsSpace (spVKCRNLXUY3VZ) := propLogicWZFWVUAVDWQS (TopologyByExample.OpenOrbitsSpace (spVKCRNLXUY3VZ)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factYA2WL3K4XKAM factG4IIN77EWU3S h564
  exact h563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6QNTYKLVYNDA : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spVKCRNLXUY3VZ)) := by
  have h566 : (((TopologyByExample.HomeomorphismFixedPointProperty (spVKCRNLXUY3VZ)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (spVKCRNLXUY3VZ)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool)))
  have h565 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spVKCRNLXUY3VZ)) := propLogic7W43GSPUHTQD (TopologyByExample.HomeomorphismFixedPointProperty (spVKCRNLXUY3VZ)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factFDBUQYQ5E3E5 Shared00.fact3XDCPFZ2Y5CU h566
  exact h565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6GOJIDUW6754 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spVKCRNLXUY3VZ)) := by
  have h568 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spVKCRNLXUY3VZ)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spVKCRNLXUY3VZ)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool))
  have h567 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (TopologyByExample.StronglyLocallyHomogeneousSpace (spVKCRNLXUY3VZ)) (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factEHFS3RAZDIXI h568
  exact h567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact367CTSXHDJQK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) := by
  have h570 : (((SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) → (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) → (Countable Bool) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) → (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ ((SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) → (Countable Bool) → (DiscreteTopology Bool)))
  have h569 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) := propLogicW2NH55B5QXED (Countable Bool) (Countable (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (TopologyByExample.CountableDenseHomogeneousSpace (spVKCRNLXUY3VZ)) (DiscreteTopology Bool) (DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) (SecondCountableTopology Bool) (SecondCountableTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factKIN5EUIS6TMF Shared00.factXPUREMU64WBM Shared00.factNCVOABNUM7JX Shared00.factIT5QGQEEZWQH h570
  exact h569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2AJTGQUPUE4O : ¬(CompletelyRegularSpace (spVKCRNLXUY3VZ)) := by
  have h573 : ((CompletelyRegularSpace (spVKCRNLXUY3VZ)) ↔ (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (CompletelyRegularSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spVKCRNLXUY3VZ)) ↔ (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (CompletelyRegularSpace Bool))
  have h572 : ¬(CompletelyRegularSpace (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (CompletelyRegularSpace (spVKCRNLXUY3VZ)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.fact63T6UYV2LZ2A h573
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRSCDOUTMURPN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVKCRNLXUY3VZ)) := by
  have h574 : (TopologyByExample.AdmitsTopologicalGroupStructure (spVKCRNLXUY3VZ)) → (CompletelyRegularSpace (spVKCRNLXUY3VZ)) := by
    clear * -
    let X : Type _ := spVKCRNLXUY3VZ
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spVKCRNLXUY3VZ) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spVKCRNLXUY3VZ))
  have h571 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVKCRNLXUY3VZ)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spVKCRNLXUY3VZ)) (CompletelyRegularSpace (spVKCRNLXUY3VZ)) fact2AJTGQUPUE4O h574
  exact h571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJHQIXFIXPYWM : T1Space (spVKCRNLXUY3VZ) := by
  have h576 : ((T1Space (spVKCRNLXUY3VZ)) ↔ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (T1Space Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spVKCRNLXUY3VZ)) ↔ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (T1Space Bool))
  have h575 : T1Space (spVKCRNLXUY3VZ) := propLogicWZFWVUAVDWQS (T1Space (spVKCRNLXUY3VZ)) (T1Space Bool) (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factPYRFGZ3IZ5MH Shared00.factIVLTXHFEXM4G h576
  exact h575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4KYFQEE2FATO : ¬(CompactSpace (spVKCRNLXUY3VZ)) := by
  have h578 : ((CompactSpace (spVKCRNLXUY3VZ)) ↔ (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spVKCRNLXUY3VZ)) ↔ (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (CompactSpace Bool))
  have h577 : ¬(CompactSpace (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (CompactSpace (spVKCRNLXUY3VZ)) (CompactSpace Bool) (CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factZXMNPP5GK5O7 h578
  exact h577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTBCT5EE2WA4R : ¬(TopologicalSpace.MetrizableSpace (spVKCRNLXUY3VZ)) := by
  have h580 : ((TopologicalSpace.MetrizableSpace (spVKCRNLXUY3VZ)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologicalSpace.MetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spVKCRNLXUY3VZ)) ↔ (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologicalSpace.MetrizableSpace Bool))
  have h579 : ¬(TopologicalSpace.MetrizableSpace (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (TopologicalSpace.MetrizableSpace (spVKCRNLXUY3VZ)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factEJJFYRDH7R24 h580
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQD5CW7QF65AS : ¬(Finite (spVKCRNLXUY3VZ)) := by
  have h582 : ((Finite (spVKCRNLXUY3VZ)) ↔ (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (Finite Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spVKCRNLXUY3VZ)) ↔ (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (Finite Bool))
  have h581 : ¬(Finite (spVKCRNLXUY3VZ)) := propLogic6LDRQV7FJAA5 (Finite (spVKCRNLXUY3VZ)) (Finite Bool) (Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.factZNN4J424RMYD h582
  exact h581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCM6LFK3Q75NH : T0Space (spVKCRNLXUY3VZ) := by
  have h584 : ((T0Space (spVKCRNLXUY3VZ)) ↔ (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (T0Space Bool)) := by
    clear * -
    let X : Type _ := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spVKCRNLXUY3VZ)) ↔ (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (T0Space Bool))
  have h583 : T0Space (spVKCRNLXUY3VZ) := propLogicWZFWVUAVDWQS (T0Space (spVKCRNLXUY3VZ)) (T0Space Bool) (T0Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) Shared00.fact2DVPFTSIWXY7 Shared00.factKP2X2MM4NWXY h584
  exact h583
private theorem factFFCUBDSFAHYK : ¬(TopologyByExample.RigidSpace (spXWDI53WECEI6)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact6TTNJ44ZKYAK («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h589 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h589
private theorem factNG7R6YUQ4W7B : TopologyByExample.FiniteHomeomorphismGroup (spXWDI53WECEI6) :=
  have _h588 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h590 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicFGIVXA4EXIYB _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factVVDGSHEDHXAW Shared00.factG3SJC4XOMEJJ Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factFFXJRDWIDO45 : TopologyByExample.CountableHomeomorphismGroup (spXWDI53WECEI6) :=
  have _h593 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h594 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factY2JJ42KV6553 Shared00.factANICPWYD6OPJ Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factV57BTPZLKDHI : TopologyByExample.AbelianHomeomorphismGroup (spXWDI53WECEI6) :=
  have _h597 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h598 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.fact63YOKCFWM37N Shared00.factXKGAJDMB4VGW Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5VPZNUI7R7PH : TopologyByExample.TorsionHomeomorphismGroup (spXWDI53WECEI6) :=
  have _h601 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h602 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicGBWBT2LMWUJE _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factIOQ6Q43AIWP6 Shared00.factLRERPZQODQUQ Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factVSX2JHRQJE4Z : TopologyByExample.CompactOpenHomeoGroup (spXWDI53WECEI6) :=
  have _h605 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h606 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factR2C7GIIIXY3Z Shared00.fact4SQWIXIYUABC Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLXWCIGMQ2LM5 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h610 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h610
private theorem factQ5MI3NN6HJIG : ¬(TopologyByExample.HomogeneousSpace (spXWDI53WECEI6)) :=
  have _h609 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h611 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared00.factZ3ROQCLJ63DT Shared00.factOWQD2UW4V7ER («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factLT352YJSZ6RO : ¬(TopologyByExample.BihomogeneousSpace (spXWDI53WECEI6)) :=
  propLogicHSOW4744KAQM _ _ factQ5MI3NN6HJIG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spXWDI53WECEI6)))
private theorem factFNKDIPPQGUKO : ¬(PreconnectedSpace (spXWDI53WECEI6)) :=
  have _h617 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h618 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factV6AI7DJAMP2I : ¬(TotallySeparatedSpace (spXWDI53WECEI6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4JUBQUESVXHV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spXWDI53WECEI6)) :=
  propLogicYFONIEFLNX4A _ _ _ factFNKDIPPQGUKO factV6AI7DJAMP2I (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spXWDI53WECEI6)) (h2 := h2))
private theorem fact2BRTOUAEZPKQ : ¬(DiscreteTopology (spXWDI53WECEI6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factTI6JA6R757VA : ¬(TopologyByExample.UniquelyHomogeneousSpace (spXWDI53WECEI6)) :=
  propLogicLWJE4IVQAAPA _ _ _ factFNKDIPPQGUKO fact2BRTOUAEZPKQ (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spXWDI53WECEI6)) (h2 := h2))
private theorem factDSVH7QNJMIGL : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spXWDI53WECEI6)) :=
  have _h628 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h629 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.fact6ZK5UQVYNU3M Shared00.fact3N6SY4P5KWF6 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factFZLVCHGLGX6P : ¬(TopologyByExample.OpenOrbitsSpace (spXWDI53WECEI6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factFEUTZ5F3ZBHE : TopologyByExample.HomeomorphismFixedPointProperty (spXWDI53WECEI6) :=
  have _h634 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h635 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact7MBE5QM3AHDX Shared00.factTF26X47AWI3S Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factJYA4SBQIHUSO : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spXWDI53WECEI6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factHBQD4VHIGSBB : TopologicalSpace.SeparableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared00.factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
private theorem factHSBGKZ5NJFJZ : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spXWDI53WECEI6)) :=
  have _h642 : Nonempty Bool := conditionQJK7PO5FHGKX
  have _h643 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogicHN4M3KRVQ3P3 _ _ _ _ _ _ _ _ _ _ _ factHBQD4VHIGSBB Shared00.fact3NJMOD33LRSJ Shared00.factZ3ROQCLJ63DT Shared00.factOWQD2UW4V7ER Shared00.factIOEO3TVNVT5J («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factTHL7YDFI5PM7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spXWDI53WECEI6)) :=
  propLogicHSOW4744KAQM _ _ factLT352YJSZ6RO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spXWDI53WECEI6)))
private theorem factUCNDPZGV2SHY : T1Space (spXWDI53WECEI6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIVLTXHFEXM4G Shared00.factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factCH2OHZFXOPF5 : T2Space (spXWDI53WECEI6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factLKYBW25C66W2 Shared00.factGA2W32FWTYA4 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factWUBC3TY7VIJD : ¬(CompactSpace (spXWDI53WECEI6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBOUAPUXFDJCB («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factOLXQUIBNHFZF : TopologicalSpace.MetrizableSpace (spXWDI53WECEI6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGV3FNNNYAAQM Shared00.factS64TRGGBJP6S («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factIF7DMRTM2PL3 : ¬(Finite (spXWDI53WECEI6)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDT3LUYZLND3I («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factIP4Z5V7AY7FD : T0Space (spXWDI53WECEI6) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factKP2X2MM4NWXY Shared00.fact2MTBVXYC5KBK («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factR76UH4I6J6GD : ¬(TopologyByExample.RigidSpace (spNSCZWI5V4S6P)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact37PEMD2OK7Q5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spNSCZWI5V4S6P)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJNZQUIQNP5H4 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5JX5KMSCUTCJ : ¬(TopologyByExample.CountableHomeomorphismGroup (spNSCZWI5V4S6P)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factQD4XOBC7PB3Y («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact2SQ4MU65SS6G : ¬(TopologyByExample.AbelianHomeomorphismGroup (spNSCZWI5V4S6P)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factCUE3PJ65QAKL («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact4F5YNIPLUB3N : ¬(TopologyByExample.TorsionHomeomorphismGroup (spNSCZWI5V4S6P)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factNB64YOUWEL55 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factLBYQVGOAHXPY : CompactSpace (spNSCZWI5V4S6P) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factD66FVHDWD7OV Shared00.factXLRFNUYB2Q6F («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factXS4TUBQRCYFI : T2Space (spNSCZWI5V4S6P) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factE6LKLEVN3DST Shared00.factH734G6Z2BWRW («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factFGL54MRWZWVX : TopologyByExample.CompactOpenHomeoGroup (spNSCZWI5V4S6P) :=
  propLogicB6XQEAJICZUX _ _ _ factLBYQVGOAHXPY factXS4TUBQRCYFI (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (spNSCZWI5V4S6P)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6DJC4W72KJFB : Nontrivial TopologyByExample.DyadicSolenoid.Space := by
  have h677 : Nontrivial TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h677
private theorem factKYLPJR7B6ED6 : ¬(TopologyByExample.HomogeneousSpace (spNSCZWI5V4S6P)) :=
  have _h676 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h678 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared00.factY4JKAKQJQ4AV Shared00.factO5X6XJ6GJDOF («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factMBAJAWAQS6Y4 : ¬(TopologyByExample.BihomogeneousSpace (spNSCZWI5V4S6P)) :=
  propLogicHSOW4744KAQM _ _ factKYLPJR7B6ED6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spNSCZWI5V4S6P)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionL4T6INJ3IRQA : Nonempty TopologyByExample.DyadicSolenoid.Space := by
  have h685 : Nonempty TopologyByExample.DyadicSolenoid.Space := inferInstance
  exact h685
private theorem factID5453T7M6RR : ¬(PreconnectedSpace (spNSCZWI5V4S6P)) :=
  have _h684 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h686 : Nonempty TopologyByExample.DyadicSolenoid.Space := conditionL4T6INJ3IRQA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factUJ6AWV3MHJLQ : ¬(TotallySeparatedSpace (spNSCZWI5V4S6P)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact5YVVCS5Y5E6L («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factTMPORX7VAGOP : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spNSCZWI5V4S6P)) :=
  propLogicYFONIEFLNX4A _ _ _ factID5453T7M6RR factUJ6AWV3MHJLQ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spNSCZWI5V4S6P)) (h2 := h2))
private theorem factKL4Y2FMDRURA : ¬(DiscreteTopology (spNSCZWI5V4S6P)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact7OJX76XTFKBO : ¬(TopologyByExample.UniquelyHomogeneousSpace (spNSCZWI5V4S6P)) :=
  propLogicLWJE4IVQAAPA _ _ _ factID5453T7M6RR factKL4Y2FMDRURA (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spNSCZWI5V4S6P)) (h2 := h2))
private theorem factJZQ5ZIJI7TJ3 : TopologyByExample.FinitelyManyOrbitsSpace (spNSCZWI5V4S6P) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact3BELMNYEYRYN Shared00.factOYB62SPGF5QU (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factYG47JF4QNLRO : TopologyByExample.OpenOrbitsSpace (spNSCZWI5V4S6P) :=
  propLogicWZFWVUAVDWQS _ _ _ fact7SDTHFRF2TO2 Shared00.factQI7B4BJKHYG2 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factP4ZNJH4JOZEL : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spNSCZWI5V4S6P)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factXMEK3QJDUOQB Shared00.factPY23J2EH4IRT («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factZJB4CYDBDHG3 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spNSCZWI5V4S6P)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact2R5R3WZ7NPBA («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factK6ZP6FDQYJS2 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factHBQD4VHIGSBB («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem factW6P5BOGSW7ZA : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spNSCZWI5V4S6P)) :=
  have _h706 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h707 : Nontrivial TopologyByExample.DyadicSolenoid.Space := condition6DJC4W72KJFB
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ factK6ZP6FDQYJS2 Shared00.factDR4IJU3JCRNP Shared00.factY4JKAKQJQ4AV Shared00.factO5X6XJ6GJDOF Shared00.factMNA3O55LJPIY («conditional_rule.sum-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factLNAW2KJJ6OPJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spNSCZWI5V4S6P)) :=
  propLogicHSOW4744KAQM _ _ factMBAJAWAQS6Y4 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spNSCZWI5V4S6P)))
private theorem fact5NRJLZ7XKC5Y : T1Space (spNSCZWI5V4S6P) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factXKITOFEEEWUT («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factNKU6ZAL26NQ3 : TopologicalSpace.MetrizableSpace (spNSCZWI5V4S6P) :=
  propLogicWZFWVUAVDWQS _ _ _ factIFD54UPLY4ZX Shared00.factOO27OHBZLT2N («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factM22QSZELC6ML : ¬(Finite (spNSCZWI5V4S6P)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem factEI3K6JEBZWVS : T0Space (spNSCZWI5V4S6P) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factXKCA2SNCBRKI Shared00.factJHJMDB5S7YV3 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6G4LI3S2ZGD4 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle))) :=
  have _h720 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h721 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factSQAA5WZHYY7Z («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact22PSSK6MD5CX : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h724 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h725 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factJNZQUIQNP5H4 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factJPVFAOEF4Z3Q : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h728 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h729 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factQD4XOBC7PB3Y («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factJQDQ44DG6XTQ : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h732 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h733 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factCUE3PJ65QAKL («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factFCMFGNL7Z36Y : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × (Circle))) :=
  have _h736 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h737 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factNB64YOUWEL55 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact57XF4PFDP6MJ : CompactSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factD66FVHDWD7OV Shared00.factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factMPZTO6MXP6PY : T2Space ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factE6LKLEVN3DST Shared00.factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact6LKW6IXAXFVK : TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × (Circle)) :=
  propLogicB6XQEAJICZUX _ _ _ fact57XF4PFDP6MJ factMPZTO6MXP6PY (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((ℕ → Bool) × (Circle))))
private theorem factDRZO5DRKR3WW : TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factZ4LIDUUYOPXW Shared00.fact3YBNUIIUYUH2 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factJJDDGIYBJJG7 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem factMSWEGO4TOT2V : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factJJDDGIYBJJG7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact2USS53HAVY6A : TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factMSWEGO4TOT2V Shared00.factO3ML7JGPAGWD (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ Shared00.factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact24K3UFERBLMS : ¬(PreconnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h755 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h756 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ factR65YE3TFKFCS («conditional_rule.product-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factNE23Q4ONYD7H : ¬(TotallySeparatedSpace ((ℕ → Bool) × (Circle))) :=
  have _h759 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h760 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factPCANCMQA2QR5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogicYFONIEFLNX4A _ _ _ fact24K3UFERBLMS factNE23Q4ONYD7H (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → Bool) × (Circle))) (h2 := h2))
private theorem factLTRCYO53QCVZ : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogicLWJE4IVQAAPA _ _ _ factR65YE3TFKFCS Shared00.factM6MNJHGZ2VKI (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact3TQ5MHYGYZUV : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  have _h766 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h767 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic2MUNLGQSMBXY _ _ _ _ _ Shared00.factZ4LIDUUYOPXW factLTRCYO53QCVZ («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factHUZ5VZYT23K5 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact3BELMNYEYRYN Shared00.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact2DLDXLIBVCKD : TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact7SDTHFRF2TO2 Shared00.fact74C5KRSTCBAD (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factOHYIRLZFISMB : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × (Circle))) :=
  have _h774 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h775 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAQEP42RROULG _ _ _ Shared00.factXMEK3QJDUOQB («conditional_rule.product-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factKJ7NU2Q6RXWD : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factF3TXXHE7LFMZ Shared00.factKXM4P5V2OUKI (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factASXYIJ42QRS6 : SecondCountableTopology ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factBT7MKTLRPNFQ Shared00.factZMIH2WLE7WN7 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factDS4YYQHAFCZ4 : CompletelyRegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ Shared00.factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
private theorem factIMZZWLN3YTDU : RegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDS4YYQHAFCZ4 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
private theorem factXV67EOTIOSKM : RegularSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIMZZWLN3YTDU («conditional_rule.countable-power-regular» (X := (Bool)))
private theorem fact4O67DZSQKDSK : RegularSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factXV67EOTIOSKM Shared00.factF4RIIKJRLRUL (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factDVWX535IMQZN : BaireSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factF3TXXHE7LFMZ (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
private theorem factHWNVSMV2DO66 : BaireSpace ((ℕ → Bool) × (Circle)) :=
  have _h794 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h795 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicG2J6RBBCFYJZ _ _ _ _ _ _ _ factDVWX535IMQZN Shared00.factK6TBV6VPJPSI Shared00.factMXVWA6YAETVL («conditional_rule.product-baire-transfers» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact6RPJ2WFEY2QT : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (Circle))) :=
  have _h798 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h799 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factYXUGHMYWRI77 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factLAU3OP6BE3OU : ¬(LocallyConnectedSpace ((ℕ → Bool) × (Circle))) :=
  have _h802 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h803 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZ66TQWN3CUB6 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factROKOWJ2YO4EQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogicTK75DMTXM7UQ _ _ _ _ _ _ _ _ factMPZTO6MXP6PY factASXYIJ42QRS6 factDRZO5DRKR3WW fact4O67DZSQKDSK factHWNVSMV2DO66 fact6RPJ2WFEY2QT factLAU3OP6BE3OU (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-cdh-baire-not-punctiform-implies-locally-connected» (X := ((ℕ → Bool) × (Circle))) (h7 := h7))
private theorem fact4WZG5PK5L34Q : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × (Circle))) :=
  propLogic35ABAMOZBBM3 _ _ _ factKJ7NU2Q6RXWD factROKOWJ2YO4EQ (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := ((ℕ → Bool) × (Circle))))
private theorem factL2JH5C5V5BA5 : TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJJDDGIYBJJG7 Shared00.factUGFSLWTW37TR (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact5CQYPKK6ADOA : T1Space ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.fact5GLI347YJ3VN Shared00.factOVXCWNN4WN4W (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact6WGDW7KZL7GE : TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factIFD54UPLY4ZX Shared00.factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factSBJ4Q4VBJGW3 : ¬(DiscreteTopology ((ℕ → Bool) × (Circle))) :=
  have _h814 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicFMFBO3QBI4TO _ _ Shared00.factM6MNJHGZ2VKI («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem factPBHJZZ3SHEU4 : ¬(Finite ((ℕ → Bool) × (Circle))) :=
  have _h817 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h818 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factZIAOTL3BEJVR («conditional_rule.product-finite» (X := (ℕ → Bool)) (Y := (Circle)))
private theorem fact3PYIGQG63USZ : T0Space ((ℕ → Bool) × (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factXKCA2SNCBRKI Shared00.factHJL5TOA66M42 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (Circle)))
-- 00000000001010000001000: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness0 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) := ⟨factYT33WHPABXG7, fact25E73C5ZA7E6, factTGICGY7NI65R, fact23OLVD7BFNOD, factDO6GR3VBIJAB, factOINZNPB27EPE, factMQR3O5YRODLT, fact3VYC47NRSQRZ, factCLTEPMLWBYUI, factNHQMX33O25AH, factA7AHZYG2RORE, fact544ZLTU2PVRH, factCBJDSX6XOJUP, factDSXMDROJI2GG, factQDGI53WCKHXE, factV7ZEGBQWQZ73, factGJZRSCGAG5JP, factQ2WR6HJ34H5S, fact2LJKAN4JFEPF, fact3K5EDJVTRQE7, factYVLZLT66OHND, factQ7PHYDGTWWWO, factKJNWDBNO5X6Z⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises0 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (529408 : Nat).testBit i.val) :=
  Core.mk_realises 529408 (dec_false factYT33WHPABXG7) (dec_false fact25E73C5ZA7E6) (dec_false factTGICGY7NI65R) (dec_false fact23OLVD7BFNOD) (dec_false factDO6GR3VBIJAB) (dec_false factOINZNPB27EPE) (dec_false factMQR3O5YRODLT) (dec_false fact3VYC47NRSQRZ) (dec_false factCLTEPMLWBYUI) (dec_false factNHQMX33O25AH) (dec_true factA7AHZYG2RORE) (dec_false fact544ZLTU2PVRH) (dec_true factCBJDSX6XOJUP) (dec_false factDSXMDROJI2GG) (dec_false factQDGI53WCKHXE) (dec_false factV7ZEGBQWQZ73) (dec_false factGJZRSCGAG5JP) (dec_false factQ2WR6HJ34H5S) (dec_false fact2LJKAN4JFEPF) (dec_true fact3K5EDJVTRQE7) (dec_false factYVLZLT66OHND) (dec_false factQ7PHYDGTWWWO) (dec_false factKJNWDBNO5X6Z)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow0 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, factMGHTNKCEDL53, realises0⟩
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨factGUBNEQQBM3FN, fact373ZIBCGNNOM, factYI2QWYRY3EQK, factO4YFCLF7I4BH, factV2WMEAVJ7TAC, factLSPSNZW6GY6K, factJ6U476PKFZIG, factG3T7PIHWEDBY, fact4J2KYJUDMVB6, factDUV5VWZ7IW2U, fact6T5FYDUPE3B7, factFUMGPL7HXCJ6, factVYPKQSVEREJR, factN6FDAD2BQT26, fact3YQHJZTVRGWI, factYU3A3ZTLTSJM, factZZKM35N5BSHV, factM6HWTJDDAATT, factMNDF57H7TOUR, factPHRXRTIOERRU, factJ6TI6QSLJUJI, factER6PAOQ6OADQ, factW3XLASCWFBH7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false factGUBNEQQBM3FN) (dec_false fact373ZIBCGNNOM) (dec_false factYI2QWYRY3EQK) (dec_false factO4YFCLF7I4BH) (dec_false factV2WMEAVJ7TAC) (dec_true factLSPSNZW6GY6K) (dec_false factJ6U476PKFZIG) (dec_false factG3T7PIHWEDBY) (dec_false fact4J2KYJUDMVB6) (dec_false factDUV5VWZ7IW2U) (dec_true fact6T5FYDUPE3B7) (dec_true factFUMGPL7HXCJ6) (dec_false factVYPKQSVEREJR) (dec_true factN6FDAD2BQT26) (dec_true fact3YQHJZTVRGWI) (dec_false factYU3A3ZTLTSJM) (dec_true factZZKM35N5BSHV) (dec_true factM6HWTJDDAATT) (dec_true factMNDF57H7TOUR) (dec_false factPHRXRTIOERRU) (dec_true factJ6TI6QSLJUJI) (dec_false factER6PAOQ6OADQ) (dec_false factW3XLASCWFBH7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact6QPCKNAFKI3I, realises18⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨factIJ7R42E4FJN5, factKN3MUH4TIKIJ, fact5MPOZSYGTPOQ, fact6MF3Z5LCQDHN, factKX2ES6SPGADM, factBYUNMEO4Q7XY, factBUWS6JZH63VO, factDGHGQAO7AB34, factX5Z7OQBXOFSV, fact2DNH2YDPMXVT, factNICDYS6S3XQ3, factSJQYQVUKKKNL, factGXXQXTD6E4ZK, fact6X4U7Z234FLY, factDCV4ZM2TR45Y, factXDCMH4555MEE, factUI47OSZNQXPI, fact7UVGM5IEN7G7, factSXUMSCSYUWVI, factQFNLML24HTQU, factZIZLDPF6HENS, factFBXSNY4KPW3S, factGGIPGMNQPMPN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false factIJ7R42E4FJN5) (dec_false factKN3MUH4TIKIJ) (dec_false fact5MPOZSYGTPOQ) (dec_false fact6MF3Z5LCQDHN) (dec_false factKX2ES6SPGADM) (dec_true factBYUNMEO4Q7XY) (dec_true factBUWS6JZH63VO) (dec_true factDGHGQAO7AB34) (dec_false factX5Z7OQBXOFSV) (dec_false fact2DNH2YDPMXVT) (dec_true factNICDYS6S3XQ3) (dec_true factSJQYQVUKKKNL) (dec_false factGXXQXTD6E4ZK) (dec_true fact6X4U7Z234FLY) (dec_true factDCV4ZM2TR45Y) (dec_true factXDCMH4555MEE) (dec_true factUI47OSZNQXPI) (dec_true fact7UVGM5IEN7G7) (dec_true factSXUMSCSYUWVI) (dec_false factQFNLML24HTQU) (dec_true factZIZLDPF6HENS) (dec_false factFBXSNY4KPW3S) (dec_false factGGIPGMNQPMPN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, factHER53Q36RPW2, realises23⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared00.fact5L5GDQRN34BW, Shared00.factGLFI637JXYDA, Shared00.factVSCMPKVDORVT, Shared00.fact5XGENBAJDT2P, Shared00.factX3D5YINU6XVZ, factNFWYFAVUKHAK, Shared00.fact3YBNUIIUYUH2, Shared00.factO3ML7JGPAGWD, factIVY3XMVLK3UM, factI7IZYWDJXR2T, Shared00.factMPOZHKJOSQ6I, Shared00.fact74C5KRSTCBAD, Shared00.factBKJEVG7OKWW4, Shared00.factNBVA7GFR3M6M, Shared00.factWA4Q7P5DOF7M, Shared00.factUGFSLWTW37TR, Shared00.factOVXCWNN4WN4W, Shared00.factWAWTMTDH57HF, Shared00.factZDGZINGKFVX6, Shared00.fact7IOEVKABKI3D, Shared00.factIY3QLZ5QH3WA, Shared00.factUJDPTQDS4S74, Shared00.factJETZUMMSPDJB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared00.fact5L5GDQRN34BW) (dec_false Shared00.factGLFI637JXYDA) (dec_false Shared00.factVSCMPKVDORVT) (dec_false Shared00.fact5XGENBAJDT2P) (dec_false Shared00.factX3D5YINU6XVZ) (dec_true factNFWYFAVUKHAK) (dec_true Shared00.fact3YBNUIIUYUH2) (dec_true Shared00.factO3ML7JGPAGWD) (dec_true factIVY3XMVLK3UM) (dec_false factI7IZYWDJXR2T) (dec_true Shared00.factMPOZHKJOSQ6I) (dec_true Shared00.fact74C5KRSTCBAD) (dec_false Shared00.factBKJEVG7OKWW4) (dec_true Shared00.factNBVA7GFR3M6M) (dec_true Shared00.factWA4Q7P5DOF7M) (dec_true Shared00.factUGFSLWTW37TR) (dec_true Shared00.factOVXCWNN4WN4W) (dec_true Shared00.factWAWTMTDH57HF) (dec_true Shared00.factZDGZINGKFVX6) (dec_true Shared00.fact7IOEVKABKI3D) (dec_true Shared00.factIY3QLZ5QH3WA) (dec_false Shared00.factUJDPTQDS4S74) (dec_false Shared00.factJETZUMMSPDJB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared00.factHJL5TOA66M42, realises29⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨Shared00.fact6TTNJ44ZKYAK, Shared00.factVVDGSHEDHXAW, Shared00.factY2JJ42KV6553, Shared00.fact63YOKCFWM37N, Shared00.factIOQ6Q43AIWP6, Shared00.factR2C7GIIIXY3Z, Shared00.factZ7X4W6W3XNOM, Shared00.factQ4F3KMPHVJKR, factDWDE2TH7222K, factUYKOTPCIKLWM, factRP75FMURJGTY, factG4IIN77EWU3S, Shared00.fact3XDCPFZ2Y5CU, factSRZT5OKAQLYX, fact5HGB5JK5XPOU, Shared00.factMCX7EKVT3VTI, Shared00.factIVLTXHFEXM4G, Shared00.factLKYBW25C66W2, Shared00.factDQORMFDCDOSA, Shared00.factL2AEPAGEGLDJ, Shared00.factGV3FNNNYAAQM, Shared00.fact7MBE5QM3AHDX, Shared00.fact5IWEQYX7BZJ7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false Shared00.fact6TTNJ44ZKYAK) (dec_true Shared00.factVVDGSHEDHXAW) (dec_true Shared00.factY2JJ42KV6553) (dec_true Shared00.fact63YOKCFWM37N) (dec_true Shared00.factIOQ6Q43AIWP6) (dec_true Shared00.factR2C7GIIIXY3Z) (dec_true Shared00.factZ7X4W6W3XNOM) (dec_true Shared00.factQ4F3KMPHVJKR) (dec_true factDWDE2TH7222K) (dec_true factUYKOTPCIKLWM) (dec_true factRP75FMURJGTY) (dec_true factG4IIN77EWU3S) (dec_false Shared00.fact3XDCPFZ2Y5CU) (dec_true factSRZT5OKAQLYX) (dec_true fact5HGB5JK5XPOU) (dec_true Shared00.factMCX7EKVT3VTI) (dec_true Shared00.factIVLTXHFEXM4G) (dec_true Shared00.factLKYBW25C66W2) (dec_true Shared00.factDQORMFDCDOSA) (dec_false Shared00.factL2AEPAGEGLDJ) (dec_true Shared00.factGV3FNNNYAAQM) (dec_true Shared00.fact7MBE5QM3AHDX) (dec_true Shared00.fact5IWEQYX7BZJ7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared00.factKP2X2MM4NWXY, realises47⟩
-- 01111100001000000010001: sum(four-point-crown, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (Bool)))) ∧ (Finite ((TopologyByExample.FourPointCrown) ⊕ (Bool))) := ⟨factQYYL6C5RB2M4, factIFYHXJGMJRYY, factWXVUE4NSDZXQ, fact6IOGPILSJZQI, fact7ZD4ZNFDE42H, factGDWHTJABMWBS, factWVRI6SQIJ7BW, factIEYQRAKPKJE2, factVXQQCBMP2UIW, factQJAIMCZZRVJD, factDGHUFYYV4XY4, factK3WHMANSLMHO, factPEVKTCJBHIDK, fact4R72Y3SU6BPX, factMAIUBHV43GZY, fact5PGU4VYJAX37, fact2CCNV3R3GIKW, factCT6FHAKHTSB5, factSVAW35OM2LLB, factZBZJ4QFCEGES, factHLHLSYTXTXOC, fact2B5K2P2WGHYM, factACFQZZAJHY4Z⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (Bool)) = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  Core.mk_realises 4457534 (dec_false factQYYL6C5RB2M4) (dec_true factIFYHXJGMJRYY) (dec_true factWXVUE4NSDZXQ) (dec_true fact6IOGPILSJZQI) (dec_true fact7ZD4ZNFDE42H) (dec_true factGDWHTJABMWBS) (dec_false factWVRI6SQIJ7BW) (dec_false factIEYQRAKPKJE2) (dec_false factVXQQCBMP2UIW) (dec_false factQJAIMCZZRVJD) (dec_true factDGHUFYYV4XY4) (dec_false factK3WHMANSLMHO) (dec_false factPEVKTCJBHIDK) (dec_false fact4R72Y3SU6BPX) (dec_false factMAIUBHV43GZY) (dec_false fact5PGU4VYJAX37) (dec_false fact2CCNV3R3GIKW) (dec_false factCT6FHAKHTSB5) (dec_true factSVAW35OM2LLB) (dec_false factZBZJ4QFCEGES) (dec_false factHLHLSYTXTXOC) (dec_false fact2B5K2P2WGHYM) (dec_true factACFQZZAJHY4Z)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4457534 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (Bool)), inferInstance, factNK2J6Q3RY5YU, realises67⟩
-- 00000000001010000010000: sum(finite-discrete, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact6BTXTZXFB5GN, factTZ3IMXXVVU5B, factLSQB5TKG4HF5, factMHIO3UV7C35N, factK4GBFSHZV5KY, factNGWDL6RNV7HR, factQGRBGZR7FMPL, factJ3SFLTWBNUJT, factRVDSKTDLB6UP, factA5IEXAODOYOO, factXWVF76DCPFMK, factKZGOBJYR2MAT, factKQWSF7XA4HDZ, factJIDSQHKFO44Y, fact2QIFAXZNNS4C, factTNQSX7VWFT7N, factSF3UZ2FUFDDX, factOSMEXVE2TVST, factOLVU7GL6WE4I, factG2SSCLB7BU75, factBVKRQO53OKIR, factXCEOX3HMI5ZL, factKRNM5SYALVLJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (267264 : Nat).testBit i.val) :=
  Core.mk_realises 267264 (dec_false fact6BTXTZXFB5GN) (dec_false factTZ3IMXXVVU5B) (dec_false factLSQB5TKG4HF5) (dec_false factMHIO3UV7C35N) (dec_false factK4GBFSHZV5KY) (dec_false factNGWDL6RNV7HR) (dec_false factQGRBGZR7FMPL) (dec_false factJ3SFLTWBNUJT) (dec_false factRVDSKTDLB6UP) (dec_false factA5IEXAODOYOO) (dec_true factXWVF76DCPFMK) (dec_false factKZGOBJYR2MAT) (dec_true factKQWSF7XA4HDZ) (dec_false factJIDSQHKFO44Y) (dec_false fact2QIFAXZNNS4C) (dec_false factTNQSX7VWFT7N) (dec_false factSF3UZ2FUFDDX) (dec_false factOSMEXVE2TVST) (dec_true factOLVU7GL6WE4I) (dec_false factG2SSCLB7BU75) (dec_false factBVKRQO53OKIR) (dec_false factXCEOX3HMI5ZL) (dec_false factKRNM5SYALVLJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267264 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, factFKQR2OR6ZYBP, realises100⟩
-- 00000000001101001100100: sum(cantor-set, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness110 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (ℚ)))) ∧ (T1Space ((ℕ → Bool) ⊕ (ℚ))) ∧ (T2Space ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(CompactSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℚ)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (ℚ)))) := ⟨factCXU6M7RVLCNJ, factSCEGUIKQJYDF, factJXTDI7ZTU7Z3, factO4FQKGOSBML3, factKI555EP3NA5V, factZZGUYGS6TPJN, fact23ZCJXWLH2SW, factLPM5PEW745WI, factY4FVV5JFIZJ3, fact3OGYKN4ZM4BM, factQVWGP4EHJXVD, factVVDBCYJHMZLV, factUZWVLN3SRCE6, factVRUVMPNL4LPN, factS4Q7FE5J2VDG, fact4WZNCQ5W46SD, fact6LBEGFWIBEYI, fact6SJS2RPRNADF, fact5IKWYYBMMRMM, factIYITFDGVXLG5, factX7JQEN5CEFPW, fact5PG7TZ7BKY62, fact4H2YPLQCCSRS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises110 : Core.studyRow ((ℕ → Bool) ⊕ (ℚ)) = (fun i ↦ (1256448 : Nat).testBit i.val) :=
  Core.mk_realises 1256448 (dec_false factCXU6M7RVLCNJ) (dec_false factSCEGUIKQJYDF) (dec_false factJXTDI7ZTU7Z3) (dec_false factO4FQKGOSBML3) (dec_false factKI555EP3NA5V) (dec_false factZZGUYGS6TPJN) (dec_false fact23ZCJXWLH2SW) (dec_false factLPM5PEW745WI) (dec_false factY4FVV5JFIZJ3) (dec_false fact3OGYKN4ZM4BM) (dec_true factQVWGP4EHJXVD) (dec_true factVVDBCYJHMZLV) (dec_false factUZWVLN3SRCE6) (dec_true factVRUVMPNL4LPN) (dec_false factS4Q7FE5J2VDG) (dec_false fact4WZNCQ5W46SD) (dec_true fact6LBEGFWIBEYI) (dec_true fact6SJS2RPRNADF) (dec_false fact5IKWYYBMMRMM) (dec_false factIYITFDGVXLG5) (dec_true factX7JQEN5CEFPW) (dec_false fact5PG7TZ7BKY62) (dec_false fact4H2YPLQCCSRS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1256448 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (ℚ)), inferInstance, factH3FLZU6XND3X, realises110⟩
-- 00000000001101101100100: sum(baire-metric-c, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)))) := ⟨factLHUU3BBNGTNC, factYLEAFUAMOVFW, factCMBQSJTINOV2, fact27URWKDMT3FS, factQQXWR6SSFVBM, factTWP4TPIV6PEE, factGY2TMA5XJ64C, factHWBZZKGL2C4F, factLZX7RQWGLCAS, factOENVJY5RUUC2, fact3XHBTJUBHZS4, fact77KPKDYOMZCS, factWYG3E6VCQHKS, factKEURULBWX2YW, factGFFCRQQM54MX, factHWWJRUNK5OUC, factONKABFPFHHUQ, factSK2OHVQ2OPOD, factVNFKQMVAM2SY, factZFYENBW3C7Z3, factIICFCENS3NSM, fact3655EG64FLIC, factTQOABNZ5PDHU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)) = (fun i ↦ (1272832 : Nat).testBit i.val) :=
  Core.mk_realises 1272832 (dec_false factLHUU3BBNGTNC) (dec_false factYLEAFUAMOVFW) (dec_false factCMBQSJTINOV2) (dec_false fact27URWKDMT3FS) (dec_false factQQXWR6SSFVBM) (dec_false factTWP4TPIV6PEE) (dec_false factGY2TMA5XJ64C) (dec_false factHWBZZKGL2C4F) (dec_false factLZX7RQWGLCAS) (dec_false factOENVJY5RUUC2) (dec_true fact3XHBTJUBHZS4) (dec_true fact77KPKDYOMZCS) (dec_false factWYG3E6VCQHKS) (dec_true factKEURULBWX2YW) (dec_true factGFFCRQQM54MX) (dec_false factHWWJRUNK5OUC) (dec_true factONKABFPFHHUQ) (dec_true factSK2OHVQ2OPOD) (dec_false factVNFKQMVAM2SY) (dec_false factZFYENBW3C7Z3) (dec_true factIICFCENS3NSM) (dec_false fact3655EG64FLIC) (dec_false factTQOABNZ5PDHU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1272832 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (ℕ → Bool)), inferInstance, factD66LJE722DC2, realises114⟩
-- 00000100001000000010000: sum(four-point-crown, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)))) := ⟨fact2VAWHQCLAS4A, factXJTNS53AWSOH, factO2WIU7ZRR674, factYH7PH3AMGHNT, factFSNYW427SXNH, factMLSC3HJXJ77H, fact5MJVFVLV7TZ6, fact525BL4YHSGZR, factM4KV7C42XV2E, fact4OYR77WBX755, factHDJKAIUGYIPB, fact7CTXU6LPDIDH, factOSEZITPCFZZ7, factLDHIKX7KDNEQ, factR7EB6F4UNILS, factJW4OHIADTVCS, fact44IO3FC2TCXR, fact7R3P3YSIA4IS, factNXXLU3G75BM7, factU4CPISOUI2I5, factADZNNTABVKQI, factXF72GBNBIP77, factIAXQJW2LF3NU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)) = (fun i ↦ (263200 : Nat).testBit i.val) :=
  Core.mk_realises 263200 (dec_false fact2VAWHQCLAS4A) (dec_false factXJTNS53AWSOH) (dec_false factO2WIU7ZRR674) (dec_false factYH7PH3AMGHNT) (dec_false factFSNYW427SXNH) (dec_true factMLSC3HJXJ77H) (dec_false fact5MJVFVLV7TZ6) (dec_false fact525BL4YHSGZR) (dec_false factM4KV7C42XV2E) (dec_false fact4OYR77WBX755) (dec_true factHDJKAIUGYIPB) (dec_false fact7CTXU6LPDIDH) (dec_false factOSEZITPCFZZ7) (dec_false factLDHIKX7KDNEQ) (dec_false factR7EB6F4UNILS) (dec_false factJW4OHIADTVCS) (dec_false fact44IO3FC2TCXR) (dec_false fact7R3P3YSIA4IS) (dec_true factNXXLU3G75BM7) (dec_false factU4CPISOUI2I5) (dec_false factADZNNTABVKQI) (dec_false factXF72GBNBIP77) (dec_false factIAXQJW2LF3NU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (263200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ → Bool)), inferInstance, factOMJV6RZY5LPB, realises137⟩
-- 00110000001100001000000: sum(cofinite-refinement-gap-grid, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) := ⟨factUV6XQFZTP7RQ, factQ2VUSSZ2NJDY, factGLAJUU4TA6PR, factICAN3HTWHGLV, factC3BHW7RNWWWZ, fact2AQDRNNNVYOH, factHXXSRIZ2BSFW, fact4ZK33JXNH7ZW, factOJ7ZENZWDWD3, factIEPJZIKPJNGD, factEDKKRQA4BKFM, factXPREZLIQQCS6, fact6QNTYKLVYNDA, fact6GOJIDUW6754, fact367CTSXHDJQK, factRSCDOUTMURPN, factJHQIXFIXPYWM, factVG24VSIVP7BO, fact4KYFQEE2FATO, factU776UIJF2Q54, factTBCT5EE2WA4R, factBOCAXUGIQO2M, factQD5CW7QF65AS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)) = (fun i ↦ (68620 : Nat).testBit i.val) :=
  Core.mk_realises 68620 (dec_false factUV6XQFZTP7RQ) (dec_false factQ2VUSSZ2NJDY) (dec_true factGLAJUU4TA6PR) (dec_true factICAN3HTWHGLV) (dec_false factC3BHW7RNWWWZ) (dec_false fact2AQDRNNNVYOH) (dec_false factHXXSRIZ2BSFW) (dec_false fact4ZK33JXNH7ZW) (dec_false factOJ7ZENZWDWD3) (dec_false factIEPJZIKPJNGD) (dec_true factEDKKRQA4BKFM) (dec_true factXPREZLIQQCS6) (dec_false fact6QNTYKLVYNDA) (dec_false fact6GOJIDUW6754) (dec_false fact367CTSXHDJQK) (dec_false factRSCDOUTMURPN) (dec_true factJHQIXFIXPYWM) (dec_false factVG24VSIVP7BO) (dec_false fact4KYFQEE2FATO) (dec_false factU776UIJF2Q54) (dec_false factTBCT5EE2WA4R) (dec_false factBOCAXUGIQO2M) (dec_false factQD5CW7QF65AS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68620 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)), inferInstance, factCM6LFK3Q75NH, realises171⟩
-- 01111100000010001100100: sum(finite-discrete, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness180 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨factFFCUBDSFAHYK, factNG7R6YUQ4W7B, factFFXJRDWIDO45, factV57BTPZLKDHI, fact5VPZNUI7R7PH, factVSX2JHRQJE4Z, factQ5MI3NN6HJIG, factLT352YJSZ6RO, fact4JUBQUESVXHV, factTI6JA6R757VA, factDSVH7QNJMIGL, factFZLVCHGLGX6P, factFEUTZ5F3ZBHE, factJYA4SBQIHUSO, factHSBGKZ5NJFJZ, factTHL7YDFI5PM7, factUCNDPZGV2SHY, factCH2OHZFXOPF5, factWUBC3TY7VIJD, factFNKDIPPQGUKO, factOLXQUIBNHFZF, fact2BRTOUAEZPKQ, factIF7DMRTM2PL3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises180 : Core.studyRow ((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  Core.mk_realises 1249342 (dec_false factFFCUBDSFAHYK) (dec_true factNG7R6YUQ4W7B) (dec_true factFFXJRDWIDO45) (dec_true factV57BTPZLKDHI) (dec_true fact5VPZNUI7R7PH) (dec_true factVSX2JHRQJE4Z) (dec_false factQ5MI3NN6HJIG) (dec_false factLT352YJSZ6RO) (dec_false fact4JUBQUESVXHV) (dec_false factTI6JA6R757VA) (dec_false factDSVH7QNJMIGL) (dec_false factFZLVCHGLGX6P) (dec_true factFEUTZ5F3ZBHE) (dec_false factJYA4SBQIHUSO) (dec_false factHSBGKZ5NJFJZ) (dec_false factTHL7YDFI5PM7) (dec_true factUCNDPZGV2SHY) (dec_true factCH2OHZFXOPF5) (dec_false factWUBC3TY7VIJD) (dec_false factFNKDIPPQGUKO) (dec_true factOLXQUIBNHFZF) (dec_false fact2BRTOUAEZPKQ) (dec_false factIF7DMRTM2PL3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow180 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249342 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, factIP4Z5V7AY7FD, realises180⟩
-- 00000100001100001110100: sum(cantor-set, dyadic-solenoid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness190 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (T1Space ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (T2Space ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)))) := ⟨factR76UH4I6J6GD, fact37PEMD2OK7Q5, fact5JX5KMSCUTCJ, fact2SQ4MU65SS6G, fact4F5YNIPLUB3N, factFGL54MRWZWVX, factKYLPJR7B6ED6, factMBAJAWAQS6Y4, factTMPORX7VAGOP, fact7OJX76XTFKBO, factJZQ5ZIJI7TJ3, factYG47JF4QNLRO, factP4ZNJH4JOZEL, factZJB4CYDBDHG3, factW6P5BOGSW7ZA, factLNAW2KJJ6OPJ, fact5NRJLZ7XKC5Y, factXS4TUBQRCYFI, factLBYQVGOAHXPY, factID5453T7M6RR, factNKU6ZAL26NQ3, factKL4Y2FMDRURA, factM22QSZELC6ML⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises190 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)) = (fun i ↦ (1510432 : Nat).testBit i.val) :=
  Core.mk_realises 1510432 (dec_false factR76UH4I6J6GD) (dec_false fact37PEMD2OK7Q5) (dec_false fact5JX5KMSCUTCJ) (dec_false fact2SQ4MU65SS6G) (dec_false fact4F5YNIPLUB3N) (dec_true factFGL54MRWZWVX) (dec_false factKYLPJR7B6ED6) (dec_false factMBAJAWAQS6Y4) (dec_false factTMPORX7VAGOP) (dec_false fact7OJX76XTFKBO) (dec_true factJZQ5ZIJI7TJ3) (dec_true factYG47JF4QNLRO) (dec_false factP4ZNJH4JOZEL) (dec_false factZJB4CYDBDHG3) (dec_false factW6P5BOGSW7ZA) (dec_false factLNAW2KJJ6OPJ) (dec_true fact5NRJLZ7XKC5Y) (dec_true factXS4TUBQRCYFI) (dec_true factLBYQVGOAHXPY) (dec_false factID5453T7M6RR) (dec_true factNKU6ZAL26NQ3) (dec_false factKL4Y2FMDRURA) (dec_false factM22QSZELC6ML)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1510432 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.DyadicSolenoid.Space)), inferInstance, factEI3K6JEBZWVS, realises190⟩
-- 00000111001100011110100: product(cantor-set, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness193 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) × (Circle))) ∧ (T1Space ((ℕ → Bool) × (Circle))) ∧ (T2Space ((ℕ → Bool) × (Circle))) ∧ (CompactSpace ((ℕ → Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (Circle))) ∧ (¬(DiscreteTopology ((ℕ → Bool) × (Circle)))) ∧ (¬(Finite ((ℕ → Bool) × (Circle)))) := ⟨fact6G4LI3S2ZGD4, fact22PSSK6MD5CX, factJPVFAOEF4Z3Q, factJQDQ44DG6XTQ, factFCMFGNL7Z36Y, fact6LKW6IXAXFVK, factDRZO5DRKR3WW, fact2USS53HAVY6A, factPCANCMQA2QR5, fact3TQ5MHYGYZUV, factHUZ5VZYT23K5, fact2DLDXLIBVCKD, factOHYIRLZFISMB, fact4WZG5PK5L34Q, factROKOWJ2YO4EQ, factL2JH5C5V5BA5, fact5CQYPKK6ADOA, factMPZTO6MXP6PY, fact57XF4PFDP6MJ, fact24K3UFERBLMS, fact6WGDW7KZL7GE, factSBJ4Q4VBJGW3, factPBHJZZ3SHEU4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises193 : Core.studyRow ((ℕ → Bool) × (Circle)) = (fun i ↦ (1543392 : Nat).testBit i.val) :=
  Core.mk_realises 1543392 (dec_false fact6G4LI3S2ZGD4) (dec_false fact22PSSK6MD5CX) (dec_false factJPVFAOEF4Z3Q) (dec_false factJQDQ44DG6XTQ) (dec_false factFCMFGNL7Z36Y) (dec_true fact6LKW6IXAXFVK) (dec_true factDRZO5DRKR3WW) (dec_true fact2USS53HAVY6A) (dec_false factPCANCMQA2QR5) (dec_false fact3TQ5MHYGYZUV) (dec_true factHUZ5VZYT23K5) (dec_true fact2DLDXLIBVCKD) (dec_false factOHYIRLZFISMB) (dec_false fact4WZG5PK5L34Q) (dec_false factROKOWJ2YO4EQ) (dec_true factL2JH5C5V5BA5) (dec_true fact5CQYPKK6ADOA) (dec_true factMPZTO6MXP6PY) (dec_true fact57XF4PFDP6MJ) (dec_false fact24K3UFERBLMS) (dec_true fact6WGDW7KZL7GE) (dec_false factSBJ4Q4VBJGW3) (dec_false factPBHJZZ3SHEU4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1543392 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) × (Circle)), inferInstance, fact3PYIGQG63USZ, realises193⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
