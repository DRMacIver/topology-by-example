/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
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
Generated witness proof shard 04 for explicit study spaces.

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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev spEBB2OJ6DO3QH := TopologyByExample.RealProjectiveThreeSpace × unitInterval
private noncomputable abbrev spQSWR57WUTO57 := Circle × TopologyByExample.TailedFigureEight
private theorem factPAEMR5JO734B : ¬(SimplyConnectedSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_simplyConnected
private theorem factDLCDRIBA6OKR : ¬(ContractibleSpace TopologyByExample.TorusStick) :=
  propLogicHSOW4744KAQM _ _ factPAEMR5JO734B (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.TorusStick)))
private theorem fact6EJ7AEO5LXWV : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_abelianFundamentalGroup
private theorem factLM3JW5V7F46P : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_finiteFundamentalGroup
private theorem factH6GTVQ5DXAHC : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_torsionFreeFundamentalGroup
private theorem factNF7R73V3GEDM : TopologyByExample.AsphericalSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_aspherical
private theorem factDTWGP5HVTCTL : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TorusStick := TopologyByExample.torusStick_admitsHSpaceStructure
private theorem factKLA3A7CNPKU7 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_trivialFirstHomology
private theorem factV7B6UHMXYAC4 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.TorusStick) :=
  propLogicHSOW4744KAQM _ _ factKLA3A7CNPKU7 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.TorusStick)))
private theorem factDMEBMVMEZ3AJ : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_eulerCharacteristicZero
private theorem factNMLTGWM4KLLF : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TorusStick) :=
  propLogicMWKKQGY7A2YT _ _ factDMEBMVMEZ3AJ (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.TorusStick)))
private theorem factEPRXFJUDT5OJ : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TorusStick := TopologyByExample.torusStick_torsionFreeHomology
private theorem factVWQWC2E5H6CD : ¬(TopologyByExample.FixedPointProperty TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_fixedPointProperty
private theorem factNJZRXTKL4SHT : ¬(Subsingleton TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_subsingleton
private theorem fact5RHS2SLE2Y7X : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_dimAtMostOne
private theorem factZQC3YZCM5TSO : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TorusStick) := TopologyByExample.torusStick_not_homogeneous
private theorem factPLNMSR5YK4EB : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TorusStick := TopologyByExample.torusStick_homeomorphismFixedPointProperty
private theorem factHTK4STE3QBU6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TorusStick) :=
  propLogicPO62FX7M2V75 _ _ _ factPLNMSR5YK4EB factNJZRXTKL4SHT (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.TorusStick)))
private theorem factKQI6K3BLGVFB : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_finitelyManyOrbits
private theorem factFRMUE7CKWQFF : TopologyByExample.CWComplexSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_cwComplexSpace
private theorem factD2DN2LHVJBWB : PreconnectedSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_preconnectedSpace
private theorem fact7G3MDZFL7SPQ : CompactSpace TopologyByExample.TorusStick := TopologyByExample.torusStick_compactSpace
private theorem factKT2FGLLL5ART : ¬(ContractibleSpace (spQSWR57WUTO57)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factUH5C5IUJAMEJ : ¬(SimplyConnectedSpace (spQSWR57WUTO57)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factFRZ3AFSB7ZUI : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TailedFigureEight) := TopologyByExample.TailedFigureEight.not_abelianFundamentalGroupSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h14 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h14
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionPM7NMJ65FXVY : Nonempty TopologyByExample.TailedFigureEight := by
  have h16 : Nonempty TopologyByExample.TailedFigureEight := inferInstance
  exact h16
private theorem fact7MDMOWZ6355P : ¬(TopologyByExample.AbelianFundamentalGroupSpace (spQSWR57WUTO57)) :=
  have _h15 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h17 : Nonempty TopologyByExample.TailedFigureEight := conditionPM7NMJ65FXVY
  propLogicOANGXDX5MQHV _ _ _ factFRZ3AFSB7ZUI («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact4G7RRST4355J : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spQSWR57WUTO57)) :=
  have _h20 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h21 : Nonempty TopologyByExample.TailedFigureEight := conditionPM7NMJ65FXVY
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factJFQNNKUEH3R5 : TopologyByExample.CWComplexSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.cwComplexSpace
private theorem fact6FH42LK3Z6DI : PreconnectedSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.preconnectedSpace
private theorem fact4LT6JTFUGLEZ : CompactSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.compactSpace
private theorem factVSJOJ7MOD7P5 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.dimAtMostOneSpace
private theorem factVM7LESHJB4O3 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TailedFigureEight :=
  propLogicZRZ2ZRSH7ZXC _ _ _ _ _ factJFQNNKUEH3R5 fact6FH42LK3Z6DI fact4LT6JTFUGLEZ factVSJOJ7MOD7P5 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.TailedFigureEight)))
private theorem factXIEZZCNLAMRJ : TopologyByExample.TorsionFreeFundamentalGroupSpace (spQSWR57WUTO57) :=
  have _h26 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h27 : Nonempty TopologyByExample.TailedFigureEight := conditionPM7NMJ65FXVY
  propLogicDQ53D6FEWALC _ _ _ Shared00.factUPOOCH7WGC35 factVM7LESHJB4O3 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact2PZBQ3AXDXQZ : TopologyByExample.AsphericalSpace TopologyByExample.TailedFigureEight :=
  propLogic5U6MFJBCV666 _ _ _ _ _ factJFQNNKUEH3R5 fact6FH42LK3Z6DI fact4LT6JTFUGLEZ factVSJOJ7MOD7P5 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.TailedFigureEight)))
private theorem factPW5ZI2JYILBZ : TopologyByExample.AsphericalSpace (spQSWR57WUTO57) :=
  have _h32 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h33 : Nonempty TopologyByExample.TailedFigureEight := conditionPM7NMJ65FXVY
  propLogicDQ53D6FEWALC _ _ _ Shared00.factSKJGDFVVHLU5 fact2PZBQ3AXDXQZ («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factHGLO3GCKFTUP : TopologyByExample.PathPreconnectedSpace TopologyByExample.TailedFigureEight :=
  propLogicIRMZMUXRMMDI _ _ _ factJFQNNKUEH3R5 fact6FH42LK3Z6DI (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.TailedFigureEight)))
private theorem factGO6HEF3K7NTK : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TailedFigureEight) :=
  propLogic7P4VMALEVM6E _ _ _ factHGLO3GCKFTUP factFRZ3AFSB7ZUI (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.TailedFigureEight)))
private theorem fact4ISNPZO2SSOT : ¬(TopologyByExample.AdmitsHSpaceStructure (spQSWR57WUTO57)) :=
  propLogicOANGXDX5MQHV _ _ _ factGO6HEF3K7NTK («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factSBVPZ756VCS5 : ¬(TopologyByExample.TrivialFirstHomologySpace (spQSWR57WUTO57)) := TopologyByExample.TailedFigureEight.circle_not_trivialFirstHomology
private theorem factMU7GCOPWDD5F : ¬(TopologyByExample.AcyclicSpace (spQSWR57WUTO57)) :=
  propLogicHSOW4744KAQM _ _ factSBVPZ756VCS5 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (spQSWR57WUTO57)))
private theorem factVQ57GQ3TRSCW : ¬(TopologyByExample.RationallyAcyclicSpace (spQSWR57WUTO57)) :=
  have _h44 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h45 : Nonempty TopologyByExample.TailedFigureEight := conditionPM7NMJ65FXVY
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factLOF5CPEIR6QX : TopologyByExample.TorsionFreeHomologySpace (spQSWR57WUTO57) := TopologyByExample.TailedFigureEight.circle_torsionFreeHomology
private theorem factXB5Z24J5344H : TopologyByExample.EulerCharacteristicZeroSpace (spQSWR57WUTO57) := TopologyByExample.TailedFigureEight.circle_eulerCharacteristicZero
private theorem factXAIBOJ6POPFA : ¬(TopologyByExample.FixedPointProperty (spQSWR57WUTO57)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factG7NYHILSVOO3 : ¬(Subsingleton (spQSWR57WUTO57)) :=
  propLogicHSOW4744KAQM _ _ factSBVPZ756VCS5 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (spQSWR57WUTO57)))
private theorem factBOYFOW2K3JTP : ¬(TopologyByExample.DimAtMostOneSpace (spQSWR57WUTO57)) := TopologyByExample.TailedFigureEight.circle_not_dimAtMostOne
private theorem factXTD5VVMUKIWW : ¬(TopologyByExample.HomogeneousSpace (spQSWR57WUTO57)) := TopologyByExample.TailedFigureEight.circle_not_homogeneous
private theorem fact7LYH24ONJNW4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQSWR57WUTO57)) :=
  propLogicHSOW4744KAQM _ _ fact4ISNPZO2SSOT (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spQSWR57WUTO57)))
private theorem factRF3SWSSLSQE3 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TailedFigureEight :=
  propLogicEQZXJHKU5NX6 _ _ _ _ factJFQNNKUEH3R5 fact4LT6JTFUGLEZ factVSJOJ7MOD7P5 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.TailedFigureEight)))
private theorem factQOKQXTTWKCHU : TopologyByExample.FinitelyManyOrbitsSpace (spQSWR57WUTO57) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factMPOZHKJOSQ6I factRF3SWSSLSQE3 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factJHFGEDXTGFAG : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spQSWR57WUTO57)) :=
  have _h58 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h59 : Nonempty TopologyByExample.TailedFigureEight := conditionPM7NMJ65FXVY
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factJF362GLHPSOV : TopologyByExample.CWComplexSpace (spQSWR57WUTO57) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBWDBZK2R3JOV factJFQNNKUEH3R5 Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factMNBADEHJX5AS : PreconnectedSpace (spQSWR57WUTO57) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D fact6FH42LK3Z6DI (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact6RMWIW6PIRNF : CompactSpace (spQSWR57WUTO57) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 fact4LT6JTFUGLEZ (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem factQ4NL7KJZF4AS : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.asph
private theorem fact3QS3ICHM4EQZ : ¬(ContractibleSpace TopologyByExample.Wild.WTube) :=
  propLogicBTI3WTX5LYSO _ _ factQ4NL7KJZF4AS (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTube)))
private theorem factCL2KDVHQCH67 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.finite
private theorem factOGZGBIM2HNZT : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTube) :=
  propLogicBTI3WTX5LYSO _ _ factCL2KDVHQCH67 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTube)))
private theorem factUUOIWUZEMKED : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.abelian
private theorem fact3BSVCKKPNNG7 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.torsion
private theorem factGH4R2YGZ7MCO : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.hspace
private theorem fact4KWJILURNFDP : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.euler
private theorem factOWBFAXCEBRHC : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube) :=
  propLogicMWKKQGY7A2YT _ _ fact4KWJILURNFDP (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTube)))
private theorem factDRIRGUMMSLZW : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube) :=
  propLogicHSOW4744KAQM _ _ factOWBFAXCEBRHC (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTube)))
private theorem factMOXJETNQXP2J : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.cw
private theorem factNIPPTFCZ5ZWP : PreconnectedSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.connected
private theorem factMEDBMZNTBVZS : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTube :=
  propLogicIRMZMUXRMMDI _ _ _ factMOXJETNQXP2J factNIPPTFCZ5ZWP (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionZ47JE5JTCGPT : Nonempty TopologyByExample.Wild.WTube := by
  have h78 : Nonempty TopologyByExample.Wild.WTube := inferInstance
  exact h78
private theorem factSP5NQLAHO6AL : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube) :=
  have _h79 : Nonempty TopologyByExample.Wild.WTube := conditionZ47JE5JTCGPT
  propLogicMRIYWJYDYRXC _ _ _ _ factMEDBMZNTBVZS factUUOIWUZEMKED factOGZGBIM2HNZT (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.WTube)))
private theorem fact4VHCGPHJPOOK : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.hom
private theorem factAFRKZ3P5CNVO : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.fpp
private theorem fact2275UKHWEAYN : ¬(Subsingleton TopologyByExample.Wild.WTube) :=
  have _h82 : Nonempty TopologyByExample.Wild.WTube := conditionZ47JE5JTCGPT
  propLogicBTI3WTX5LYSO _ _ factAFRKZ3P5CNVO (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTube)))
private theorem factQ46CE33UJ7Q4 : CompactSpace TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.compact
private theorem factVSX735MIQ2XT : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube) := TopologyByExample.Wild.WTube.orbits
private theorem factVSQHGT6OQ54H : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factMOXJETNQXP2J factQ46CE33UJ7Q4 factVSX735MIQ2XT (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube)))
private theorem fact63MPHPRYPMYU : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube) :=
  propLogicBTI3WTX5LYSO _ _ factVSX735MIQ2XT (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube)))
private theorem factR5LUEM24CQ4P : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube) :=
  propLogicHSOW4744KAQM _ _ factGH4R2YGZ7MCO (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.WTube)))
private theorem factLFACGRPETJDP : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube := TopologyByExample.Wild.WTube.hfpp
private theorem factUJ3DCQRLVIQV : ¬(ContractibleSpace (spEBB2OJ6DO3QH)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factS23SZ6FXF7IO («conditional_rule.product-contractible» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factWUH7ETDI2ODO : ¬(SimplyConnectedSpace (spEBB2OJ6DO3QH)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factXUIL77Z7C7ZH («conditional_rule.product-simply-connected» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h95 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h97 : Nonempty unitInterval := inferInstance
  exact h97
private theorem factVQZX75GA6VYM : TopologyByExample.AbelianFundamentalGroupSpace (spEBB2OJ6DO3QH) :=
  have _h96 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h98 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factCV7A7ZRRN2A2 Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factZKNUTDLSIRQE : TopologyByExample.FiniteFundamentalGroupSpace (spEBB2OJ6DO3QH) :=
  have _h101 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h102 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factULTGDLTIJFZC Shared00.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact7KEILLCFXSQ2 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spEBB2OJ6DO3QH)) :=
  have _h105 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h106 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact6SGH6676X5FU («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact6CDJIJ5AA7HQ : ¬(TopologyByExample.AsphericalSpace (spEBB2OJ6DO3QH)) :=
  have _h109 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h110 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact7UF5BDYYGYVS («conditional_rule.product-aspherical» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factE5DI3NOK4WKR : TopologyByExample.AdmitsHSpaceStructure (spEBB2OJ6DO3QH) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factQ5X6QQZBTMRZ Shared00.factVBLXYDUTCYOT («conditional_rule.product-h-space» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factMT4FNB55WIGS : ¬(TopologyByExample.AcyclicSpace (spEBB2OJ6DO3QH)) :=
  have _h115 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h116 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factYDSX5KX3LI6Y («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factKCWCXR6CESBK : ¬(TopologyByExample.RationallyAcyclicSpace (spEBB2OJ6DO3QH)) :=
  have _h119 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h120 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factNTPL772U47HB («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factRPLCDDR3C7TI : ¬(TopologyByExample.TrivialFirstHomologySpace (spEBB2OJ6DO3QH)) :=
  have _h123 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h124 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factGMZAXFQUN576 («conditional_rule.product-trivial-first-homology-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact5ZX5SE7MW3MC : ¬(TopologyByExample.TorsionFreeHomologySpace (spEBB2OJ6DO3QH)) :=
  have _h127 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h128 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factCDZ7VQJEU7NH («conditional_rule.product-torsion-free-homology-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factQHWAJWCPPFHD : TopologyByExample.EulerCharacteristicZeroSpace (spEBB2OJ6DO3QH) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared00.factKUOPZWI4E7GA Shared00.factOCPARYWET3OJ («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factHYUTFDCAEYZG : ¬(TopologyByExample.FixedPointProperty (spEBB2OJ6DO3QH)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact4Z37QLB7IGBY («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factR6233EVU3YN6 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectiveThreeSpace) :=
  have _h138 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicMWKKQGY7A2YT _ _ Shared00.factOCPARYWET3OJ (fun _ ↦ «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factWHPETW6CD242 : ¬(DiscreteTopology TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicHSOW4744KAQM _ _ factR6233EVU3YN6 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factPOMOFYAG6E33 : ¬(DiscreteTopology (spEBB2OJ6DO3QH)) :=
  have _h141 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ factWHPETW6CD242 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factHXWOZFTJPBX6 : ¬(Subsingleton (spEBB2OJ6DO3QH)) :=
  propLogicBTI3WTX5LYSO _ _ factPOMOFYAG6E33 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spEBB2OJ6DO3QH)))
private theorem factLUT2WBSR5GWW : ¬(TopologyByExample.DimAtMostOneSpace (spEBB2OJ6DO3QH)) :=
  have _h145 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h146 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factLAK6VNNGUWKS («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factNYWRLAM2YKSR : ¬(TopologyByExample.HomogeneousSpace (spEBB2OJ6DO3QH)) := TopologyByExample.Cylinders.realProjectiveThreeSpace
private theorem fact3HUYXTLOFS6K : ¬(TopologyByExample.BihomogeneousSpace (spEBB2OJ6DO3QH)) :=
  propLogicHSOW4744KAQM _ _ factNYWRLAM2YKSR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEBB2OJ6DO3QH)))
private theorem fact2VKTJ5FA7FE4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEBB2OJ6DO3QH)) :=
  propLogicHSOW4744KAQM _ _ fact3HUYXTLOFS6K (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spEBB2OJ6DO3QH)))
private theorem factYTQ2BUI4UWJ5 : TopologyByExample.FinitelyManyOrbitsSpace (spEBB2OJ6DO3QH) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factKXQRTE5POGLN Shared00.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact62BITR23HTXY : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spEBB2OJ6DO3QH)) :=
  have _h155 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  have _h156 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factNRYQRQGWKQDW («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factSBVG47F7Y3PB : TopologyByExample.CWComplexSpace (spEBB2OJ6DO3QH) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factGLAI7NN7NWMU Shared00.fact6JIIX4VPO64F Shared00.factQ7XVQMLE23S5 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factOIGFGRJMJYSU : PreconnectedSpace (spEBB2OJ6DO3QH) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IKDMCZRLJ7K Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factIG7IUPBNE6AT : CompactSpace (spEBB2OJ6DO3QH) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factCMK3MUC3PON2 Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact3VIWXCFJPG5Z : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.asph
private theorem fact2B3BVYDX3HZC : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogicBTI3WTX5LYSO _ _ fact3VIWXCFJPG5Z (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factNTECG42QTA67 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonabelian
private theorem factI3EFXFRBD57D : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factNTECG42QTA67 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factVPQ2NMU5W2BZ : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.infiniteGroup
private theorem factDOR23NOX4QBK : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.torsion
private theorem factSO3BSYQAW64D : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.cw
private theorem factIWGCMNSYRVQO : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.connected
private theorem factAECNBY2NKC4S : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factSO3BSYQAW64D factIWGCMNSYRVQO (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factM76YFIT3RAH2 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogic7P4VMALEVM6E _ _ _ factAECNBY2NKC4S factNTECG42QTA67 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factZZ54YBLHLMJS : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.homology
private theorem factNBFQMU4IMKAA : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogicHSOW4744KAQM _ _ factZZ54YBLHLMJS (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factDX4CZRETSMP3 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.euler
private theorem factDQ4KRBM2U676 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogicMWKKQGY7A2YT _ _ factDX4CZRETSMP3 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factHRKZVHSMUC23 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.first
private theorem factKB22M3CCRKR3 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNI2LSANWX2UD : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := by
  have h177 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := inferInstance
  exact h177
private theorem factQ35U6XYUIM4L : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  have _h178 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := conditionNI2LSANWX2UD
  propLogicBTI3WTX5LYSO _ _ factKB22M3CCRKR3 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem fact3OA3OBMMEV5T : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.compact
private theorem factSSFLZTPCWUNM : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factSO3BSYQAW64D fact3OA3OBMMEV5T factZZ54YBLHLMJS (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factNWMGNV5M5W6F : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.nonhomogeneous
private theorem factBZERMCIHC5RA : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factNTECG42QTA67 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)))
private theorem factA2MQZYD77ZU7 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.orbits
private theorem factN7IPE3VR3OUL : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick := TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.hfpp
private theorem factZ5AZALLJV7HQ : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.asph
private theorem factSDYXFEXRT7LO : ¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factZ5AZALLJV7HQ (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact5TDLP6G5QKIS : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.torsion
private theorem factYDIBKLUTU74H : ¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicHSOW4744KAQM _ _ fact5TDLP6G5QKIS (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem factWTMPXWNODOU5 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.abelian
private theorem factVYHB6PFY6ZPS : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.finiteGroup
private theorem fact3XCDXZ6F4K5W : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hspace
private theorem factIKA6YSGHHNFK : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.euler
private theorem factQ4KRRKZUE6YT : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicMWKKQGY7A2YT _ _ factIKA6YSGHHNFK (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem factH4VJZEVUPVQC : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicHSOW4744KAQM _ _ factQ4KRRKZUE6YT (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem factOGFOH3BNU2F4 : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cw
private theorem factTQ45ANV3BDX6 : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.connected
private theorem factBKZTHJIIDLB5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factOGFOH3BNU2F4 factTQ45ANV3BDX6 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKOBBSY3IACJQ : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := by
  have h195 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := inferInstance
  exact h195
private theorem factWO22RQUFJYYD : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  have _h196 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := conditionKOBBSY3IACJQ
  propLogicMRIYWJYDYRXC _ _ _ _ factBKZTHJIIDLB5 factWTMPXWNODOU5 factYDIBKLUTU74H (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem factO4HHM7HFVUKB : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factBKZTHJIIDLB5 factWTMPXWNODOU5 fact5TDLP6G5QKIS (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact5KAZPO3V6MVW : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.noFpp
private theorem factIDAKMCKCWUPA : ¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  have _h201 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := conditionKOBBSY3IACJQ
  propLogicBTI3WTX5LYSO _ _ fact5KAZPO3V6MVW (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem factDXUHVSM3U7C5 : CompactSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.compact
private theorem factQRZZSS5OEOZS : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicO44TQQB2FZ6L _ _ _ _ _ factOGFOH3BNU2F4 factTQ45ANV3BDX6 factDXUHVSM3U7C5 factZ5AZALLJV7HQ (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem fact5ZCYOSN7MZ3Z : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.nonhomogeneous
private theorem fact2VFASRCULJZT : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
  propLogicHSOW4744KAQM _ _ fact3XCDXZ6F4K5W (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)))
private theorem factQ5OCL3PNXKY4 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.orbits
private theorem factJGD3PBDXS4SH : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hfpp
-- 0010111000110000011: torus-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness4 : (¬(ContractibleSpace TopologyByExample.TorusStick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.TorusStick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TorusStick) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TorusStick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TorusStick) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.TorusStick) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TorusStick) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TorusStick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TorusStick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TorusStick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.TorusStick)) ∧ (¬(Subsingleton TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.TorusStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.TorusStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TorusStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TorusStick) := ⟨factDLCDRIBA6OKR, factPAEMR5JO734B, fact6EJ7AEO5LXWV, factLM3JW5V7F46P, factH6GTVQ5DXAHC, factNF7R73V3GEDM, factDTWGP5HVTCTL, factV7B6UHMXYAC4, factNMLTGWM4KLLF, factKLA3A7CNPKU7, factEPRXFJUDT5OJ, factDMEBMVMEZ3AJ, factVWQWC2E5H6CD, factNJZRXTKL4SHT, fact5RHS2SLE2Y7X, factZQC3YZCM5TSO, factHTK4STE3QBU6, factKQI6K3BLGVFB, factPLNMSR5YK4EB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises4 : Core.studyRow (TopologyByExample.TorusStick) = (fun i ↦ (396404 : Nat).testBit i.val) :=
  Core.mk_realises 396404 (dec_false factDLCDRIBA6OKR) (dec_false factPAEMR5JO734B) (dec_true fact6EJ7AEO5LXWV) (dec_false factLM3JW5V7F46P) (dec_true factH6GTVQ5DXAHC) (dec_true factNF7R73V3GEDM) (dec_true factDTWGP5HVTCTL) (dec_false factV7B6UHMXYAC4) (dec_false factNMLTGWM4KLLF) (dec_false factKLA3A7CNPKU7) (dec_true factEPRXFJUDT5OJ) (dec_true factDMEBMVMEZ3AJ) (dec_false factVWQWC2E5H6CD) (dec_false factNJZRXTKL4SHT) (dec_false fact5RHS2SLE2Y7X) (dec_false factZQC3YZCM5TSO) (dec_false factHTK4STE3QBU6) (dec_true factKQI6K3BLGVFB) (dec_true factPLNMSR5YK4EB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow4 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396404 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.TorusStick), inferInstance, ⟨factFRMUE7CKWQFF, factD2DN2LHVJBWB, fact7G3MDZFL7SPQ⟩, realises4⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.TorusStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.TorusStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factFRMUE7CKWQFF), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factD2DN2LHVJBWB), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact7G3MDZFL7SPQ)⟩, Core.mk_realises 396404 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factDLCDRIBA6OKR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factPAEMR5JO734B)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6EJ7AEO5LXWV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factLM3JW5V7F46P)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factH6GTVQ5DXAHC)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factNF7R73V3GEDM)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factDTWGP5HVTCTL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factV7B6UHMXYAC4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factNMLTGWM4KLLF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factKLA3A7CNPKU7)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factEPRXFJUDT5OJ)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factDMEBMVMEZ3AJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factVWQWC2E5H6CD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factNJZRXTKL4SHT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact5RHS2SLE2Y7X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factZQC3YZCM5TSO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factHTK4STE3QBU6)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factKQI6K3BLGVFB)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factPLNMSR5YK4EB))⟩
-- 0000110000110000010: circle-cross-tailed-figure-eight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(ContractibleSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (TopologyByExample.AsphericalSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(Subsingleton (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.TailedFigureEight))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.TailedFigureEight))) := ⟨factKT2FGLLL5ART, factUH5C5IUJAMEJ, fact7MDMOWZ6355P, fact4G7RRST4355J, factXIEZZCNLAMRJ, factPW5ZI2JYILBZ, fact4ISNPZO2SSOT, factMU7GCOPWDD5F, factVQ57GQ3TRSCW, factSBVPZ756VCS5, factLOF5CPEIR6QX, factXB5Z24J5344H, factXAIBOJ6POPFA, factG7NYHILSVOO3, factBOYFOW2K3JTP, factXTD5VVMUKIWW, fact7LYH24ONJNW4, factQOKQXTTWKCHU, factJHFGEDXTGFAG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (Circle × TopologyByExample.TailedFigureEight) = (fun i ↦ (134192 : Nat).testBit i.val) :=
  Core.mk_realises 134192 (dec_false factKT2FGLLL5ART) (dec_false factUH5C5IUJAMEJ) (dec_false fact7MDMOWZ6355P) (dec_false fact4G7RRST4355J) (dec_true factXIEZZCNLAMRJ) (dec_true factPW5ZI2JYILBZ) (dec_false fact4ISNPZO2SSOT) (dec_false factMU7GCOPWDD5F) (dec_false factVQ57GQ3TRSCW) (dec_false factSBVPZ756VCS5) (dec_true factLOF5CPEIR6QX) (dec_true factXB5Z24J5344H) (dec_false factXAIBOJ6POPFA) (dec_false factG7NYHILSVOO3) (dec_false factBOYFOW2K3JTP) (dec_false factXTD5VVMUKIWW) (dec_false fact7LYH24ONJNW4) (dec_true factQOKQXTTWKCHU) (dec_false factJHFGEDXTGFAG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134192 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.TailedFigureEight), inferInstance, ⟨factJF362GLHPSOV, factMNBADEHJX5AS, fact6RMWIW6PIRNF⟩, realises20⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.TailedFigureEight)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.TailedFigureEight), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factJF362GLHPSOV), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factMNBADEHJX5AS), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact6RMWIW6PIRNF)⟩, Core.mk_realises 134192 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factKT2FGLLL5ART)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factUH5C5IUJAMEJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact7MDMOWZ6355P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact4G7RRST4355J)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factXIEZZCNLAMRJ)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factPW5ZI2JYILBZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact4ISNPZO2SSOT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factMU7GCOPWDD5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factVQ57GQ3TRSCW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factSBVPZ756VCS5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factLOF5CPEIR6QX)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factXB5Z24J5344H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factXAIBOJ6POPFA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factG7NYHILSVOO3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factBOYFOW2K3JTP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factXTD5VVMUKIWW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact7LYH24ONJNW4)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factQOKQXTTWKCHU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factJHFGEDXTGFAG))⟩
-- 0010100000110000001: circle-cross-sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (¬(ContractibleSpace TopologyByExample.Wild.WTube)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube) := ⟨fact3QS3ICHM4EQZ, factOGZGBIM2HNZT, factUUOIWUZEMKED, factCL2KDVHQCH67, fact3BSVCKKPNNG7, factQ4NL7KJZF4AS, factGH4R2YGZ7MCO, factDRIRGUMMSLZW, factOWBFAXCEBRHC, factSP5NQLAHO6AL, fact4VHCGPHJPOOK, fact4KWJILURNFDP, factAFRKZ3P5CNVO, fact2275UKHWEAYN, factVSQHGT6OQ54H, fact63MPHPRYPMYU, factR5LUEM24CQ4P, factVSX735MIQ2XT, factLFACGRPETJDP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow (TopologyByExample.Wild.WTube) = (fun i ↦ (265236 : Nat).testBit i.val) :=
  Core.mk_realises 265236 (dec_false fact3QS3ICHM4EQZ) (dec_false factOGZGBIM2HNZT) (dec_true factUUOIWUZEMKED) (dec_false factCL2KDVHQCH67) (dec_true fact3BSVCKKPNNG7) (dec_false factQ4NL7KJZF4AS) (dec_false factGH4R2YGZ7MCO) (dec_false factDRIRGUMMSLZW) (dec_false factOWBFAXCEBRHC) (dec_false factSP5NQLAHO6AL) (dec_true fact4VHCGPHJPOOK) (dec_true fact4KWJILURNFDP) (dec_false factAFRKZ3P5CNVO) (dec_false fact2275UKHWEAYN) (dec_false factVSQHGT6OQ54H) (dec_false fact63MPHPRYPMYU) (dec_false factR5LUEM24CQ4P) (dec_false factVSX735MIQ2XT) (dec_true factLFACGRPETJDP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265236 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTube), inferInstance, ⟨factMOXJETNQXP2J, factNIPPTFCZ5ZWP, factQ46CE33UJ7Q4⟩, realises36⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTube)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTube), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factMOXJETNQXP2J), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factNIPPTFCZ5ZWP), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factQ46CE33UJ7Q4)⟩, Core.mk_realises 265236 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact3QS3ICHM4EQZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factOGZGBIM2HNZT)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factUUOIWUZEMKED)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factCL2KDVHQCH67)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact3BSVCKKPNNG7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factQ4NL7KJZF4AS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factGH4R2YGZ7MCO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factDRIRGUMMSLZW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factOWBFAXCEBRHC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factSP5NQLAHO6AL)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact4VHCGPHJPOOK)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact4KWJILURNFDP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factAFRKZ3P5CNVO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact2275UKHWEAYN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factVSQHGT6OQ54H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact63MPHPRYPMYU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factR5LUEM24CQ4P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factVSX735MIQ2XT)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factLFACGRPETJDP))⟩
-- 0011001000010000010: rp3-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (¬(ContractibleSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RealProjectiveThreeSpace × unitInterval))) := ⟨factUJ3DCQRLVIQV, factWUH7ETDI2ODO, factVQZX75GA6VYM, factZKNUTDLSIRQE, fact7KEILLCFXSQ2, fact6CDJIJ5AA7HQ, factE5DI3NOK4WKR, factMT4FNB55WIGS, factKCWCXR6CESBK, factRPLCDDR3C7TI, fact5ZX5SE7MW3MC, factQHWAJWCPPFHD, factHYUTFDCAEYZG, factHXWOZFTJPBX6, factLUT2WBSR5GWW, factNYWRLAM2YKSR, fact2VKTJ5FA7FE4, factYTQ2BUI4UWJ5, fact62BITR23HTXY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow (TopologyByExample.RealProjectiveThreeSpace × unitInterval) = (fun i ↦ (133196 : Nat).testBit i.val) :=
  Core.mk_realises 133196 (dec_false factUJ3DCQRLVIQV) (dec_false factWUH7ETDI2ODO) (dec_true factVQZX75GA6VYM) (dec_true factZKNUTDLSIRQE) (dec_false fact7KEILLCFXSQ2) (dec_false fact6CDJIJ5AA7HQ) (dec_true factE5DI3NOK4WKR) (dec_false factMT4FNB55WIGS) (dec_false factKCWCXR6CESBK) (dec_false factRPLCDDR3C7TI) (dec_false fact5ZX5SE7MW3MC) (dec_true factQHWAJWCPPFHD) (dec_false factHYUTFDCAEYZG) (dec_false factHXWOZFTJPBX6) (dec_false factLUT2WBSR5GWW) (dec_false factNYWRLAM2YKSR) (dec_false fact2VKTJ5FA7FE4) (dec_true factYTQ2BUI4UWJ5) (dec_false fact62BITR23HTXY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133196 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealProjectiveThreeSpace × unitInterval), inferInstance, ⟨factSBVG47F7Y3PB, factOIGFGRJMJYSU, factIG7IUPBNE6AT⟩, realises52⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealProjectiveThreeSpace × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealProjectiveThreeSpace × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factSBVG47F7Y3PB), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factOIGFGRJMJYSU), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factIG7IUPBNE6AT)⟩, Core.mk_realises 133196 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factUJ3DCQRLVIQV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factWUH7ETDI2ODO)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factVQZX75GA6VYM)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factZKNUTDLSIRQE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact7KEILLCFXSQ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact6CDJIJ5AA7HQ)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factE5DI3NOK4WKR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factMT4FNB55WIGS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factKCWCXR6CESBK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factRPLCDDR3C7TI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact5ZX5SE7MW3MC)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factQHWAJWCPPFHD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factHYUTFDCAEYZG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factHXWOZFTJPBX6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factLUT2WBSR5GWW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factNYWRLAM2YKSR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact2VKTJ5FA7FE4)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factYTQ2BUI4UWJ5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact62BITR23HTXY))⟩
-- 0000000000010000011: figure-eight-cross-rp3-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) := ⟨fact2B3BVYDX3HZC, factI3EFXFRBD57D, factNTECG42QTA67, factVPQ2NMU5W2BZ, factDOR23NOX4QBK, fact3VIWXCFJPG5Z, factM76YFIT3RAH2, factNBFQMU4IMKAA, factDQ4KRBM2U676, factHRKZVHSMUC23, factZZ54YBLHLMJS, factDX4CZRETSMP3, factKB22M3CCRKR3, factQ35U6XYUIM4L, factSSFLZTPCWUNM, factNWMGNV5M5W6F, factBZERMCIHC5RA, factA2MQZYD77ZU7, factN7IPE3VR3OUL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick) = (fun i ↦ (395264 : Nat).testBit i.val) :=
  Core.mk_realises 395264 (dec_false fact2B3BVYDX3HZC) (dec_false factI3EFXFRBD57D) (dec_false factNTECG42QTA67) (dec_false factVPQ2NMU5W2BZ) (dec_false factDOR23NOX4QBK) (dec_false fact3VIWXCFJPG5Z) (dec_false factM76YFIT3RAH2) (dec_false factNBFQMU4IMKAA) (dec_false factDQ4KRBM2U676) (dec_false factHRKZVHSMUC23) (dec_false factZZ54YBLHLMJS) (dec_true factDX4CZRETSMP3) (dec_false factKB22M3CCRKR3) (dec_false factQ35U6XYUIM4L) (dec_false factSSFLZTPCWUNM) (dec_false factNWMGNV5M5W6F) (dec_false factBZERMCIHC5RA) (dec_true factA2MQZYD77ZU7) (dec_true factN7IPE3VR3OUL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395264 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick), inferInstance, ⟨factSO3BSYQAW64D, factIWGCMNSYRVQO, fact3OA3OBMMEV5T⟩, realises68⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.RealProjectiveThreeSpace.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factSO3BSYQAW64D), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factIWGCMNSYRVQO), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact3OA3OBMMEV5T)⟩, Core.mk_realises 395264 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact2B3BVYDX3HZC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factI3EFXFRBD57D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factNTECG42QTA67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factVPQ2NMU5W2BZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factDOR23NOX4QBK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact3VIWXCFJPG5Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factM76YFIT3RAH2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factNBFQMU4IMKAA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factDQ4KRBM2U676)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factHRKZVHSMUC23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factZZ54YBLHLMJS)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factDX4CZRETSMP3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factKB22M3CCRKR3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factQ35U6XYUIM4L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factSSFLZTPCWUNM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factNWMGNV5M5W6F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factBZERMCIHC5RA)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factA2MQZYD77ZU7)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factN7IPE3VR3OUL))⟩
-- 0011000000010000011: sphere-cross-rp3-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(ContractibleSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(Subsingleton TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) := ⟨factSDYXFEXRT7LO, factYDIBKLUTU74H, factWTMPXWNODOU5, factVYHB6PFY6ZPS, fact5TDLP6G5QKIS, factZ5AZALLJV7HQ, fact3XCDXZ6F4K5W, factH4VJZEVUPVQC, factQ4KRRKZUE6YT, factWO22RQUFJYYD, factO4HHM7HFVUKB, factIKA6YSGHHNFK, fact5KAZPO3V6MVW, factIDAKMCKCWUPA, factQRZZSS5OEOZS, fact5ZCYOSN7MZ3Z, fact2VFASRCULJZT, factQ5OCL3PNXKY4, factJGD3PBDXS4SH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) = (fun i ↦ (395276 : Nat).testBit i.val) :=
  Core.mk_realises 395276 (dec_false factSDYXFEXRT7LO) (dec_false factYDIBKLUTU74H) (dec_true factWTMPXWNODOU5) (dec_true factVYHB6PFY6ZPS) (dec_false fact5TDLP6G5QKIS) (dec_false factZ5AZALLJV7HQ) (dec_false fact3XCDXZ6F4K5W) (dec_false factH4VJZEVUPVQC) (dec_false factQ4KRRKZUE6YT) (dec_false factWO22RQUFJYYD) (dec_false factO4HHM7HFVUKB) (dec_true factIKA6YSGHHNFK) (dec_false fact5KAZPO3V6MVW) (dec_false factIDAKMCKCWUPA) (dec_false factQRZZSS5OEOZS) (dec_false fact5ZCYOSN7MZ3Z) (dec_false fact2VFASRCULJZT) (dec_true factQ5OCL3PNXKY4) (dec_true factJGD3PBDXS4SH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395276 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick), inferInstance, ⟨factOGFOH3BNU2F4, factTQ45ANV3BDX6, factDXUHVSM3U7C5⟩, realises84⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factOGFOH3BNU2F4), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factTQ45ANV3BDX6), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factDXUHVSM3U7C5)⟩, Core.mk_realises 395276 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factSDYXFEXRT7LO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factYDIBKLUTU74H)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWTMPXWNODOU5)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factVYHB6PFY6ZPS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5TDLP6G5QKIS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factZ5AZALLJV7HQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact3XCDXZ6F4K5W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factH4VJZEVUPVQC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factQ4KRRKZUE6YT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factWO22RQUFJYYD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factO4HHM7HFVUKB)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factIKA6YSGHHNFK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5KAZPO3V6MVW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factIDAKMCKCWUPA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factQRZZSS5OEOZS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact5ZCYOSN7MZ3Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact2VFASRCULJZT)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factQ5OCL3PNXKY4)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factJGD3PBDXS4SH))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
