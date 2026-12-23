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
import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardNatPower
import TopologyByExample.Cardinals.StandardProducts
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.NonseparableRigidCW
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMill.All
public import TopologyByExample.Spaces.VanMill.Construction
import TopologyByExample.Spaces.VanMill.Main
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
import TopologyByExample.Theorems.CompactOpenHomeoProducts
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.PowerGroups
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
private noncomputable abbrev sp3U74GXXBV77K := (Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))
private noncomputable abbrev spEHCMTYBJJRK7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)
private noncomputable abbrev spJBPIJ6OONQLY := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)
private noncomputable abbrev spLRIHGBIMKXWD := (TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)
private noncomputable abbrev spAMKKGURA4SJ7 := ℕ → (TopologyByExample.NaturalsSupercontinuumPower)
private noncomputable abbrev spVI7NRMCSDGDF := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private noncomputable abbrev spZZW65C32ZN65 := (Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)
private noncomputable abbrev spM5UCXF2ZD2BL := (CofiniteTopology ℕ) ⊕ (Unit)
private theorem factGFZSDJJIK2FV : ¬(TopologyByExample.RigidSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factLVJBCTU7ZSYT (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem factP4SLVQTDDE4Y : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicJTINVRQPEKBV _ _ _ factGFZSDJJIK2FV («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (unitInterval)))
private theorem fact45A7SH5DQAM6 : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
private theorem factCYP4SB35YYAA : ¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact45A7SH5DQAM6 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (unitInterval)))
private theorem factLNTDUGHP3H7P : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogicJTINVRQPEKBV _ _ _ factCYP4SB35YYAA («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem fact3VAE4XG6XOHY : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogicJTINVRQPEKBV _ _ _ fact45A7SH5DQAM6 («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem factZ6WADMGYZCXK : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factLVJBCTU7ZSYT («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
private theorem factGQDQHHCK6LLV : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_torsion
private theorem factLRHNEEXXXNIE : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval))) :=
  propLogicJTINVRQPEKBV _ _ _ factGQDQHHCK6LLV («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h16 : Nonempty Unit := inferInstance
  exact h16
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h18 : Nonempty unitInterval := inferInstance
  exact h18
private theorem factIYT57N6H7L5B : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval)) :=
  have _h17 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h19 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact6KX7BNVQRFFG Shared01.fact5JPBM4WDLINM Shared01.factJWK5HB6SLX2M («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (unitInterval)))
private theorem factFJ4AJCWHI3TC : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  have _h22 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h23 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6OFR34LWC3U _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.factV37E7SMVNWYK («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem factD7GQBCVYT2TP : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ factFJ4AJCWHI3TC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem factWRYPHNLX4XU6 : ¬(PreconnectedSpace ((Unit) ⊕ (unitInterval))) :=
  have _h29 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h30 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (unitInterval)))
private theorem factDWCFZWYKL2UK : ¬(TotallySeparatedSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factE2CNKZ7YCZ4Q («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (unitInterval)))
private theorem factGSR43VI53EA5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicYFONIEFLNX4A _ _ _ factWRYPHNLX4XU6 factDWCFZWYKL2UK (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem fact3A2K7IDCQW6I : ¬(DiscreteTopology ((Unit) ⊕ (unitInterval))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2ITWKRYHGREN («conditional_rule.sum-discrete» (X := (Unit)) (Y := (unitInterval)))
private theorem factLZNGC5FI6AAA : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicLWJE4IVQAAPA _ _ _ factWRYPHNLX4XU6 fact3A2K7IDCQW6I (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (unitInterval))) (h2 := h2))
private theorem factLAXL4CUNMUST : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factOLGLR5ZMB4EB Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem factICGWYPU2K5NI : ¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factA5JIJKCBSY3V («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (unitInterval)))
private theorem factCHTOVR3H3WPT : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval)) :=
  have _h44 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h45 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN Shared01.factJWK5HB6SLX2M («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (unitInterval)))
private theorem factIACTOJQL22O7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYLYQLWGB652H («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (unitInterval)))
private theorem fact67EHRVAEGR3I : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval))) :=
  propLogic6A4MAT34OTS3 _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factOJZBE3JPJAET Shared01.factT7JRU7IEPCOS Shared01.fact56263QZYBQ4A Shared01.factJWK5HB6SLX2M Shared01.factUN2MJVDYFL6M («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (unitInterval)))
private theorem factXVCDPHNJV5VL : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval))) :=
  propLogicHSOW4744KAQM _ _ factD7GQBCVYT2TP (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (unitInterval))))
private theorem factPHX5QDLQJFJF : T1Space ((Unit) ⊕ (unitInterval)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGXCD5IOTW6PQ Shared01.factG5PJV4MCKXPT («conditional_rule.sum-t1» (X := (Unit)) (Y := (unitInterval)))
private theorem factMWEXWYRYERUG : T2Space ((Unit) ⊕ (unitInterval)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3FCIORDIKNBW Shared01.factSS6P6ERTSIAR («conditional_rule.sum-t2» (X := (Unit)) (Y := (unitInterval)))
private theorem factZN4HUXDE4XE6 : CompactSpace ((Unit) ⊕ (unitInterval)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUWJ5QALIGAHT Shared01.fact4WUNBJAIIFDP («conditional_rule.sum-compact» (X := (Unit)) (Y := (unitInterval)))
private theorem factRZER46I5OFQW : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFMB24NQOEDL6 Shared01.factPWAVRZOKONXE («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (unitInterval)))
private theorem factIRWK4BDDJAYP : ¬(Finite unitInterval) := @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
private theorem factKZJIEJXAE223 : ¬(Finite ((Unit) ⊕ (unitInterval))) :=
  propLogicFV2LFWBCLOWO _ _ _ factIRWK4BDDJAYP («conditional_rule.sum-finite» (X := (Unit)) (Y := (unitInterval)))
private theorem factQC6I3KGXP2KL : T0Space ((Unit) ⊕ (unitInterval)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4D5NKS2MQEVE Shared01.factRUTNTL5GGJM3 («conditional_rule.sum-t0» (X := (Unit)) (Y := (unitInterval)))
private theorem factP6UGMGSTBWJO : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogicHSOW4744KAQM _ _ Shared01.factEMRU5SGVZJPA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem fact5CNKUXZC3NKR : ¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factP6UGMGSTBWJO (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (unitInterval)))
private theorem factC2AWSOCZBH6H : ¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ Shared01.factEMRU5SGVZJPA (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem factV3HTXN5P3LTO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogicHSOW4744KAQM _ _ factP6UGMGSTBWJO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem factBBPBHLYUOVGR : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Circle)))
private theorem factO6SFUNYWPHYV : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factGLFI637JXYDA («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem factRMVWJKDBCDPF : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factVSCMPKVDORVT («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem fact7QSNM2OF3XQY : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.fact5XGENBAJDT2P («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem factV2PWTVZZOHEO : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle))) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factX3D5YINU6XVZ («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Circle)))
private theorem factNFWYFAVUKHAK : TopologyByExample.CompactOpenHomeoGroup Circle :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h87 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h87
private theorem factX4F4N7R7WDY2 : TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle)) :=
  have _h86 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h88 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact6KX7BNVQRFFG factNFWYFAVUKHAK Shared01.factG3RFBMITES34 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHEEW7LU6CTCF : Nontrivial Circle := by
  have h92 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h92
private theorem factLQFUSHOZTDHD : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle))) :=
  have _h91 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h93 : Nontrivial Circle := conditionHEEW7LU6CTCF
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.fact7IOEVKABKI3D («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (Circle)))
private theorem fact5VJ3JD5JIN54 : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogicHSOW4744KAQM _ _ factLQFUSHOZTDHD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem fact4U7DGQE27SV4 : ¬(PreconnectedSpace ((Unit) ⊕ (Circle))) :=
  have _h99 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h100 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Circle)))
private theorem fact4CYXIFY6FIOS : ¬(TotallySeparatedSpace ((Unit) ⊕ (Circle))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Circle)))
private theorem factUPVV7DCP66V3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogicYFONIEFLNX4A _ _ _ fact4U7DGQE27SV4 fact4CYXIFY6FIOS (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem factIBVHYT2FVNNU : ¬(DiscreteTopology ((Unit) ⊕ (Circle))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Circle)))
private theorem factPXFOCHFDUJTG : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle))) :=
  propLogicLWJE4IVQAAPA _ _ _ fact4U7DGQE27SV4 factIBVHYT2FVNNU (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (Circle))) (h2 := h2))
private theorem factEQGWRAJMUORG : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factOLGLR5ZMB4EB Shared01.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Circle)))
private theorem factNBVA7GFR3M6M : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
private theorem fact74C5KRSTCBAD : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factNBVA7GFR3M6M (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
private theorem factDCKP2QHGOFIM : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIQA5ETZ4WE6D fact74C5KRSTCBAD («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Circle)))
private theorem factSANIPS26FWKM : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle)) :=
  have _h116 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h117 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN Shared01.factG3RFBMITES34 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Circle)))
private theorem factO3JDLS6GHUND : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJ6SKHGAGWVHS factNBVA7GFR3M6M («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact6OKEUDQWNDLS : TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factMX2RCWVFLGQL Shared01.factWA4Q7P5DOF7M (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Unit)) (Y := (Circle)))
private theorem fact6UK3F37VHSH4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle))) :=
  propLogicHSOW4744KAQM _ _ fact5VJ3JD5JIN54 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (Circle))))
private theorem factFWCF4QJ7ASVV : T1Space ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGXCD5IOTW6PQ Shared01.factOVXCWNN4WN4W («conditional_rule.sum-t1» (X := (Unit)) (Y := (Circle)))
private theorem factFWBWZPWDOFKR : T2Space ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3FCIORDIKNBW Shared01.factWAWTMTDH57HF («conditional_rule.sum-t2» (X := (Unit)) (Y := (Circle)))
private theorem factM5T4O5VIYFSA : CompactSpace ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUWJ5QALIGAHT Shared01.factZDGZINGKFVX6 («conditional_rule.sum-compact» (X := (Unit)) (Y := (Circle)))
private theorem fact2525TLTLT22F : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMB24NQOEDL6 Shared01.factIY3QLZ5QH3WA («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Circle)))
private theorem factVTP4NLU3RKLI : ¬(Finite ((Unit) ⊕ (Circle))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Unit)) (Y := (Circle)))
private theorem factF5HJ3LRWGWS4 : T0Space ((Unit) ⊕ (Circle)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4D5NKS2MQEVE Shared01.factHJL5TOA66M42 («conditional_rule.sum-t0» (X := (Unit)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63QZDCAEQGTF : Nontrivial TopologyByExample.RigidDendrite := by
  have h139 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h139
private theorem fact4QXIC5ZGSRTJ : TopologyByExample.RigidSpace (spVI7NRMCSDGDF) :=
  have _h138 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h140 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicVQ3EHAWWT74D _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.fact23SI44P6WRE5 Shared01.factXADWT2GUID4E Shared01.factFDPGZ3E24H55 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ2AUPKB7IKKZ : Nonempty TopologyByExample.RigidDendrite := by
  have h144 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h144
private theorem factUIIGGU7A4BNO : TopologyByExample.FiniteHomeomorphismGroup (spVI7NRMCSDGDF) :=
  have _h143 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h145 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicZF5VVIBR6TYK _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factMRLWKAAAPLYF Shared01.factMAVZJS7AY3QH Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factEWHJYILBVKK4 : TopologyByExample.CountableHomeomorphismGroup (spVI7NRMCSDGDF) :=
  have _h148 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h149 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factKLZ5NKU754W7 Shared01.factAQ7LD2JMBBD4 Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factFRSMY5R5MIMD : TopologyByExample.AbelianHomeomorphismGroup (spVI7NRMCSDGDF) :=
  have _h152 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h153 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact3I7WSCRIXY7S Shared01.factPHJ3POTOXQDZ Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact3P4HNDDIAQEO : TopologyByExample.TorsionHomeomorphismGroup (spVI7NRMCSDGDF) :=
  have _h156 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h157 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLMLLR55AU2CK _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factYWKN43VUY37S Shared01.factNK5X2I7OBCKB Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factXEXLJTNMH2VV : TopologyByExample.CompactOpenHomeoGroup (spVI7NRMCSDGDF) :=
  have _h160 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h161 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact6KX7BNVQRFFG Shared01.factYZHUYVP3R4CV Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factEH7QQ756NT3N : ¬(TopologyByExample.HomogeneousSpace (spVI7NRMCSDGDF)) :=
  have _h164 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h165 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.fact23SI44P6WRE5 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factKFULESH6OC62 : ¬(TopologyByExample.BihomogeneousSpace (spVI7NRMCSDGDF)) :=
  propLogicHSOW4744KAQM _ _ factEH7QQ756NT3N (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spVI7NRMCSDGDF)))
private theorem factJ7FBSUE7BJUV : ¬(PreconnectedSpace (spVI7NRMCSDGDF)) :=
  have _h171 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h172 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factFJVKNTF3T6BE : ¬(TotallySeparatedSpace (spVI7NRMCSDGDF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRI5SVWIPDNZM («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factELSHLJI376EZ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spVI7NRMCSDGDF)) :=
  propLogicYFONIEFLNX4A _ _ _ factJ7FBSUE7BJUV factFJVKNTF3T6BE (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spVI7NRMCSDGDF)) (h2 := h2))
private theorem factJXKL3NEH5OK7 : ¬(DiscreteTopology (spVI7NRMCSDGDF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVPPVCXOZJQN («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factUKF3B3P3JFHA : ¬(TopologyByExample.UniquelyHomogeneousSpace (spVI7NRMCSDGDF)) :=
  propLogicLWJE4IVQAAPA _ _ _ factJ7FBSUE7BJUV factJXKL3NEH5OK7 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spVI7NRMCSDGDF)) (h2 := h2))
private theorem factQEYUGSA5RYBX : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spVI7NRMCSDGDF)) :=
  have _h182 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h183 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogic2I2UEC7WLPYO _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factMHQJOWJFUAW4 Shared01.factHP2HSHM6QWXE («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factDHEAQBUJL63D : ¬(TopologyByExample.OpenOrbitsSpace (spVI7NRMCSDGDF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVXCSWHPJNGPV («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factTPIPDBRWYOSY : TopologyByExample.HomeomorphismFixedPointProperty (spVI7NRMCSDGDF) :=
  have _h188 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h189 : Nonempty TopologyByExample.RigidDendrite := conditionJ2AUPKB7IKKZ
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN Shared01.factMHQJOWJFUAW4 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5KKEKG6P5MAI : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spVI7NRMCSDGDF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKGFNC57YATKV («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factNQAJEGSZ3VCM : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spVI7NRMCSDGDF)) :=
  have _h194 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h195 : Nontrivial TopologyByExample.RigidDendrite := condition63QZDCAEQGTF
  propLogicGO4RBNHLG36B _ _ _ _ _ _ _ _ _ _ _ Shared01.factOJZBE3JPJAET Shared01.factKUXIFN5RZK33 Shared01.fact6RO6MRN2JPXT Shared01.fact23SI44P6WRE5 Shared01.factKWMVFUOKVHNZ («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact5XBHB3PXCH4J : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spVI7NRMCSDGDF)) :=
  propLogicHSOW4744KAQM _ _ factKFULESH6OC62 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spVI7NRMCSDGDF)))
private theorem factZ7STMAVNXE5T : T1Space (spVI7NRMCSDGDF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGXCD5IOTW6PQ Shared01.factZOR4BNRAW66J («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factE2JOJH3HFOGD : T2Space (spVI7NRMCSDGDF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3FCIORDIKNBW Shared01.factMKBUQYRUGJAX («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factOL5LMIZNO4SC : CompactSpace (spVI7NRMCSDGDF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUWJ5QALIGAHT Shared01.factJ3UC2RHH7UXC («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factWVX6PQHONWLE : TopologicalSpace.MetrizableSpace (spVI7NRMCSDGDF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMB24NQOEDL6 Shared01.factBNF5MKGZRWIZ («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factSZXMYZTXBQC4 : ¬(Finite (spVI7NRMCSDGDF)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXQSEXQ7OBXG («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factOX64K7WPDCBC : T0Space (spVI7NRMCSDGDF) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4D5NKS2MQEVE Shared01.factID4V6FQ3TMB4 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem factJGFWFPOAHNHF : ¬(TopologyByExample.RigidSpace (spLRIHGBIMKXWD)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factN6IG7SBVAM3P («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factTZX27KIPFFF5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spLRIHGBIMKXWD)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factIEGXHYGMSNSN («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factTOYNQUPQ6Z7S : ¬(TopologyByExample.CountableHomeomorphismGroup (spLRIHGBIMKXWD)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factXY6QV6IW5PE7 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factINLHZI4Z75LE : ¬(TopologyByExample.AbelianHomeomorphismGroup (spLRIHGBIMKXWD)) :=
  propLogicAQEP42RROULG _ _ _ Shared01.factY76TC7AJDGHE («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact3WSI2MUTGXUZ : ¬(TopologyByExample.TorsionHomeomorphismGroup (spLRIHGBIMKXWD)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factX3D5YINU6XVZ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factPFG46KTFAPGZ : CompactSpace (spLRIHGBIMKXWD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact74RRFT5PSA3N Shared01.factZDGZINGKFVX6 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factNFLD5XN7IHLJ : T2Space (spLRIHGBIMKXWD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXBZPXOXY5VBP Shared01.factWAWTMTDH57HF («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factOZ2HDL76TXPW : TopologyByExample.CompactOpenHomeoGroup (spLRIHGBIMKXWD) :=
  propLogicB6XQEAJICZUX _ _ _ factPFG46KTFAPGZ factNFLD5XN7IHLJ (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (spLRIHGBIMKXWD)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVJRPSX6ZI6J : Nonempty TopologyByExample.CantorCubeTwoToC.Space := by
  have h228 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty
  exact h228
private theorem factCXL6HJGXAYEY : ¬(TopologyByExample.HomogeneousSpace (spLRIHGBIMKXWD)) :=
  have _h229 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h230 : Nontrivial Circle := conditionHEEW7LU6CTCF
  propLogicR3ZAEMKFHB6H _ _ _ _ _ _ _ _ _ _ _ Shared01.factDH3VPJGBKDPK Shared01.fact7IOEVKABKI3D («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factEWMVPLGIYP5J : ¬(TopologyByExample.BihomogeneousSpace (spLRIHGBIMKXWD)) :=
  propLogicHSOW4744KAQM _ _ factCXL6HJGXAYEY (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spLRIHGBIMKXWD)))
private theorem factXSMI7HILEXP3 : ¬(PreconnectedSpace (spLRIHGBIMKXWD)) :=
  have _h236 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  have _h237 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factHY3AKF2KIH5N : ¬(TotallySeparatedSpace (spLRIHGBIMKXWD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factN75FKF5ZX3U5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spLRIHGBIMKXWD)) :=
  propLogicYFONIEFLNX4A _ _ _ factXSMI7HILEXP3 factHY3AKF2KIH5N (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spLRIHGBIMKXWD)) (h2 := h2))
private theorem fact7WUEXUYQ43EC : ¬(DiscreteTopology (spLRIHGBIMKXWD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact4TP4JYPY73PA («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factTGNAACU3C3YS : ¬(TopologyByExample.UniquelyHomogeneousSpace (spLRIHGBIMKXWD)) :=
  propLogicLWJE4IVQAAPA _ _ _ factXSMI7HILEXP3 fact7WUEXUYQ43EC (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spLRIHGBIMKXWD)) (h2 := h2))
private theorem factTBIJL2ZPGUD6 : TopologyByExample.FinitelyManyOrbitsSpace (spLRIHGBIMKXWD) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factXTLT5NU2JV7T Shared01.factMPOZHKJOSQ6I (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factZ6NFNDVOKSXC : TopologyByExample.OpenOrbitsSpace (spLRIHGBIMKXWD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factR34LU2AGCXE6 fact74C5KRSTCBAD («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact3HLSKYWVQS6T : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spLRIHGBIMKXWD)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared01.factZQZNJ3G72QT6 Shared01.factBKJEVG7OKWW4 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factFOITYWO55FN5 : TopologyByExample.StronglyLocallyHomogeneousSpace (spLRIHGBIMKXWD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMAT6XJ6UA4ZX factNBVA7GFR3M6M («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factL27WUV5FVZC3 : TopologyByExample.CountableDenseHomogeneousSpace (spLRIHGBIMKXWD) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factGRJIJ5AQMQQA Shared01.factWA4Q7P5DOF7M (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact5XDPJFHYNLMD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spLRIHGBIMKXWD)) :=
  propLogicHSOW4744KAQM _ _ factEWMVPLGIYP5J (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spLRIHGBIMKXWD)))
private theorem factETNBJ2I7YHTT : T1Space (spLRIHGBIMKXWD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPDNMPFDPCCR3 Shared01.factOVXCWNN4WN4W («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem factN5RZBYHTFFJ6 : ¬(TopologicalSpace.MetrizableSpace (spLRIHGBIMKXWD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact56R3PBN3JBBQ : ¬(Finite (spLRIHGBIMKXWD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
private theorem fact2ZOE6JF4QIZ6 : T0Space (spLRIHGBIMKXWD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factH5ZCAIDWEHCY Shared01.factHJL5TOA66M42 («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXD226VGUOVO6 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := by
  have h267 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h267
private theorem factUJVLJ62AWJ6Q : ¬(TopologyByExample.RigidSpace (spAMKKGURA4SJ7)) :=
  have _h268 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := conditionXD226VGUOVO6
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factMHLJLSKNRXRK : ¬(TopologyByExample.CountableHomeomorphismGroup (spAMKKGURA4SJ7)) :=
  have _h272 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := conditionXD226VGUOVO6
  propLogicUPTMO4QO3ZH6 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factOKZ74XRBYW5M : ¬(TopologyByExample.FiniteHomeomorphismGroup (spAMKKGURA4SJ7)) :=
  propLogicBTI3WTX5LYSO _ _ factMHLJLSKNRXRK (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (spAMKKGURA4SJ7)))
private theorem factLSX35VWDORX4 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spAMKKGURA4SJ7)) :=
  have _h276 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := conditionXD226VGUOVO6
  propLogicK6Q4DY2NJH63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact53B6BUHD3QQP : ¬(TopologyByExample.TorsionHomeomorphismGroup (spAMKKGURA4SJ7)) :=
  have _h279 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := conditionXD226VGUOVO6
  propLogicFX5GQOJ22DN7 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factTP4MZ4YVA3FI : T2Space TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.t2Space
private theorem factAVMBNB4FC3XE : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
private theorem factC3HENGUUQAQO : ¬(TopologyByExample.CompactOpenHomeoGroup (spAMKKGURA4SJ7)) :=
  propLogicT7T5LXDE5WUS _ _ _ factTP4MZ4YVA3FI factAVMBNB4FC3XE («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factREPT7IPM63WK : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
private theorem factGW7Y5TQPBD3M : TopologyByExample.BihomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic2ONNXVYZFURY _ _ factREPT7IPM63WK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factXH467W4OXADB : TopologyByExample.HomogeneousSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogic2ONNXVYZFURY _ _ factGW7Y5TQPBD3M (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factYKKCDMNZBBDL : TopologyByExample.HomogeneousSpace (spAMKKGURA4SJ7) :=
  propLogic2ONNXVYZFURY _ _ factXH467W4OXADB (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factV6LS2HTGYO5Y : TopologyByExample.BihomogeneousSpace (spAMKKGURA4SJ7) :=
  propLogic2ONNXVYZFURY _ _ factGW7Y5TQPBD3M (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factUXIVDRVQXYE4 : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower := TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
private theorem factBXWT2ZK7DZFV : T1Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factTP4MZ4YVA3FI (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factQ64NWUQ5SHSN : T0Space TopologyByExample.NaturalsSupercontinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factBXWT2ZK7DZFV (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factVURMQ5VGMIXV : TotallySeparatedSpace TopologyByExample.NaturalsSupercontinuumPower :=
  propLogicILAKSUV5ZV37 _ _ _ factUXIVDRVQXYE4 factQ64NWUQ5SHSN (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factHZYC5ZWHSP2X : TotallySeparatedSpace (spAMKKGURA4SJ7) :=
  propLogic4PMWLDHUWOJX _ _ factVURMQ5VGMIXV («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact5TFFUKFDTCYQ : TopologyByExample.StronglyTwoHomogeneousSpace (spAMKKGURA4SJ7) :=
  propLogicILAKSUV5ZV37 _ _ _ factHZYC5ZWHSP2X factYKKCDMNZBBDL (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (spAMKKGURA4SJ7)))
private theorem factUYQAAV3PTWDE : ¬(TopologyByExample.UniquelyHomogeneousSpace (spAMKKGURA4SJ7)) :=
  have _h302 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower := conditionXD226VGUOVO6
  propLogicU7JHYZSAYXI4 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact3JSZJKKIEQNC : TopologyByExample.FinitelyManyOrbitsSpace (spAMKKGURA4SJ7) :=
  propLogicOVQ5B3QYRHE2 _ _ factYKKCDMNZBBDL (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (spAMKKGURA4SJ7)))
private theorem factH6PPM3PZQZ7R : TopologyByExample.OpenOrbitsSpace (spAMKKGURA4SJ7) :=
  propLogic2ONNXVYZFURY _ _ factYKKCDMNZBBDL (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spAMKKGURA4SJ7)))
private theorem factPHFD4ZCC3RN3 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVSRCANKY4EQO : Nonempty TopologyByExample.NaturalsSupercontinuumPower := by
  have h311 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := inferInstance
  exact h311
private theorem factBC2W2FX3DBJP : ¬(Subsingleton TopologyByExample.NaturalsSupercontinuumPower) :=
  have _h312 : Nonempty TopologyByExample.NaturalsSupercontinuumPower := conditionVSRCANKY4EQO
  propLogicBTI3WTX5LYSO _ _ factPHFD4ZCC3RN3 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factNMXVNMZK5MXW : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogicZZGHTQPGM6GV _ _ _ factREPT7IPM63WK factBC2W2FX3DBJP (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact5N63SV33YLJS : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spAMKKGURA4SJ7)) :=
  propLogicAHLBXSEGHYIE _ _ factNMXVNMZK5MXW («conditional_rule.countable-power-hfpp-reflects» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factF42V5LJHONOI : ZeroDimensionalSpace (spAMKKGURA4SJ7) :=
  propLogic4PMWLDHUWOJX _ _ factUXIVDRVQXYE4 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factCH7G3QKK7HJD : TopologyByExample.StronglyLocallyHomogeneousSpace (spAMKKGURA4SJ7) :=
  propLogicILAKSUV5ZV37 _ _ _ factF42V5LJHONOI factH6PPM3PZQZ7R (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (spAMKKGURA4SJ7)))
private theorem factFPUY6IGLW3NZ : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) := mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.NatPower.density_super.ge))
private theorem factDIZPQOKJ266A : ¬(TopologicalSpace.SeparableSpace (spAMKKGURA4SJ7)) :=
  propLogicNKU4AAMQSKQG _ _ factFPUY6IGLW3NZ («conditional_rule.countable-power-separable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factKC7AJUEAREEW : TopologyByExample.CountableDenseHomogeneousSpace (spAMKKGURA4SJ7) :=
  propLogicCMPIRBUYC3IY _ _ factDIZPQOKJ266A (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spAMKKGURA4SJ7)) (h1 := h1))
private theorem factLU4DY2UUTQ4T : TopologyByExample.AdmitsTopologicalGroupStructure (spAMKKGURA4SJ7) :=
  propLogicDA662PRTXB2T _ _ factREPT7IPM63WK («conditional_rule.countable-power-admits-compatible-group» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factSN2U4H4D3N4A : T1Space (spAMKKGURA4SJ7) :=
  propLogic4PMWLDHUWOJX _ _ factBXWT2ZK7DZFV («conditional_rule.countable-power-t1» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factFTXICAGLYOPC : T2Space (spAMKKGURA4SJ7) :=
  propLogic4PMWLDHUWOJX _ _ factTP4MZ4YVA3FI («conditional_rule.countable-power-t2» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factPNUYDJZ5QHNW : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
private theorem fact4HIU5F5AK5SV : ¬(CompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogicHSOW4744KAQM _ _ factPNUYDJZ5QHNW (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factNC5SR5A42JIK : ¬(CompactSpace (spAMKKGURA4SJ7)) :=
  propLogicNKU4AAMQSKQG _ _ fact4HIU5F5AK5SV («conditional_rule.countable-power-compact» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factD73RGPJQQ4DY : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) := TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
private theorem fact3PLPDNBQHXPB : ¬(SecondCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factD73RGPJQQ4DY (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact5E7WSEC2S54A : ¬(IndiscreteTopology TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogicHSOW4744KAQM _ _ fact3PLPDNBQHXPB (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factZ6QLKSFR2Y2V : ¬(PreconnectedSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factUXIVDRVQXYE4 fact5E7WSEC2S54A (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factUGBTZQGPRJCI : ¬(PreconnectedSpace (spAMKKGURA4SJ7)) :=
  propLogicNKU4AAMQSKQG _ _ factZ6QLKSFR2Y2V («conditional_rule.countable-power-connected» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factTB5YQLALBMVO : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factD73RGPJQQ4DY (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem fact3X4SXBFTI2MN : ¬(TopologicalSpace.MetrizableSpace (spAMKKGURA4SJ7)) :=
  propLogicNKU4AAMQSKQG _ _ factTB5YQLALBMVO («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factOSTTFXVH6H3X : ¬(DiscreteTopology (spAMKKGURA4SJ7)) :=
  propLogicQVVFWS6YJUX6 _ _ factBC2W2FX3DBJP («conditional_rule.countable-power-discrete» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factKKLRBVJDP6CR : ¬(SecondCountableTopology (spAMKKGURA4SJ7)) :=
  propLogicNKU4AAMQSKQG _ _ fact3PLPDNBQHXPB («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factZLQMHON3OGMF : ¬(Finite (spAMKKGURA4SJ7)) :=
  propLogicHSOW4744KAQM _ _ factKKLRBVJDP6CR (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (spAMKKGURA4SJ7)))
private theorem fact27NPXJZAEG4I : T0Space (spAMKKGURA4SJ7) :=
  propLogic4PMWLDHUWOJX _ _ factQ64NWUQ5SHSN («conditional_rule.countable-power-t0» (X := (TopologyByExample.NaturalsSupercontinuumPower)))
private theorem factYI56BSKFBKUB : ¬(TopologyByExample.RigidSpace (spZZW65C32ZN65)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact5L5GDQRN34BW («conditional_rule.sum-not-rigid-clauses» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factPAGDW4ZFIGZZ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZZW65C32ZN65)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factGLFI637JXYDA («conditional_rule.sum-finite-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factRMZ4DDX56QB6 : ¬(TopologyByExample.CountableHomeomorphismGroup (spZZW65C32ZN65)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factVSCMPKVDORVT («conditional_rule.sum-countable-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factTLUSDB5AFNRA : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZZW65C32ZN65)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact5XGENBAJDT2P («conditional_rule.sum-abelian-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factAYGB4CARRY55 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZZW65C32ZN65)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factX3D5YINU6XVZ («conditional_rule.sum-torsion-homeo-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factTNCHYS75QDR5 : LocallyCompactSpace (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factK6TBV6VPJPSI Shared01.factUZHZXO3WGRBC («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factR4XF2RHWNOJR : LocallyConnectedSpace (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBAXPULWZJPXK Shared01.factFHN3CDRPTJZK («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factR3BRJNJQ3SCN : T2Space (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWAWTMTDH57HF Shared01.factRYYGFH6UI65A («conditional_rule.sum-t2» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factUJNLUFUFQQL3 : TopologyByExample.CompactOpenHomeoGroup (spZZW65C32ZN65) :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factTNCHYS75QDR5 factR4XF2RHWNOJR factR3BRJNJQ3SCN (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (spZZW65C32ZN65)))
private theorem factUWV3KBNIEEW6 : ¬(TopologyByExample.OpenOrbitsSpace (spZZW65C32ZN65)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRHO73XXTNIQM («conditional_rule.sum-open-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factCK74N66JHMUG : ¬(TopologyByExample.HomogeneousSpace (spZZW65C32ZN65)) :=
  propLogicHSOW4744KAQM _ _ factUWV3KBNIEEW6 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (spZZW65C32ZN65)))
private theorem factVBM6SEULKL6X : ¬(TopologyByExample.BihomogeneousSpace (spZZW65C32ZN65)) :=
  propLogicHSOW4744KAQM _ _ factCK74N66JHMUG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZZW65C32ZN65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h382 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQMMU5MYLGAEB : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h384 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionN6WZYUDNYYCQ : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := by
  have h383 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h383
  have h385 : Nonempty (Set.Ico (0 : ℝ) 1) := conditionQMMU5MYLGAEB
  let : Nonempty (Set.Ico (0 : ℝ) 1) := h385
  have h381 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := inferInstance
  exact h381
private theorem factDXIEOHOX5G7Y : ¬(PreconnectedSpace (spZZW65C32ZN65)) :=
  have _h380 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h386 : Nonempty (ℝ × Set.Ico (0 : ℝ) 1) := conditionN6WZYUDNYYCQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact6WUGTMQVL634 : ¬(TotallySeparatedSpace (spZZW65C32ZN65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact53BZCRRL74LC («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factNJQQ5FJ33WXI : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZZW65C32ZN65)) :=
  propLogicYFONIEFLNX4A _ _ _ factDXIEOHOX5G7Y fact6WUGTMQVL634 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spZZW65C32ZN65)) (h2 := h2))
private theorem factVMPKT6YMMIHN : ¬(DiscreteTopology (spZZW65C32ZN65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factNPBJE35RP2NM : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZZW65C32ZN65)) :=
  propLogicLWJE4IVQAAPA _ _ _ factDXIEOHOX5G7Y factVMPKT6YMMIHN (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZZW65C32ZN65)) (h2 := h2))
private theorem factFROEVVZRSFLY : TopologyByExample.FinitelyManyOrbitsSpace (spZZW65C32ZN65) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factMPOZHKJOSQ6I Shared01.factZT5NLRFF6RBH (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact3VPJ4QXIAMAN : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spZZW65C32ZN65)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factBKJEVG7OKWW4 Shared01.fact3EBIVY5BB55T («conditional_rule.sum-hfpp-reflects» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factFBPG6PV4YUQ4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spZZW65C32ZN65)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2O2XJ42J3O4K («conditional_rule.sum-strongly-locally-homogeneous» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem fact46OCAPTM34WR : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factLYEEXVTCGFNW Shared01.factPYHLCNXAWHYE (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
private theorem factQ4RHXT6JUDSZ : SecondCountableTopology (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZMIH2WLE7WN7 fact46OCAPTM34WR («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factV6QXNCJUS4JK : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZZW65C32ZN65)) :=
  propLogicNDFIW4KYMVYV _ _ _ factQ4RHXT6JUDSZ factUWV3KBNIEEW6 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (spZZW65C32ZN65)))
private theorem factH2T3VJ3N22C4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZZW65C32ZN65)) :=
  propLogicHSOW4744KAQM _ _ factVBM6SEULKL6X (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZZW65C32ZN65)))
private theorem factBP2G2M7TAYSN : T1Space (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOVXCWNN4WN4W Shared01.fact66G4QOUFRHLF («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factFP7WOGPXM6J5 : ¬(CompactSpace (spZZW65C32ZN65)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7ANHAKZLXEJW («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factGIDYRNGL7OLB : TopologicalSpace.MetrizableSpace (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factIY3QLZ5QH3WA Shared01.factULLEJBHPERFR («conditional_rule.sum-metrizable» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factXLSY2E53BD2D : ¬(Finite (spZZW65C32ZN65)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJETZUMMSPDJB («conditional_rule.sum-finite» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factV44UAKTK7XHN : T0Space (spZZW65C32ZN65) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHJL5TOA66M42 Shared01.factS7NYC2ML6X3B («conditional_rule.sum-t0» (X := (Circle)) (Y := (ℝ × Set.Ico (0 : ℝ) 1)))
private theorem factMYO76SQRW4G3 : ¬(TopologyByExample.RigidSpace (spEHCMTYBJJRK7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factN6IG7SBVAM3P («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factR7DBB3XCYHUG : ¬(TopologyByExample.FiniteHomeomorphismGroup (spEHCMTYBJJRK7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factIEGXHYGMSNSN («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factSF46HHSOYVJG : ¬(TopologyByExample.CountableHomeomorphismGroup (spEHCMTYBJJRK7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factXY6QV6IW5PE7 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factJ3IFBO745ICH : ¬(TopologyByExample.AbelianHomeomorphismGroup (spEHCMTYBJJRK7)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared01.factY76TC7AJDGHE («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factHKBHRWEZOIVI : ¬(TopologyByExample.TorsionHomeomorphismGroup (spEHCMTYBJJRK7)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVOUPCFAS55WX : Nontrivial (CofiniteTopology ℕ) := by
  have h431 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h431
  have h430 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h431
    exact (inferInstance))
  exact h430
private theorem factULEBEO6IOWJ4 : TopologyByExample.CompactOpenHomeoGroup (spEHCMTYBJJRK7) :=
  have _h432 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h433 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factDH3VPJGBKDPK Shared01.factRVO4HR4FUZVT Shared01.factJJ4JKWPA5NVN («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact4KIMOCRQFNQR : ¬(TopologyByExample.HomogeneousSpace (spEHCMTYBJJRK7)) :=
  have _h436 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h437 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.factDH3VPJGBKDPK («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factXGS5SAVGRQJT : ¬(TopologyByExample.BihomogeneousSpace (spEHCMTYBJJRK7)) :=
  propLogicHSOW4744KAQM _ _ fact4KIMOCRQFNQR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEHCMTYBJJRK7)))
private theorem factCKWKNQV2UJPD : ¬(T2Space (spEHCMTYBJJRK7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h446 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h446
  have h445 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h446
    exact (inferInstance))
  exact h445
private theorem factB5KHV64GCVFA : ¬(PreirreducibleSpace (spEHCMTYBJJRK7)) :=
  have _h447 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h448 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factVV45EKS66OW5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spEHCMTYBJJRK7)) :=
  propLogicMOXRQAPASZVF _ _ _ factCKWKNQV2UJPD factB5KHV64GCVFA (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spEHCMTYBJJRK7)) (h2 := h2))
private theorem factFNAGSXQ24O43 : ¬(PreconnectedSpace (spEHCMTYBJJRK7)) :=
  have _h453 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h454 : Nonempty TopologyByExample.CantorCubeTwoToC.Space := conditionRVJRPSX6ZI6J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factF5U52KPMEUFP : ¬(DiscreteTopology (spEHCMTYBJJRK7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4TP4JYPY73PA («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factPHPKP4AYKSWR : ¬(TopologyByExample.UniquelyHomogeneousSpace (spEHCMTYBJJRK7)) :=
  propLogicLWJE4IVQAAPA _ _ _ factFNAGSXQ24O43 factF5U52KPMEUFP (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spEHCMTYBJJRK7)) (h2 := h2))
private theorem factHYVMN54UMWQN : TopologyByExample.FinitelyManyOrbitsSpace (spEHCMTYBJJRK7) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT Shared01.factXTLT5NU2JV7T (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factYLW7M3TD73CF : TopologyByExample.OpenOrbitsSpace (spEHCMTYBJJRK7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSEJJBNTGHRKK Shared01.factR34LU2AGCXE6 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact2ARDLQFLY2QR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spEHCMTYBJJRK7)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared01.factRM37QVHJLTIX Shared01.factZQZNJ3G72QT6 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factU5LPCQGAFOUP : TopologyByExample.StronglyLocallyHomogeneousSpace (spEHCMTYBJJRK7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBW5AC2VPIGY2 Shared01.factMAT6XJ6UA4ZX («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factASI455GIQ4B3 : ¬(TopologicalSpace.SeparableSpace (spEHCMTYBJJRK7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDUF7CBHZXH56 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem fact2CDFRSVV2UVI : TopologyByExample.CountableDenseHomogeneousSpace (spEHCMTYBJJRK7) :=
  propLogicCMPIRBUYC3IY _ _ factASI455GIQ4B3 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spEHCMTYBJJRK7)) (h1 := h1))
private theorem fact6NK7LVZM3NP6 : ¬(CompletelyRegularSpace (spEHCMTYBJJRK7)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factDNMWNRLFKBZI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEHCMTYBJJRK7)) :=
  propLogicHSOW4744KAQM _ _ fact6NK7LVZM3NP6 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spEHCMTYBJJRK7)))
private theorem factFOZOIYP5D55R : T1Space (spEHCMTYBJJRK7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.factPDNMPFDPCCR3 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factIUNBK5PDFOY4 : CompactSpace (spEHCMTYBJJRK7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVBONXKV6KFI6 Shared01.fact74RRFT5PSA3N («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factTIVNXR573TWR : ¬(TopologicalSpace.MetrizableSpace (spEHCMTYBJJRK7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOKM42Z4ZAFMH («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factE7YYGQLPASK5 : ¬(Finite (spEHCMTYBJJRK7)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEYIDQFEX4HSV («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factJKTVV7POUTY4 : T0Space (spEHCMTYBJJRK7) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.factH5ZCAIDWEHCY («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorCubeTwoToC.Space)))
private theorem factJHEK2J27UER5 : ¬(TopologyByExample.RigidSpace (spM5UCXF2ZD2BL)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factKVZYTG5BPQGT («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factXJ7GX6LFOQWN : ¬(TopologyByExample.FiniteHomeomorphismGroup (spM5UCXF2ZD2BL)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact2CETAXIP6UJV («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factF4YOA2SQLSJF : ¬(TopologyByExample.CountableHomeomorphismGroup (spM5UCXF2ZD2BL)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factTERJYEJXVODY («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact63MD5PZOZMET : ¬(TopologyByExample.AbelianHomeomorphismGroup (spM5UCXF2ZD2BL)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.fact7Y6QEM4YKDZP («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factMPXWINBGS5NR : ¬(TopologyByExample.TorsionHomeomorphismGroup (spM5UCXF2ZD2BL)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared01.factQJBOJONHV6PR («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact3SM3FBJGCTGO : TopologyByExample.CompactOpenHomeoGroup (spM5UCXF2ZD2BL) :=
  have _h496 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h497 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.fact6RO6MRN2JPXT Shared01.factRVO4HR4FUZVT Shared01.fact6KX7BNVQRFFG («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factRQFPG6C54SWD : ¬(TopologyByExample.HomogeneousSpace (spM5UCXF2ZD2BL)) :=
  have _h500 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h501 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared01.factX5L76W6PFZST Shared01.fact6RO6MRN2JPXT («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factAIMC7SRXP2XF : ¬(TopologyByExample.BihomogeneousSpace (spM5UCXF2ZD2BL)) :=
  propLogicHSOW4744KAQM _ _ factRQFPG6C54SWD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spM5UCXF2ZD2BL)))
private theorem factEQWVYA2G4JAX : ¬(T2Space (spM5UCXF2ZD2BL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factKTBT2JPWUFAA : ¬(PreirreducibleSpace (spM5UCXF2ZD2BL)) :=
  have _h509 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h510 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-hyperconnected» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factZ3KMTTKGI667 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spM5UCXF2ZD2BL)) :=
  propLogicMOXRQAPASZVF _ _ _ factEQWVYA2G4JAX factKTBT2JPWUFAA (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t2-implies-hyperconnected» (X := (spM5UCXF2ZD2BL)) (h2 := h2))
private theorem factL3ANWCAMUDQL : ¬(PreconnectedSpace (spM5UCXF2ZD2BL)) :=
  have _h515 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h516 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem fact4GASC6NT57OU : ¬(DiscreteTopology (spM5UCXF2ZD2BL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factEXP5FZZNGOX2 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spM5UCXF2ZD2BL)) :=
  propLogicLWJE4IVQAAPA _ _ _ factL3ANWCAMUDQL fact4GASC6NT57OU (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spM5UCXF2ZD2BL)) (h2 := h2))
private theorem factDMM55SXHPPME : TopologyByExample.FinitelyManyOrbitsSpace (spM5UCXF2ZD2BL) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factJX7NETZE45DT Shared01.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factY54B2EGMHKP5 : TopologyByExample.OpenOrbitsSpace (spM5UCXF2ZD2BL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSEJJBNTGHRKK Shared01.factIQA5ETZ4WE6D («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factRIXZHBD7DEZ5 : TopologyByExample.HomeomorphismFixedPointProperty (spM5UCXF2ZD2BL) :=
  have _h526 : Nontrivial (CofiniteTopology ℕ) := conditionVOUPCFAS55WX
  have _h527 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicV6SBFFCWOE6F _ _ _ _ Shared01.factX5L76W6PFZST Shared01.fact6RO6MRN2JPXT Shared01.factVI2MFZXAHSYN («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factWWXG5L6UTJNA : TopologyByExample.StronglyLocallyHomogeneousSpace (spM5UCXF2ZD2BL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBW5AC2VPIGY2 Shared01.factJ6SKHGAGWVHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factD4KLXDMQTHAC : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spM5UCXF2ZD2BL)) :=
  propLogicFKMO4B3AQ6YO _ _ _ _ _ _ _ Shared01.fact4P6RP6FBJUFD Shared01.factOKPNDP4FG3A3 Shared01.factS75TC3KILXIM Shared01.factX5TZ4XDJTGTY («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factLQYN6LQ4SMNG : ¬(CompletelyRegularSpace (spM5UCXF2ZD2BL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCO4ZXCV44Z3K («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factOE4MH3WRAOG7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spM5UCXF2ZD2BL)) :=
  propLogicHSOW4744KAQM _ _ factLQYN6LQ4SMNG (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spM5UCXF2ZD2BL)))
private theorem factTZMHSVPFMPWB : T1Space (spM5UCXF2ZD2BL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3VXDTSFHJJO3 Shared01.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factTCIOU3PFRGPA : CompactSpace (spM5UCXF2ZD2BL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVBONXKV6KFI6 Shared01.factUWJ5QALIGAHT («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factWXDTAFNXDQOA : ¬(TopologicalSpace.MetrizableSpace (spM5UCXF2ZD2BL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factDDHX47JOJ4UB («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factL6K54LXNKSIV : ¬(Finite (spM5UCXF2ZD2BL)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factN3JATSYGR6RW : T0Space (spM5UCXF2ZD2BL) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPB6WJRHL67RS Shared01.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Unit)))
private theorem factULNZJNAB6IZ3 : ¬(TopologyByExample.RigidSpace (sp3U74GXXBV77K)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factXMI3YSOQXRUE («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h552 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSCHLCCGWEZ37 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := by
  have h553 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  let : Nonempty TopologyByExample.OpenRigidDendrite := h553
  have h551 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := inferInstance
  exact h551
private theorem factNR5WVGBJYXYB : TopologyByExample.FiniteHomeomorphismGroup (sp3U74GXXBV77K) :=
  have _h550 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h554 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogicZF5VVIBR6TYK _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factMRLWKAAAPLYF Shared01.factQGQNNO6HWIOY Shared01.factMTOKYK6RXLOZ («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem fact7HMQTNCY5K73 : TopologyByExample.CountableHomeomorphismGroup (sp3U74GXXBV77K) :=
  have _h557 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h558 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factKLZ5NKU754W7 Shared01.factBNGXWQ3LWKLC Shared01.factMTOKYK6RXLOZ («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factAJHHC56SCTPQ : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3U74GXXBV77K)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factNKNKZXEBNDPL («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factZ6RK6Y4FVTF6 : TopologyByExample.TorsionHomeomorphismGroup (sp3U74GXXBV77K) :=
  have _h563 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h564 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogicLMLLR55AU2CK _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factYWKN43VUY37S Shared01.factZSUHCUGHHOXJ Shared01.factMTOKYK6RXLOZ («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factNJ2QYAASYC5R : TopologyByExample.CompactOpenHomeoGroup (sp3U74GXXBV77K) :=
  have _h567 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h568 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.fact6KX7BNVQRFFG Shared01.factMN55CKCDYSKJ Shared01.factMTOKYK6RXLOZ («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factDZ4LR6TZYRBA : ¬(TopologyByExample.HomogeneousSpace (sp3U74GXXBV77K)) :=
  have _h571 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h572 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared01.fact6RO6MRN2JPXT Shared01.factMYCIUQKCSB6H («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factHNO5ROYW5JSJ : ¬(TopologyByExample.BihomogeneousSpace (sp3U74GXXBV77K)) :=
  propLogicHSOW4744KAQM _ _ factDZ4LR6TZYRBA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3U74GXXBV77K)))
private theorem factTA6CRZTXYHE2 : ¬(PreconnectedSpace (sp3U74GXXBV77K)) :=
  have _h578 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h579 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factOAFX22BAJJ3M : ¬(TotallySeparatedSpace (sp3U74GXXBV77K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFUKELX2BLOR3 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factGKNZP2UGMHPP : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3U74GXXBV77K)) :=
  propLogicYFONIEFLNX4A _ _ _ factTA6CRZTXYHE2 factOAFX22BAJJ3M (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3U74GXXBV77K)) (h2 := h2))
private theorem factSUXBRP374X4Y : ¬(DiscreteTopology (sp3U74GXXBV77K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCNDY5FFJIAC5 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factTWA527RY5A6Z : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3U74GXXBV77K)) :=
  propLogicLWJE4IVQAAPA _ _ _ factTA6CRZTXYHE2 factSUXBRP374X4Y (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3U74GXXBV77K)) (h2 := h2))
private theorem fact36YRD4BYFSLP : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3U74GXXBV77K)) :=
  have _h589 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h590 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogic2I2UEC7WLPYO _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factMTOKYK6RXLOZ Shared01.factDCKW7ERRPXLZ («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem fact25POY6DCJWTA : ¬(TopologyByExample.OpenOrbitsSpace (sp3U74GXXBV77K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTVSSW2OXBQ3Z («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factEBZH37AENXSZ : TopologyByExample.HomeomorphismFixedPointProperty (sp3U74GXXBV77K) :=
  have _h595 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h596 : Nonempty (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) := conditionSCHLCCGWEZ37
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN Shared01.factMTOKYK6RXLOZ («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factMIDZ6ZHVUDVM : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3U74GXXBV77K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRZW3WNP4MHD4 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem fact5ZZPN34YUCYC : TopologicalSpace.SeparableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogicY4TS5ZRCONYK _ _ Shared01.fact3NJMOD33LRSJ Shared01.fact3NJMOD33LRSJ («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factIRYPJ26HTIOY : TopologicalSpace.SeparableSpace (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
  propLogicDQ53D6FEWALC _ _ _ Shared01.fact3NJMOD33LRSJ fact5ZZPN34YUCYC («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))
private theorem factFH7ITIVT2BHN : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3U74GXXBV77K)) :=
  propLogicFZEAF3T62IOK _ _ _ _ _ _ _ _ _ _ _ _ _ Shared01.factOJZBE3JPJAET factIRYPJ26HTIOY Shared01.fact56263QZYBQ4A Shared01.factMTOKYK6RXLOZ Shared01.factYLN5XRACHJLC («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem fact4K5BRSQVJSBK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3U74GXXBV77K)) :=
  propLogicHSOW4744KAQM _ _ factHNO5ROYW5JSJ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3U74GXXBV77K)))
private theorem factQHRKEKH6OPXU : T1Space (sp3U74GXXBV77K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factGXCD5IOTW6PQ Shared01.factP56JYJ7SVDER («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factAURZVN672VK4 : T2Space (sp3U74GXXBV77K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3FCIORDIKNBW Shared01.factEEIFP45WU6IQ («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factSZ7CZA2XRZNL : ¬(CompactSpace (sp3U74GXXBV77K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact47AJEK7Q6DQ2 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factDJUEBCGUH6YS : TopologicalSpace.MetrizableSpace (sp3U74GXXBV77K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFMB24NQOEDL6 Shared01.factD6L7LYNACWEL («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factYGQJCOD3BGAT : ¬(Finite (sp3U74GXXBV77K)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factE3G6L5VJYG5K («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
private theorem factWPKO7RQ7G5SO : T0Space (sp3U74GXXBV77K) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4D5NKS2MQEVE Shared01.factRLDFNOOPSIGS («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4BBS3GEXIDUD : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h622 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h622
private theorem fact6XEB4EV6U4EX : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h623 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogic5C5RQVHIR7VH _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factGNDN7CTBOJTX : ¬(TopologyByExample.RigidSpace (spJBPIJ6OONQLY)) :=
  propLogicAQEP42RROULG _ _ _ fact6XEB4EV6U4EX («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factUATBCOK6HLE7 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h629 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicUPTMO4QO3ZH6 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQXSC5JTUWTJ4 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicBTI3WTX5LYSO _ _ factUATBCOK6HLE7 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKDA5DTZETI7N : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJBPIJ6OONQLY)) :=
  propLogicAQEP42RROULG _ _ _ factQXSC5JTUWTJ4 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factGWPEAJKQAEKV : ¬(TopologyByExample.CountableHomeomorphismGroup (spJBPIJ6OONQLY)) :=
  propLogicAQEP42RROULG _ _ _ factUATBCOK6HLE7 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact2NAN6P4NHLK5 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h637 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicK6Q4DY2NJH63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKBSXA5BFLLAQ : ¬(TopologyByExample.AbelianHomeomorphismGroup (spJBPIJ6OONQLY)) :=
  propLogicAQEP42RROULG _ _ _ fact2NAN6P4NHLK5 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factECVOPMZTE6BN : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h642 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicFX5GQOJ22DN7 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFU6OYVEBVFMB : ¬(TopologyByExample.TorsionHomeomorphismGroup (spJBPIJ6OONQLY)) :=
  propLogicAQEP42RROULG _ _ _ factECVOPMZTE6BN («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factPI2Q42V52REO : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factSQYWQ4PUNCGW : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factPI2Q42V52REO («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factTVNPMGDMDN6V : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factSV5XQVAVPYCR : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factQN6XXUYMEOY3 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factSV5XQVAVPYCR («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52XZCKKWA775 : TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicB6XQEAJICZUX _ _ _ factSQYWQ4PUNCGW factQN6XXUYMEOY3 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact22GOI2P5YV46 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h655 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition4BBS3GEXIDUD
  propLogicARDEPOENCL2G _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNCWM4EBGMSKM : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h657 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h657
private theorem fact3TFUGTNLSTNJ : TopologyByExample.CompactOpenHomeoGroup (spJBPIJ6OONQLY) :=
  have _h658 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h659 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicLO4KU3IO7IMS _ _ _ _ _ Shared01.fact56263QZYBQ4A fact52XZCKKWA775 Shared01.fact6KX7BNVQRFFG fact22GOI2P5YV46 («conditional_rule.sum-nd-compact-open» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factB5MH4FFS4CP4 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
private theorem factABQDUDOQLIZB : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicVSZOQKSYJEAT _ _ _ factB5MH4FFS4CP4 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5KZGZYANGPWD : ¬(TopologyByExample.HomogeneousSpace (spJBPIJ6OONQLY)) :=
  have _h664 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h665 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicQWYIEXF7PNPU _ _ _ factABQDUDOQLIZB Shared01.factZQSFFM3NNBZF («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factBYFXHUFS2UKK : ¬(TopologyByExample.BihomogeneousSpace (spJBPIJ6OONQLY)) :=
  propLogicHSOW4744KAQM _ _ fact5KZGZYANGPWD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spJBPIJ6OONQLY)))
private theorem fact2STGM6KSDES3 : ¬(PreconnectedSpace (spJBPIJ6OONQLY)) :=
  have _h671 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h672 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factWYU3IXPJXOVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
private theorem factF43IHOCOTB66 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWYU3IXPJXOVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factIIBV5QUCXVLR : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factF43IHOCOTB66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factBV3JTGQPYEA4 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicNKU4AAMQSKQG _ _ factIIBV5QUCXVLR («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact72TUDXYEWG76 : ¬(TotallySeparatedSpace (spJBPIJ6OONQLY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factBV3JTGQPYEA4 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact4ILRHPXZ3SGV : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJBPIJ6OONQLY)) :=
  propLogicYFONIEFLNX4A _ _ _ fact2STGM6KSDES3 fact72TUDXYEWG76 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spJBPIJ6OONQLY)) (h2 := h2))
private theorem factKWYQUQQ62YJT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
private theorem factK6AOXD76NVIU : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKWYQUQQ62YJT (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHKCI6A7S3GIU : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicQVVFWS6YJUX6 _ _ factK6AOXD76NVIU («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact52FYTL2GOTLH : ¬(DiscreteTopology (spJBPIJ6OONQLY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factHKCI6A7S3GIU («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factE2EVVKMTZ5F4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJBPIJ6OONQLY)) :=
  propLogicLWJE4IVQAAPA _ _ _ fact2STGM6KSDES3 fact52FYTL2GOTLH (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spJBPIJ6OONQLY)) (h2 := h2))
private theorem factJIVPLNBNMPM2 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
private theorem factCH733AROK5AG : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2ONNXVYZFURY _ _ factJIVPLNBNMPM2 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factIJL7VXTDTKOS : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicOVQ5B3QYRHE2 _ _ factCH733AROK5AG (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact3NEE4BSUGH7C : TopologyByExample.FinitelyManyOrbitsSpace (spJBPIJ6OONQLY) :=
  propLogicZ5QG5UVBVFQI _ _ _ factIJL7VXTDTKOS Shared01.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factJOOIAMUVKFXG : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2ONNXVYZFURY _ _ factCH733AROK5AG (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factZR3MPGTLSMHI : TopologyByExample.OpenOrbitsSpace (spJBPIJ6OONQLY) :=
  propLogicWZFWVUAVDWQS _ _ _ factJOOIAMUVKFXG Shared01.factIQA5ETZ4WE6D («conditional_rule.sum-open-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factMWSHEV2OSYWR : TopologyByExample.HomeomorphismFixedPointProperty (spJBPIJ6OONQLY) :=
  have _h702 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := conditionNCWM4EBGMSKM
  have _h703 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicGY2CZYN4FBJT _ _ _ _ Shared01.fact56263QZYBQ4A Shared01.factVI2MFZXAHSYN fact22GOI2P5YV46 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factTFTEAY4XJBH7 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factPI2Q42V52REO (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact5GTO63DFULGW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factTVNPMGDMDN6V factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factMDDC64Z3OPYX : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ fact5GTO63DFULGW («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2MRZEV6WOUVR : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factJCCGHPON2GYX : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ fact2MRZEV6WOUVR (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factHYJZQQW54RY5 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factJCCGHPON2GYX («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVRBLL2DX3FKH : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
private theorem factHCDGD75IZXQS : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factVRBLL2DX3FKH («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factW4DFJAFFH6QC : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factWKQE63PPPEZY : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factW4DFJAFFH6QC factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factVPBI2YPC3ID6 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicSKMTQBF5QEOJ _ _ _ factWKQE63PPPEZY factPI2Q42V52REO («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factN5REOUAPGHTB : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ factMDDC64Z3OPYX factHYJZQQW54RY5 factHCDGD75IZXQS factVPBI2YPC3ID6 factABQDUDOQLIZB (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYDAKB2V5BNAE : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35ABAMOZBBM3 _ _ _ factMDDC64Z3OPYX factN5REOUAPGHTB (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factSVKHT3AIEDH3 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJBPIJ6OONQLY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factYDAKB2V5BNAE («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factPRHILOHL6MIH : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spJBPIJ6OONQLY)) :=
  propLogicTT6Q6YT72YEM _ _ _ _ _ _ _ _ _ _ factHYJZQQW54RY5 Shared01.factOJZBE3JPJAET fact22GOI2P5YV46 Shared01.fact56263QZYBQ4A factN5REOUAPGHTB («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact5GNMKWROCOSZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJBPIJ6OONQLY)) :=
  propLogicHSOW4744KAQM _ _ factBYFXHUFS2UKK (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spJBPIJ6OONQLY)))
private theorem factQTAAXH45RBMA : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
private theorem factPADHTZG5TW3M : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQTAAXH45RBMA (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factKBAF6GWYNI7R : T1Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factPADHTZG5TW3M («conditional_rule.countable-power-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factJILZEYH2IAFV : T1Space (spJBPIJ6OONQLY) :=
  propLogicWZFWVUAVDWQS _ _ _ factKBAF6GWYNI7R Shared01.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factJ7RUQD4TWZ5I : T2Space (spJBPIJ6OONQLY) :=
  propLogicWZFWVUAVDWQS _ _ _ factQN6XXUYMEOY3 Shared01.fact3FCIORDIKNBW («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factSO5RXJQ2KQTI : CompactSpace (spJBPIJ6OONQLY) :=
  propLogicWZFWVUAVDWQS _ _ _ factSQYWQ4PUNCGW Shared01.factUWJ5QALIGAHT («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factYAIP52KGP3LG : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factTVNPMGDMDN6V («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact2B66QSVGJQFO : TopologicalSpace.MetrizableSpace (spJBPIJ6OONQLY) :=
  propLogicWZFWVUAVDWQS _ _ _ factYAIP52KGP3LG Shared01.factFMB24NQOEDL6 («conditional_rule.sum-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factKXHMVX5IPEQZ : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
private theorem factRSRWZJONZ46K : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factKXHMVX5IPEQZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact6JZ4UDU3R7R3 : T0Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4PMWLDHUWOJX _ _ factRSRWZJONZ46K («conditional_rule.countable-power-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factYAEYNQLWDEMV : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicQVVFWS6YJUX6 _ _ factK6AOXD76NVIU («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFZKQMYJSKP5A : ¬(Finite (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6JZ4UDU3R7R3 factYAEYNQLWDEMV (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem factFGEARNM2OIHM : ¬(Finite (spJBPIJ6OONQLY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factFZKQMYJSKP5A («conditional_rule.sum-finite» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem factDW3UMKQSM2HR : T0Space (spJBPIJ6OONQLY) :=
  propLogicWZFWVUAVDWQS _ _ _ fact6JZ4UDU3R7R3 Shared01.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact5PPH2DETESGE : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem factOFFQNBZZJWLL : TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ fact5PPH2DETESGE (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factFOQ4ZW446FW2 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factOFFQNBZZJWLL (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factDRTUV6D7ZONZ : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) := TopologyByExample.VanMill.not_hasCountableDispersionSet
private theorem fact3W7PNF2MFZPJ : ¬(Countable TopologyByExample.VanMill.Carrier) :=
  propLogicHSOW4744KAQM _ _ factDRTUV6D7ZONZ (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factMOIKOQOFKSFD : ¬(Finite TopologyByExample.VanMill.Carrier) :=
  propLogicBTI3WTX5LYSO _ _ fact3W7PNF2MFZPJ (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factI5VI64XRXJUY : ¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier) :=
  propLogicHXGCY2TARWSJ _ _ _ factFOQ4ZW446FW2 factMOIKOQOFKSFD (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factLNO4DBZAPZX2 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogic7P4VMALEVM6E _ _ _ factOFFQNBZZJWLL fact3W7PNF2MFZPJ (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factHDQHHEDHAQZM : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier) :=
  propLogicBTI3WTX5LYSO _ _ factLNO4DBZAPZX2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factKU4H2MIWQI33 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier := inferInstance
private theorem fact3DMSODRZYZQR : TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ factKU4H2MIWQI33 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factWB7HFJP3SW42 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogicZ5QG5UVBVFQI _ _ _ fact5PPH2DETESGE fact3DMSODRZYZQR (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact5AWRZIJPVJOZ : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier :=
  propLogicIRMZMUXRMMDI _ _ _ fact3DMSODRZYZQR factWB7HFJP3SW42 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact7P3T3AL3TFPU : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier := inferInstance
private theorem factS4VTIRGQJIEQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact5PPH2DETESGE factMOIKOQOFKSFD (fun _ _ ↦ «conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factMTKGSV6MR42T : TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ factOFFQNBZZJWLL (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factQUQ7B55NXP43 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.VanMill.Carrier) :=
  propLogicBTI3WTX5LYSO _ _ factDRTUV6D7ZONZ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIS765K66R67R : Nonempty TopologyByExample.VanMill.Carrier := by
  have h787 : Nonempty TopologyByExample.VanMill.Carrier := inferInstance
  exact h787
private theorem factAAAXETB2E4QL : ¬(Subsingleton TopologyByExample.VanMill.Carrier) :=
  have _h788 : Nonempty TopologyByExample.VanMill.Carrier := conditionIS765K66R67R
  propLogicBTI3WTX5LYSO _ _ factQUQ7B55NXP43 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact3R6NCJUCBCBF : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier) :=
  propLogicZZGHTQPGM6GV _ _ _ factKU4H2MIWQI33 factAAAXETB2E4QL (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factPIVZVF5WXWMN : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact5PPH2DETESGE factMOIKOQOFKSFD (fun _ _ ↦ «conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact7K4H74JBULKS : SecondCountableTopology TopologyByExample.VanMill.Carrier := inferInstance
private theorem factGRGREB2HCEJN : TopologicalSpace.SeparableSpace TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ fact7K4H74JBULKS (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem fact6IDW6RDPV7HT : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factGRGREB2HCEJN factWB7HFJP3SW42 fact3W7PNF2MFZPJ (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factP7KGXOTRBB4F : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier := inferInstance
private theorem factFBTS35HAZZR7 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ factP7KGXOTRBB4F (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factPCWPCNJDST4A : T1Space TopologyByExample.VanMill.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factFBTS35HAZZR7 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factJJX3WOJZXJ4B : CompletelyRegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ factKU4H2MIWQI33 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factITHXAI77ZNCV : RegularSpace TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ factJJX3WOJZXJ4B (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factWMPEL6XZWF5E : R1Space TopologyByExample.VanMill.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factITHXAI77ZNCV (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factERVDQ2EIWV22 : T0Space TopologyByExample.VanMill.Carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factPCWPCNJDST4A (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factTHK4MLMS2XYI : T2Space TopologyByExample.VanMill.Carrier :=
  propLogicVXPYTCAQVOBL _ _ _ factWMPEL6XZWF5E factERVDQ2EIWV22 (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factK7Q4LLWWVWSL : ¬(TotallyDisconnectedSpace TopologyByExample.VanMill.Carrier) :=
  propLogicBTI3WTX5LYSO _ _ factDRTUV6D7ZONZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factMZ2XVV5R533V : ¬(CompactSpace TopologyByExample.VanMill.Carrier) :=
  propLogicPO62FX7M2V75 _ _ _ factP7KGXOTRBB4F factK7Q4LLWWVWSL (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factJLMPY7RRPLSM : ¬(TopologyByExample.ScatteredSpace TopologyByExample.VanMill.Carrier) :=
  propLogic7P4VMALEVM6E _ _ _ fact7K4H74JBULKS fact3W7PNF2MFZPJ (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factJ64QIA7PU7BE : ¬(DiscreteTopology TopologyByExample.VanMill.Carrier) :=
  propLogicHSOW4744KAQM _ _ factJLMPY7RRPLSM (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factT6TLE4TP2WFT : PreconnectedSpace TopologyByExample.VanMill.Carrier :=
  propLogic64LFZQ3K5FAQ _ _ _ fact5PPH2DETESGE factJ64QIA7PU7BE (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.VanMill.Carrier)) (h2 := h2))
private theorem factDPL53ERZIZBO : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.VanMill.Carrier :=
  propLogic2ONNXVYZFURY _ _ fact7K4H74JBULKS (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factYUMICL4XCHHR : TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factITHXAI77ZNCV factERVDQ2EIWV22 factDPL53ERZIZBO (fun _ _ _ ↦ «conditional_rule.regular-t0-sigma-locally-finite-base-implies-metrizable» (X := (TopologyByExample.VanMill.Carrier)))
private theorem factJSVMGZZDBSIC : TopologyByExample.RigidSpace TopologyByExample.NonseparableRigidCW.RootComponent := TopologyByExample.NonseparableRigidCW.cellData.component_rigid TopologyByExample.NonseparableRigidCW.root
private theorem factTF2FIGCR6D3O : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicOVQ5B3QYRHE2 _ _ factJSVMGZZDBSIC (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factB2VUIT6RG65F : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicOVQ5B3QYRHE2 _ _ factTF2FIGCR6D3O (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factIMSKEO7MSMKA : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicOVQ5B3QYRHE2 _ _ factJSVMGZZDBSIC (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factBNHJOM5JUDDP : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogic2ONNXVYZFURY _ _ factTF2FIGCR6D3O (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem fact43FLRFFGZRUI : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicOVQ5B3QYRHE2 _ _ factJSVMGZZDBSIC (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factOVR5VNK2PCMK : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonseparableRigidCW.RootComponent) := TopologyByExample.NonseparableRigidCW.cellData.component_not_separable TopologyByExample.NonseparableRigidCW.root
private theorem fact2TC5LFWGX67M : ¬(Countable TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicHSOW4744KAQM _ _ factOVR5VNK2PCMK (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factVNKZFBCNOC2O : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factB2VUIT6RG65F fact2TC5LFWGX67M (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factP7HU4SN3JAYV : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicHSOW4744KAQM _ _ factVNKZFBCNOC2O (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem fact44ADZ6VDMCIC : T0Space TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogic2ONNXVYZFURY _ _ factJSVMGZZDBSIC (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factJ2RX2EFJI2ID : ¬(FirstCountableTopology TopologyByExample.NonseparableRigidCW.RootComponent) := TopologyByExample.NonseparableRigidCW.cellData.component_not_firstCountable TopologyByExample.NonseparableRigidCW.root
private theorem factWKFISR4V4BLP : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicBTI3WTX5LYSO _ _ factJ2RX2EFJI2ID (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factHJDV4YWJAB6N : ¬(DiscreteTopology TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicHSOW4744KAQM _ _ factWKFISR4V4BLP (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factQM7Q7F5R7SGE : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factIMSKEO7MSMKA fact44ADZ6VDMCIC factHJDV4YWJAB6N (fun _ _ _ ↦ «conditional_rule.strongly-2-homogeneous-abelian-t0-implies-discrete» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factLGSC5F2M3C4G : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicBTI3WTX5LYSO _ _ factVNKZFBCNOC2O (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factQLCNT3CIMPLP : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicHXGCY2TARWSJ _ _ _ factB2VUIT6RG65F fact2TC5LFWGX67M (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem fact4WL7MTM5XOI2 : TopologyByExample.CWComplexSpace TopologyByExample.NonseparableRigidCW.RootComponent := TopologyByExample.NonseparableRigidCW.cellData.component_cw TopologyByExample.NonseparableRigidCW.root
private theorem factLYVAOHZYHWA4 : T2Space TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogic2ONNXVYZFURY _ _ fact4WL7MTM5XOI2 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factZAVGJZRNGD5D : T1Space TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicOVQ5B3QYRHE2 _ _ factLYVAOHZYHWA4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factFCOB2NJZV6GA : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factTF2FIGCR6D3O factZAVGJZRNGD5D factHJDV4YWJAB6N (fun _ _ _ ↦ «conditional_rule.finite-homeo-t1-open-orbits-implies-discrete» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem fact2DQFAVIOTBVR : ¬(Subsingleton TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicBTI3WTX5LYSO _ _ factHJDV4YWJAB6N (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factISQLRZI2TJBB : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicZAO4KPUPURWI _ _ _ factJSVMGZZDBSIC fact2DQFAVIOTBVR (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)) (h2 := h2))
private theorem factLTYGBC573RFO : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicIJ26MKNSFQHJ _ _ _ _ factIMSKEO7MSMKA fact44ADZ6VDMCIC factHJDV4YWJAB6N (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem fact2IAH2M3LSV5H : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicCMPIRBUYC3IY _ _ factOVR5VNK2PCMK (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)) (h1 := h1))
private theorem fact53HQ2XI2XZXO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicHSOW4744KAQM _ _ factP7HU4SN3JAYV (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factRPOIUZDWTHBN : ¬(CompactSpace TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicNXLAYIACK4BU _ _ _ fact4WL7MTM5XOI2 factOVR5VNK2PCMK (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem fact2PEHQOXBNDHZ : TopologyByExample.ArcConnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent := TopologyByExample.NonseparableRigidCW.cellData.component_arcConnected TopologyByExample.NonseparableRigidCW.root
private theorem factCFWKWKIDY2EE : TopologyByExample.PathPreconnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogic2ONNXVYZFURY _ _ fact2PEHQOXBNDHZ (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factSZEMLYKL4JOI : PreconnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent :=
  propLogicOVQ5B3QYRHE2 _ _ factCFWKWKIDY2EE (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factLAIUYNWLGH7D : ¬(SecondCountableTopology TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicBTI3WTX5LYSO _ _ factJ2RX2EFJI2ID (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
private theorem factIS35O442KN2L : ¬(Finite TopologyByExample.NonseparableRigidCW.RootComponent) :=
  propLogicHSOW4744KAQM _ _ factLAIUYNWLGH7D (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.NonseparableRigidCW.RootComponent)))
-- 00000100001010001110100: sum(one-point-space, unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (unitInterval)))) ∧ (T1Space ((Unit) ⊕ (unitInterval))) ∧ (T2Space ((Unit) ⊕ (unitInterval))) ∧ (CompactSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (unitInterval))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (unitInterval)))) ∧ (¬(Finite ((Unit) ⊕ (unitInterval)))) := ⟨factP4SLVQTDDE4Y, factLNTDUGHP3H7P, fact3VAE4XG6XOHY, factZ6WADMGYZCXK, factLRHNEEXXXNIE, factIYT57N6H7L5B, factFJ4AJCWHI3TC, factD7GQBCVYT2TP, factGSR43VI53EA5, factLZNGC5FI6AAA, factLAXL4CUNMUST, factICGWYPU2K5NI, factCHTOVR3H3WPT, factIACTOJQL22O7, fact67EHRVAEGR3I, factXVCDPHNJV5VL, factPHX5QDLQJFJF, factMWEXWYRYERUG, factZN4HUXDE4XE6, factWRYPHNLX4XU6, factRZER46I5OFQW, fact3A2K7IDCQW6I, factKZJIEJXAE223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((Unit) ⊕ (unitInterval)) = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  Core.mk_realises 1512480 (dec_false factP4SLVQTDDE4Y) (dec_false factLNTDUGHP3H7P) (dec_false fact3VAE4XG6XOHY) (dec_false factZ6WADMGYZCXK) (dec_false factLRHNEEXXXNIE) (dec_true factIYT57N6H7L5B) (dec_false factFJ4AJCWHI3TC) (dec_false factD7GQBCVYT2TP) (dec_false factGSR43VI53EA5) (dec_false factLZNGC5FI6AAA) (dec_true factLAXL4CUNMUST) (dec_false factICGWYPU2K5NI) (dec_true factCHTOVR3H3WPT) (dec_false factIACTOJQL22O7) (dec_false fact67EHRVAEGR3I) (dec_false factXVCDPHNJV5VL) (dec_true factPHX5QDLQJFJF) (dec_true factMWEXWYRYERUG) (dec_true factZN4HUXDE4XE6) (dec_false factWRYPHNLX4XU6) (dec_true factRZER46I5OFQW) (dec_false fact3A2K7IDCQW6I) (dec_false factKZJIEJXAE223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1512480 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (unitInterval)), inferInstance, factQC6I3KGXP2KL, realises15⟩
-- 00000100001010001111100: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.RigidSpace unitInterval)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval)) ∧ (TopologyByExample.CompactOpenHomeoGroup unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.BihomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (¬(TopologyByExample.OpenOrbitsSpace unitInterval)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (T1Space unitInterval) ∧ (T2Space unitInterval) ∧ (CompactSpace unitInterval) ∧ (PreconnectedSpace unitInterval) ∧ (TopologicalSpace.MetrizableSpace unitInterval) ∧ (¬(DiscreteTopology unitInterval)) ∧ (¬(Finite unitInterval)) := ⟨factGFZSDJJIK2FV, factCYP4SB35YYAA, fact45A7SH5DQAM6, Shared01.factLVJBCTU7ZSYT, factGQDQHHCK6LLV, Shared01.fact5JPBM4WDLINM, Shared01.factEMRU5SGVZJPA, factP6UGMGSTBWJO, fact5CNKUXZC3NKR, factC2AWSOCZBH6H, Shared01.factXFQCT3HWLR65, Shared01.factA5JIJKCBSY3V, Shared01.fact22KFVVZJBSGR, Shared01.factYLYQLWGB652H, Shared01.factUN2MJVDYFL6M, factV3HTXN5P3LTO, Shared01.factG5PJV4MCKXPT, Shared01.factSS6P6ERTSIAR, Shared01.fact4WUNBJAIIFDP, Shared01.factS4LGU2DRFLIA, Shared01.factPWAVRZOKONXE, Shared01.fact2ITWKRYHGREN, factIRWK4BDDJAYP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (unitInterval) = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  Core.mk_realises 2036768 (dec_false factGFZSDJJIK2FV) (dec_false factCYP4SB35YYAA) (dec_false fact45A7SH5DQAM6) (dec_false Shared01.factLVJBCTU7ZSYT) (dec_false factGQDQHHCK6LLV) (dec_true Shared01.fact5JPBM4WDLINM) (dec_false Shared01.factEMRU5SGVZJPA) (dec_false factP6UGMGSTBWJO) (dec_false fact5CNKUXZC3NKR) (dec_false factC2AWSOCZBH6H) (dec_true Shared01.factXFQCT3HWLR65) (dec_false Shared01.factA5JIJKCBSY3V) (dec_true Shared01.fact22KFVVZJBSGR) (dec_false Shared01.factYLYQLWGB652H) (dec_false Shared01.factUN2MJVDYFL6M) (dec_false factV3HTXN5P3LTO) (dec_true Shared01.factG5PJV4MCKXPT) (dec_true Shared01.factSS6P6ERTSIAR) (dec_true Shared01.fact4WUNBJAIIFDP) (dec_true Shared01.factS4LGU2DRFLIA) (dec_true Shared01.factPWAVRZOKONXE) (dec_false Shared01.fact2ITWKRYHGREN) (dec_false factIRWK4BDDJAYP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2036768 : Nat).testBit i.val) :=
  ⟨(unitInterval), inferInstance, Shared01.factRUTNTL5GGJM3, realises16⟩
-- 00000100001111101110100: sum(one-point-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Circle)))) ∧ (T1Space ((Unit) ⊕ (Circle))) ∧ (T2Space ((Unit) ⊕ (Circle))) ∧ (CompactSpace ((Unit) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Circle)))) ∧ (¬(Finite ((Unit) ⊕ (Circle)))) := ⟨factBBPBHLYUOVGR, factO6SFUNYWPHYV, factRMVWJKDBCDPF, fact7QSNM2OF3XQY, factV2PWTVZZOHEO, factX4F4N7R7WDY2, factLQFUSHOZTDHD, fact5VJ3JD5JIN54, factUPVV7DCP66V3, factPXFOCHFDUJTG, factEQGWRAJMUORG, factDCKP2QHGOFIM, factSANIPS26FWKM, factO3JDLS6GHUND, fact6OKEUDQWNDLS, fact6UK3F37VHSH4, factFWCF4QJ7ASVV, factFWBWZPWDOFKR, factM5T4O5VIYFSA, fact4U7DGQE27SV4, fact2525TLTLT22F, factIBVHYT2FVNNU, factVTP4NLU3RKLI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow ((Unit) ⊕ (Circle)) = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  Core.mk_realises 1539104 (dec_false factBBPBHLYUOVGR) (dec_false factO6SFUNYWPHYV) (dec_false factRMVWJKDBCDPF) (dec_false fact7QSNM2OF3XQY) (dec_false factV2PWTVZZOHEO) (dec_true factX4F4N7R7WDY2) (dec_false factLQFUSHOZTDHD) (dec_false fact5VJ3JD5JIN54) (dec_false factUPVV7DCP66V3) (dec_false factPXFOCHFDUJTG) (dec_true factEQGWRAJMUORG) (dec_true factDCKP2QHGOFIM) (dec_true factSANIPS26FWKM) (dec_true factO3JDLS6GHUND) (dec_true fact6OKEUDQWNDLS) (dec_false fact6UK3F37VHSH4) (dec_true factFWCF4QJ7ASVV) (dec_true factFWBWZPWDOFKR) (dec_true factM5T4O5VIYFSA) (dec_false fact4U7DGQE27SV4) (dec_true fact2525TLTLT22F) (dec_false factIBVHYT2FVNNU) (dec_false factVTP4NLU3RKLI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1539104 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Circle)), inferInstance, factF5HJ3LRWGWS4, realises20⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact4QXIC5ZGSRTJ, factUIIGGU7A4BNO, factEWHJYILBVKK4, factFRSMY5R5MIMD, fact3P4HNDDIAQEO, factXEXLJTNMH2VV, factEH7QQ756NT3N, factKFULESH6OC62, factELSHLJI376EZ, factUKF3B3P3JFHA, factQEYUGSA5RYBX, factDHEAQBUJL63D, factTPIPDBRWYOSY, fact5KKEKG6P5MAI, factNQAJEGSZ3VCM, fact5XBHB3PXCH4J, factZ7STMAVNXE5T, factE2JOJH3HFOGD, factOL5LMIZNO4SC, factJ7FBSUE7BJUV, factWVX6PQHONWLE, factJXKL3NEH5OK7, factSZXMYZTXBQC4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact4QXIC5ZGSRTJ) (dec_true factUIIGGU7A4BNO) (dec_true factEWHJYILBVKK4) (dec_true factFRSMY5R5MIMD) (dec_true fact3P4HNDDIAQEO) (dec_true factXEXLJTNMH2VV) (dec_false factEH7QQ756NT3N) (dec_false factKFULESH6OC62) (dec_false factELSHLJI376EZ) (dec_false factUKF3B3P3JFHA) (dec_false factQEYUGSA5RYBX) (dec_false factDHEAQBUJL63D) (dec_true factTPIPDBRWYOSY) (dec_false fact5KKEKG6P5MAI) (dec_false factNQAJEGSZ3VCM) (dec_false fact5XBHB3PXCH4J) (dec_true factZ7STMAVNXE5T) (dec_true factE2JOJH3HFOGD) (dec_true factOL5LMIZNO4SC) (dec_false factJ7FBSUE7BJUV) (dec_true factWVX6PQHONWLE) (dec_false factJXKL3NEH5OK7) (dec_false factSZXMYZTXBQC4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, factOX64K7WPDCBC, realises52⟩
-- 00000100001101101110000: sum(cantor-cube-two-to-c, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness72 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (T1Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (T2Space ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)))) := ⟨factJGFWFPOAHNHF, factTZX27KIPFFF5, factTOYNQUPQ6Z7S, factINLHZI4Z75LE, fact3WSI2MUTGXUZ, factOZ2HDL76TXPW, factCXL6HJGXAYEY, factEWMVPLGIYP5J, factN75FKF5ZX3U5, factTGNAACU3C3YS, factTBIJL2ZPGUD6, factZ6NFNDVOKSXC, fact3HLSKYWVQS6T, factFOITYWO55FN5, factL27WUV5FVZC3, fact5XDPJFHYNLMD, factETNBJ2I7YHTT, factNFLD5XN7IHLJ, factPFG46KTFAPGZ, factXSMI7HILEXP3, factN5RZBYHTFFJ6, fact7WUEXUYQ43EC, fact56R3PBN3JBBQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow ((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)) = (fun i ↦ (486432 : Nat).testBit i.val) :=
  Core.mk_realises 486432 (dec_false factJGFWFPOAHNHF) (dec_false factTZX27KIPFFF5) (dec_false factTOYNQUPQ6Z7S) (dec_false factINLHZI4Z75LE) (dec_false fact3WSI2MUTGXUZ) (dec_true factOZ2HDL76TXPW) (dec_false factCXL6HJGXAYEY) (dec_false factEWMVPLGIYP5J) (dec_false factN75FKF5ZX3U5) (dec_false factTGNAACU3C3YS) (dec_true factTBIJL2ZPGUD6) (dec_true factZ6NFNDVOKSXC) (dec_false fact3HLSKYWVQS6T) (dec_true factFOITYWO55FN5) (dec_true factL27WUV5FVZC3) (dec_false fact5XDPJFHYNLMD) (dec_true factETNBJ2I7YHTT) (dec_true factNFLD5XN7IHLJ) (dec_true factPFG46KTFAPGZ) (dec_false factXSMI7HILEXP3) (dec_false factN5RZBYHTFFJ6) (dec_false fact7WUEXUYQ43EC) (dec_false fact56R3PBN3JBBQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (486432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeTwoToC.Space) ⊕ (Circle)), inferInstance, fact2ZOE6JF4QIZ6, realises72⟩
-- 00000011101101111100000: countable-power(naturals-supercontinuum-power)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness123 : (¬(TopologyByExample.RigidSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T1Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (T2Space (ℕ → (TopologyByExample.NaturalsSupercontinuumPower))) ∧ (¬(CompactSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(PreconnectedSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(DiscreteTopology (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) ∧ (¬(Finite (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)))) := ⟨factUJVLJ62AWJ6Q, factOKZ74XRBYW5M, factMHLJLSKNRXRK, factLSX35VWDORX4, fact53B6BUHD3QQP, factC3HENGUUQAQO, factYKKCDMNZBBDL, factV6LS2HTGYO5Y, fact5TFFUKFDTCYQ, factUYQAAV3PTWDE, fact3JSZJKKIEQNC, factH6PPM3PZQZ7R, fact5N63SV33YLJS, factCH7G3QKK7HJD, factKC7AJUEAREEW, factLU4DY2UUTQ4T, factSN2U4H4D3N4A, factFTXICAGLYOPC, factNC5SR5A42JIK, factUGBTZQGPRJCI, fact3X4SXBFTI2MN, factOSTTFXVH6H3X, factZLQMHON3OGMF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises123 : Core.studyRow (ℕ → (TopologyByExample.NaturalsSupercontinuumPower)) = (fun i ↦ (257472 : Nat).testBit i.val) :=
  Core.mk_realises 257472 (dec_false factUJVLJ62AWJ6Q) (dec_false factOKZ74XRBYW5M) (dec_false factMHLJLSKNRXRK) (dec_false factLSX35VWDORX4) (dec_false fact53B6BUHD3QQP) (dec_false factC3HENGUUQAQO) (dec_true factYKKCDMNZBBDL) (dec_true factV6LS2HTGYO5Y) (dec_true fact5TFFUKFDTCYQ) (dec_false factUYQAAV3PTWDE) (dec_true fact3JSZJKKIEQNC) (dec_true factH6PPM3PZQZ7R) (dec_false fact5N63SV33YLJS) (dec_true factCH7G3QKK7HJD) (dec_true factKC7AJUEAREEW) (dec_true factLU4DY2UUTQ4T) (dec_true factSN2U4H4D3N4A) (dec_true factFTXICAGLYOPC) (dec_false factNC5SR5A42JIK) (dec_false factUGBTZQGPRJCI) (dec_false fact3X4SXBFTI2MN) (dec_false factOSTTFXVH6H3X) (dec_false factZLQMHON3OGMF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (257472 : Nat).testBit i.val) :=
  ⟨(ℕ → (TopologyByExample.NaturalsSupercontinuumPower)), inferInstance, fact27NPXJZAEG4I, realises123⟩
-- 00000100001000001100100: sum(circle, closed-half-plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (¬(TopologyByExample.RigidSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (T1Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (T2Space ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(CompactSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(PreconnectedSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (TopologicalSpace.MetrizableSpace ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1))) ∧ (¬(DiscreteTopology ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) ∧ (¬(Finite ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)))) := ⟨factYI56BSKFBKUB, factPAGDW4ZFIGZZ, factRMZ4DDX56QB6, factTLUSDB5AFNRA, factAYGB4CARRY55, factUJNLUFUFQQL3, factCK74N66JHMUG, factVBM6SEULKL6X, factNJQQ5FJ33WXI, factNPBJE35RP2NM, factFROEVVZRSFLY, factUWV3KBNIEEW6, fact3VPJ4QXIAMAN, factFBPG6PV4YUQ4, factV6QXNCJUS4JK, factH2T3VJ3N22C4, factBP2G2M7TAYSN, factR3BRJNJQ3SCN, factFP7WOGPXM6J5, factDXIEOHOX5G7Y, factGIDYRNGL7OLB, factVMPKT6YMMIHN, factXLSY2E53BD2D⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)) = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  Core.mk_realises 1246240 (dec_false factYI56BSKFBKUB) (dec_false factPAGDW4ZFIGZZ) (dec_false factRMZ4DDX56QB6) (dec_false factTLUSDB5AFNRA) (dec_false factAYGB4CARRY55) (dec_true factUJNLUFUFQQL3) (dec_false factCK74N66JHMUG) (dec_false factVBM6SEULKL6X) (dec_false factNJQQ5FJ33WXI) (dec_false factNPBJE35RP2NM) (dec_true factFROEVVZRSFLY) (dec_false factUWV3KBNIEEW6) (dec_false fact3VPJ4QXIAMAN) (dec_false factFBPG6PV4YUQ4) (dec_false factV6QXNCJUS4JK) (dec_false factH2T3VJ3N22C4) (dec_true factBP2G2M7TAYSN) (dec_true factR3BRJNJQ3SCN) (dec_false factFP7WOGPXM6J5) (dec_false factDXIEOHOX5G7Y) (dec_true factGIDYRNGL7OLB) (dec_false factVMPKT6YMMIHN) (dec_false factXLSY2E53BD2D)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246240 : Nat).testBit i.val) :=
  ⟨((Circle) ⊕ (ℝ × Set.Ico (0 : ℝ) 1)), inferInstance, factV44UAKTK7XHN, realises138⟩
-- 00000100001101101010000: sum(cofinite-naturals, cantor-cube-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness158 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)))) := ⟨factMYO76SQRW4G3, factR7DBB3XCYHUG, factSF46HHSOYVJG, factJ3IFBO745ICH, factHKBHRWEZOIVI, factULEBEO6IOWJ4, fact4KIMOCRQFNQR, factXGS5SAVGRQJT, factVV45EKS66OW5, factPHPKP4AYKSWR, factHYVMN54UMWQN, factYLW7M3TD73CF, fact2ARDLQFLY2QR, factU5LPCQGAFOUP, fact2CDFRSVV2UVI, factDNMWNRLFKBZI, factFOZOIYP5D55R, factCKWKNQV2UJPD, factIUNBK5PDFOY4, factFNAGSXQ24O43, factTIVNXR573TWR, factF5U52KPMEUFP, factE7YYGQLPASK5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises158 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)) = (fun i ↦ (355360 : Nat).testBit i.val) :=
  Core.mk_realises 355360 (dec_false factMYO76SQRW4G3) (dec_false factR7DBB3XCYHUG) (dec_false factSF46HHSOYVJG) (dec_false factJ3IFBO745ICH) (dec_false factHKBHRWEZOIVI) (dec_true factULEBEO6IOWJ4) (dec_false fact4KIMOCRQFNQR) (dec_false factXGS5SAVGRQJT) (dec_false factVV45EKS66OW5) (dec_false factPHPKP4AYKSWR) (dec_true factHYVMN54UMWQN) (dec_true factYLW7M3TD73CF) (dec_false fact2ARDLQFLY2QR) (dec_true factU5LPCQGAFOUP) (dec_true fact2CDFRSVV2UVI) (dec_false factDNMWNRLFKBZI) (dec_true factFOZOIYP5D55R) (dec_false factCKWKNQV2UJPD) (dec_true factIUNBK5PDFOY4) (dec_false factFNAGSXQ24O43) (dec_false factTIVNXR573TWR) (dec_false factF5U52KPMEUFP) (dec_false factE7YYGQLPASK5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow158 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (355360 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.CantorCubeTwoToC.Space)), inferInstance, factJKTVV7POUTY4, realises158⟩
-- 00000100001111001010000: sum(cofinite-naturals, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (Unit)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Unit)))) := ⟨factJHEK2J27UER5, factXJ7GX6LFOQWN, factF4YOA2SQLSJF, fact63MD5PZOZMET, factMPXWINBGS5NR, fact3SM3FBJGCTGO, factRQFPG6C54SWD, factAIMC7SRXP2XF, factZ3KMTTKGI667, factEXP5FZZNGOX2, factDMM55SXHPPME, factY54B2EGMHKP5, factRIXZHBD7DEZ5, factWWXG5L6UTJNA, factD4KLXDMQTHAC, factOE4MH3WRAOG7, factTZMHSVPFMPWB, factEQWVYA2G4JAX, factTCIOU3PFRGPA, factL3ANWCAMUDQL, factWXDTAFNXDQOA, fact4GASC6NT57OU, factL6K54LXNKSIV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Unit)) = (fun i ↦ (343072 : Nat).testBit i.val) :=
  Core.mk_realises 343072 (dec_false factJHEK2J27UER5) (dec_false factXJ7GX6LFOQWN) (dec_false factF4YOA2SQLSJF) (dec_false fact63MD5PZOZMET) (dec_false factMPXWINBGS5NR) (dec_true fact3SM3FBJGCTGO) (dec_false factRQFPG6C54SWD) (dec_false factAIMC7SRXP2XF) (dec_false factZ3KMTTKGI667) (dec_false factEXP5FZZNGOX2) (dec_true factDMM55SXHPPME) (dec_true factY54B2EGMHKP5) (dec_true factRIXZHBD7DEZ5) (dec_true factWWXG5L6UTJNA) (dec_false factD4KLXDMQTHAC) (dec_false factOE4MH3WRAOG7) (dec_true factTZMHSVPFMPWB) (dec_false factEQWVYA2G4JAX) (dec_true factTCIOU3PFRGPA) (dec_false factL3ANWCAMUDQL) (dec_false factWXDTAFNXDQOA) (dec_false fact4GASC6NT57OU) (dec_false factL6K54LXNKSIV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (343072 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Unit)), inferInstance, factN3JATSYGR6RW, realises160⟩
-- 01101100000010001100100: sum(one-point-space, three-open-rigid-dendrites)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(CompactSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))))) := ⟨factULNZJNAB6IZ3, factNR5WVGBJYXYB, fact7HMQTNCY5K73, factAJHHC56SCTPQ, factZ6RK6Y4FVTF6, factNJ2QYAASYC5R, factDZ4LR6TZYRBA, factHNO5ROYW5JSJ, factGKNZP2UGMHPP, factTWA527RY5A6Z, fact36YRD4BYFSLP, fact25POY6DCJWTA, factEBZH37AENXSZ, factMIDZ6ZHVUDVM, factFH7ITIVT2BHN, fact4K5BRSQVJSBK, factQHRKEKH6OPXU, factAURZVN672VK4, factSZ7CZA2XRZNL, factTA6CRZTXYHE2, factDJUEBCGUH6YS, factSUXBRP374X4Y, factYGQJCOD3BGAT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))) = (fun i ↦ (1249334 : Nat).testBit i.val) :=
  Core.mk_realises 1249334 (dec_false factULNZJNAB6IZ3) (dec_true factNR5WVGBJYXYB) (dec_true fact7HMQTNCY5K73) (dec_false factAJHHC56SCTPQ) (dec_true factZ6RK6Y4FVTF6) (dec_true factNJ2QYAASYC5R) (dec_false factDZ4LR6TZYRBA) (dec_false factHNO5ROYW5JSJ) (dec_false factGKNZP2UGMHPP) (dec_false factTWA527RY5A6Z) (dec_false fact36YRD4BYFSLP) (dec_false fact25POY6DCJWTA) (dec_true factEBZH37AENXSZ) (dec_false factMIDZ6ZHVUDVM) (dec_false factFH7ITIVT2BHN) (dec_false fact4K5BRSQVJSBK) (dec_true factQHRKEKH6OPXU) (dec_true factAURZVN672VK4) (dec_false factSZ7CZA2XRZNL) (dec_false factTA6CRZTXYHE2) (dec_true factDJUEBCGUH6YS) (dec_false factSUXBRP374X4Y) (dec_false factYGQJCOD3BGAT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249334 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite))), inferInstance, factWPKO7RQ7G5SO, realises178⟩
-- 00000100001110001110100: sum(countable-power-pseudo-arc, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (T1Space ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (T2Space ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) := ⟨factGNDN7CTBOJTX, factKDA5DTZETI7N, factGWPEAJKQAEKV, factKBSXA5BFLLAQ, factFU6OYVEBVFMB, fact3TFUGTNLSTNJ, fact5KZGZYANGPWD, factBYFXHUFS2UKK, fact4ILRHPXZ3SGV, factE2EVVKMTZ5F4, fact3NEE4BSUGH7C, factZR3MPGTLSMHI, factMWSHEV2OSYWR, factSVKHT3AIEDH3, factPRHILOHL6MIH, fact5GNMKWROCOSZ, factJILZEYH2IAFV, factJ7RUQD4TWZ5I, factSO5RXJQ2KQTI, fact2STGM6KSDES3, fact2B66QSVGJQFO, fact52FYTL2GOTLH, factFGEARNM2OIHM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)) = (fun i ↦ (1514528 : Nat).testBit i.val) :=
  Core.mk_realises 1514528 (dec_false factGNDN7CTBOJTX) (dec_false factKDA5DTZETI7N) (dec_false factGWPEAJKQAEKV) (dec_false factKBSXA5BFLLAQ) (dec_false factFU6OYVEBVFMB) (dec_true fact3TFUGTNLSTNJ) (dec_false fact5KZGZYANGPWD) (dec_false factBYFXHUFS2UKK) (dec_false fact4ILRHPXZ3SGV) (dec_false factE2EVVKMTZ5F4) (dec_true fact3NEE4BSUGH7C) (dec_true factZR3MPGTLSMHI) (dec_true factMWSHEV2OSYWR) (dec_false factSVKHT3AIEDH3) (dec_false factPRHILOHL6MIH) (dec_false fact5GNMKWROCOSZ) (dec_true factJILZEYH2IAFV) (dec_true factJ7RUQD4TWZ5I) (dec_true factSO5RXJQ2KQTI) (dec_false fact2STGM6KSDES3) (dec_true fact2B66QSVGJQFO) (dec_false fact52FYTL2GOTLH) (dec_false factFGEARNM2OIHM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1514528 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)), inferInstance, factDW3UMKQSM2HR, realises192⟩
-- 00011111011100011101100: van-mill-boolean-group
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness202 : (¬(TopologyByExample.RigidSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.VanMill.Carrier) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.VanMill.Carrier)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier) ∧ (T1Space TopologyByExample.VanMill.Carrier) ∧ (T2Space TopologyByExample.VanMill.Carrier) ∧ (¬(CompactSpace TopologyByExample.VanMill.Carrier)) ∧ (PreconnectedSpace TopologyByExample.VanMill.Carrier) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Carrier) ∧ (¬(DiscreteTopology TopologyByExample.VanMill.Carrier)) ∧ (¬(Finite TopologyByExample.VanMill.Carrier)) := ⟨factI5VI64XRXJUY, factHDQHHEDHAQZM, factLNO4DBZAPZX2, factWB7HFJP3SW42, fact5AWRZIJPVJOZ, fact7P3T3AL3TFPU, factOFFQNBZZJWLL, fact3DMSODRZYZQR, factS4VTIRGQJIEQ, fact5PPH2DETESGE, factFOQ4ZW446FW2, factMTKGSV6MR42T, fact3R6NCJUCBCBF, factPIVZVF5WXWMN, fact6IDW6RDPV7HT, factKU4H2MIWQI33, factPCWPCNJDST4A, factTHK4MLMS2XYI, factMZ2XVV5R533V, factT6TLE4TP2WFT, factYUMICL4XCHHR, factJ64QIA7PU7BE, factMOIKOQOFKSFD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises202 : Core.studyRow (TopologyByExample.VanMill.Carrier) = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  Core.mk_realises 1806072 (dec_false factI5VI64XRXJUY) (dec_false factHDQHHEDHAQZM) (dec_false factLNO4DBZAPZX2) (dec_true factWB7HFJP3SW42) (dec_true fact5AWRZIJPVJOZ) (dec_true fact7P3T3AL3TFPU) (dec_true factOFFQNBZZJWLL) (dec_true fact3DMSODRZYZQR) (dec_false factS4VTIRGQJIEQ) (dec_true fact5PPH2DETESGE) (dec_true factFOQ4ZW446FW2) (dec_true factMTKGSV6MR42T) (dec_false fact3R6NCJUCBCBF) (dec_false factPIVZVF5WXWMN) (dec_false fact6IDW6RDPV7HT) (dec_true factKU4H2MIWQI33) (dec_true factPCWPCNJDST4A) (dec_true factTHK4MLMS2XYI) (dec_false factMZ2XVV5R533V) (dec_true factT6TLE4TP2WFT) (dec_true factYUMICL4XCHHR) (dec_false factJ64QIA7PU7BE) (dec_false factMOIKOQOFKSFD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1806072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.VanMill.Carrier), inferInstance, factERVDQ2EIWV22, realises202⟩
-- 11111100000010101101000: nonseparable-rigid-cw-complex-component
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness210 : (TopologyByExample.RigidSpace TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (T1Space TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (T2Space TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (¬(CompactSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (PreconnectedSpace TopologyByExample.NonseparableRigidCW.RootComponent) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(DiscreteTopology TopologyByExample.NonseparableRigidCW.RootComponent)) ∧ (¬(Finite TopologyByExample.NonseparableRigidCW.RootComponent)) := ⟨factJSVMGZZDBSIC, factTF2FIGCR6D3O, factB2VUIT6RG65F, factIMSKEO7MSMKA, factBNHJOM5JUDDP, fact43FLRFFGZRUI, factVNKZFBCNOC2O, factP7HU4SN3JAYV, factQM7Q7F5R7SGE, factLGSC5F2M3C4G, factQLCNT3CIMPLP, factFCOB2NJZV6GA, factISQLRZI2TJBB, factLTYGBC573RFO, fact2IAH2M3LSV5H, fact53HQ2XI2XZXO, factZAVGJZRNGD5D, factLYVAOHZYHWA4, factRPOIUZDWTHBN, factSZEMLYKL4JOI, factWKFISR4V4BLP, factHJDV4YWJAB6N, factIS35O442KN2L⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises210 : Core.studyRow (TopologyByExample.NonseparableRigidCW.RootComponent) = (fun i ↦ (741439 : Nat).testBit i.val) :=
  Core.mk_realises 741439 (dec_true factJSVMGZZDBSIC) (dec_true factTF2FIGCR6D3O) (dec_true factB2VUIT6RG65F) (dec_true factIMSKEO7MSMKA) (dec_true factBNHJOM5JUDDP) (dec_true fact43FLRFFGZRUI) (dec_false factVNKZFBCNOC2O) (dec_false factP7HU4SN3JAYV) (dec_false factQM7Q7F5R7SGE) (dec_false factLGSC5F2M3C4G) (dec_false factQLCNT3CIMPLP) (dec_false factFCOB2NJZV6GA) (dec_true factISQLRZI2TJBB) (dec_false factLTYGBC573RFO) (dec_true fact2IAH2M3LSV5H) (dec_false fact53HQ2XI2XZXO) (dec_true factZAVGJZRNGD5D) (dec_true factLYVAOHZYHWA4) (dec_false factRPOIUZDWTHBN) (dec_true factSZEMLYKL4JOI) (dec_false factWKFISR4V4BLP) (dec_false factHJDV4YWJAB6N) (dec_false factIS35O442KN2L)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (741439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NonseparableRigidCW.RootComponent), inferInstance, fact44ADZ6VDMCIC, realises210⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
