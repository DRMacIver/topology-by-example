/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared01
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
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RealProjectivePlane
import TopologyByExample.Spaces.Sphere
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
import TopologyByExample.Theorems.PolishSpacesCore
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
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
Generated witness proof shard 10 for explicit study spaces.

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
private noncomputable abbrev spZUM6UYCVQJDT := TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace
private noncomputable abbrev sp5C6V2L2GQXLR := Circle × TopologyByExample.RealProjectivePlane
private noncomputable abbrev spMORUYCQ4OFDN := TopologyByExample.EuclSphere 2 × unitInterval
private theorem factHIS6RGG7P47G : ¬(ContractibleSpace Empty) := TopologyByExample.PolishSpaces.empty_not_contractible
private theorem fact2LITW2M77FVW : IsEmpty Empty := inferInstance
private theorem factWV67J55KARJE : ¬(SimplyConnectedSpace Empty) :=
  propLogicMWKKQGY7A2YT _ _ fact2LITW2M77FVW (fun _ ↦ «conditional_rule.simply-connected-implies-nonempty» (X := (Empty)))
private theorem factZXPK3ODLJRV2 : Subsingleton Empty := inferInstance
private theorem factL6ZPESQLCQBO : TopologyByExample.AbelianFundamentalGroupSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (Empty)))
private theorem factNC6XTIIEBUNS : TopologyByExample.FiniteFundamentalGroupSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-finite-fundamental-group» (X := (Empty)))
private theorem factZCEM7YVPGKIR : TopologyByExample.TorsionFreeFundamentalGroupSpace Empty :=
  propLogic2ONNXVYZFURY _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-fundamental-group» (X := (Empty)))
private theorem factYFBD5XXVXZWE : TopologyByExample.AsphericalSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (Empty)))
private theorem fact22QWNXVKM7JK : ¬(TopologyByExample.AdmitsHSpaceStructure Empty) :=
  propLogic7P4VMALEVM6E _ _ _ factZXPK3ODLJRV2 factHIS6RGG7P47G (fun _ _ ↦ «conditional_rule.subsingleton-h-space-implies-contractible» (X := (Empty)))
private theorem factTYRUGVWIJBGO : ¬(TopologyByExample.AcyclicSpace Empty) :=
  propLogicNDFIW4KYMVYV _ _ _ factZXPK3ODLJRV2 factHIS6RGG7P47G (fun _ _ ↦ «conditional_rule.subsingleton-acyclic-implies-contractible» (X := (Empty)))
private theorem factS7RJD37SH62K : ¬(TopologyByExample.RationallyAcyclicSpace Empty) :=
  propLogic7P4VMALEVM6E _ _ _ factZXPK3ODLJRV2 factHIS6RGG7P47G (fun _ _ ↦ «conditional_rule.subsingleton-rationally-acyclic-implies-contractible» (X := (Empty)))
private theorem factF673SPJ4ABTV : TopologyByExample.TrivialFirstHomologySpace Empty :=
  propLogic2ONNXVYZFURY _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (Empty)))
private theorem factR6XJXMHJX246 : TopologyByExample.TorsionFreeHomologySpace Empty :=
  propLogic2ONNXVYZFURY _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (Empty)))
private theorem factQD6TMPFZETID : TopologyByExample.EulerCharacteristicZeroSpace Empty :=
  propLogicFEAQZA76HAL6 _ _ _ factZXPK3ODLJRV2 factHIS6RGG7P47G (fun _ h2 ↦ «conditional_rule.subsingleton-not-contractible-implies-euler-characteristic-zero» (X := (Empty)) (h2 := h2))
private theorem fact4OSVBRJZ3GUC : ¬(TopologyByExample.FixedPointProperty Empty) := TopologyByExample.PolishSpaces.empty_not_fixedPointProperty
private theorem factYN235X3CUN62 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem factYKGETDFLVPHN : TopologyByExample.DimAtMostOneSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factYN235X3CUN62 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Empty)))
private theorem fact5Y2P4WCE7JEC : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem factOIJLIO5VY4YO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem factMB67KKQO5VKI : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ fact5Y2P4WCE7JEC (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem factTMYSG2Z5V5AO : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic7P4VMALEVM6E _ _ _ factZXPK3ODLJRV2 factOIJLIO5VY4YO (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem factLBZSSLFZFEEO : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact7KR5ETIWFP2Z : TopologyByExample.BiconnectedSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact446MT3KNFPDZ : PreconnectedSpace Empty :=
  propLogic2ONNXVYZFURY _ _ fact7KR5ETIWFP2Z (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem factMFA5B72KH4CY : Finite Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factZXPK3ODLJRV2 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem factMPG5YROZ3UGD : CompactSpace Empty :=
  propLogicOVQ5B3QYRHE2 _ _ factMFA5B72KH4CY (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact22PH4BFVBGDK : ¬(ContractibleSpace (sp5C6V2L2GQXLR)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factQCBKADKSVAEO : ¬(SimplyConnectedSpace (sp5C6V2L2GQXLR)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h42 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h44 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h44
private theorem fact7WOLTUU6RZBX : TopologyByExample.AbelianFundamentalGroupSpace (sp5C6V2L2GQXLR) :=
  have _h43 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h45 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicDQ53D6FEWALC _ _ _ Shared01.factYLJMLOZTVLK4 Shared01.factTKSFZRHWMDMD («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factU6UBR3EIR6CE : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp5C6V2L2GQXLR)) :=
  have _h48 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h49 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factJTB3QEYXK7QV : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp5C6V2L2GQXLR)) :=
  have _h52 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h53 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared01.factY6QL6AWZJUFR («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCWUOHQB2OG5T : ¬(TopologyByExample.AsphericalSpace (sp5C6V2L2GQXLR)) :=
  have _h56 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h57 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared01.factKYXLUS2GD654 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCVXKDIAMSLH3 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp5C6V2L2GQXLR)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared01.factIJPOXKRQSJOQ («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factZV4JGRM5TM5D : ¬(TopologyByExample.AcyclicSpace (sp5C6V2L2GQXLR)) :=
  have _h62 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h63 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact3CRPV7TX6EO2 («conditional_rule.product-acyclic-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact5AEEOJYPQSCB : ¬(TopologyByExample.RationallyAcyclicSpace (sp5C6V2L2GQXLR)) :=
  have _h66 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h67 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact22YFXH762PRU : ¬(TopologyByExample.TrivialFirstHomologySpace (sp5C6V2L2GQXLR)) :=
  have _h70 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h71 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factQ4V5IN5JXGNS : ¬(TopologyByExample.TorsionFreeHomologySpace (sp5C6V2L2GQXLR)) :=
  have _h74 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h75 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factAKMD2UT3IPZ6 («conditional_rule.product-torsion-free-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factLFA46ILMTVDT : TopologyByExample.EulerCharacteristicZeroSpace (sp5C6V2L2GQXLR) := TopologyByExample.CircleRP2Stick.eulerProduct
private theorem fact47FZTQYEL5JS : ¬(TopologyByExample.FixedPointProperty (sp5C6V2L2GQXLR)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4APUXTG6RVQF : ¬(DiscreteTopology (sp5C6V2L2GQXLR)) :=
  have _h81 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicAHLBXSEGHYIE _ _ Shared01.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBPMRFJLZ5RVR : ¬(Subsingleton (sp5C6V2L2GQXLR)) :=
  propLogicBTI3WTX5LYSO _ _ fact4APUXTG6RVQF (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp5C6V2L2GQXLR)))
private theorem factR7G4RFWZZTQE : ¬(TopologyByExample.DimAtMostOneSpace (sp5C6V2L2GQXLR)) :=
  have _h85 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h86 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factNGJEC4ITQDTL («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factDZWAEAF2RQXB : TopologyByExample.HomogeneousSpace (sp5C6V2L2GQXLR) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact3YBNUIIUYUH2 Shared01.factGZQINBWKNT5U (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factI5KX2KFFOHDH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5C6V2L2GQXLR)) :=
  propLogicHSOW4744KAQM _ _ factCVXKDIAMSLH3 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp5C6V2L2GQXLR)))
private theorem factSH7RXXNLWLRX : TopologyByExample.FinitelyManyOrbitsSpace (sp5C6V2L2GQXLR) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factMPOZHKJOSQ6I Shared01.factSQI22LHU7FOE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factMQJKVIBTDPCH : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5C6V2L2GQXLR)) :=
  have _h95 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h96 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factS327QQYVQBMP : TopologyByExample.CWComplexSpace (sp5C6V2L2GQXLR) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factBWDBZK2R3JOV Shared01.factB2Y7EOFMGUHM Shared01.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact6JPYU6WKHLPI : PreconnectedSpace (sp5C6V2L2GQXLR) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact7IOEVKABKI3D Shared01.factT6AZR2K6TSDG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factCEBKHQ4GTK4U : CompactSpace (sp5C6V2L2GQXLR) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factZDGZINGKFVX6 Shared01.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4SLTVADRDF32 : ¬(ContractibleSpace (spMORUYCQ4OFDN)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factC5PLLKP6UVWB («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factO7OIOGVXGYTU : SimplyConnectedSpace (spMORUYCQ4OFDN) :=
  propLogicDQ53D6FEWALC _ _ _ Shared01.factCD4AZZ534LDA Shared01.factOCJTHFF7Y6HF («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h109 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h111 : Nonempty unitInterval := inferInstance
  exact h111
private theorem fact6JNYXKP25ASB : TopologyByExample.AbelianFundamentalGroupSpace (spMORUYCQ4OFDN) :=
  have _h110 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h112 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared01.factXXIHMHEQH7LN Shared01.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factNMK3D3XBEWXX : TopologyByExample.FiniteFundamentalGroupSpace (spMORUYCQ4OFDN) :=
  have _h115 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h116 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared01.factJLU365SRD6YD Shared01.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factH5C4IEDZXUDK : TopologyByExample.TorsionFreeFundamentalGroupSpace (spMORUYCQ4OFDN) :=
  have _h119 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h120 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared01.factEZ4JDBSYYZBE Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factZWBJMRCFA7WX : ¬(TopologyByExample.AsphericalSpace (spMORUYCQ4OFDN)) :=
  have _h123 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h124 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factX3ZTFAHVKEJ6 : ¬(TopologyByExample.AdmitsHSpaceStructure (spMORUYCQ4OFDN)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factZ4HRBOQLQFSR : ¬(TopologyByExample.AcyclicSpace (spMORUYCQ4OFDN)) :=
  have _h129 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h130 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factO6OWYOJUQBUG («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factL7LLBXJGT2Q3 : ¬(TopologyByExample.RationallyAcyclicSpace (spMORUYCQ4OFDN)) :=
  have _h133 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h134 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factUR6AA6RAUZ4R («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factX26B2BWRRJDT : TopologyByExample.TrivialFirstHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic2ONNXVYZFURY _ _ Shared01.factCD4AZZ534LDA (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact4QTDJU623OFB : TopologyByExample.TrivialFirstHomologySpace (spMORUYCQ4OFDN) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared01.factKUOPZWI4E7GA factX26B2BWRRJDT («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factVGBOXT52FJVP : TopologyByExample.TorsionFreeHomologySpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_torsionFreeHomology
private theorem factH22H5IUBKULX : TopologyByExample.TorsionFreeHomologySpace (spMORUYCQ4OFDN) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared01.factKUOPZWI4E7GA factVGBOXT52FJVP («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factSW3CNERRKIBP : ¬(TopologyByExample.EulerCharacteristicZeroSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_eulerCharacteristicZero
private theorem factISGF6JAKSI4N : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spMORUYCQ4OFDN)) :=
  propLogic6LHP7PKPFHG5 _ _ _ _ _ Shared01.factKUOPZWI4E7GA factSW3CNERRKIBP («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem fact2TYAE4UUDJVQ : ¬(TopologyByExample.FixedPointProperty (spMORUYCQ4OFDN)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factE3CHKBTIUWY6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factPDYW7UDMHZPJ : ¬(DiscreteTopology (spMORUYCQ4OFDN)) :=
  have _h148 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ Shared01.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factDEQPC7R54VDZ : ¬(Subsingleton (spMORUYCQ4OFDN)) :=
  propLogicBTI3WTX5LYSO _ _ factPDYW7UDMHZPJ (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spMORUYCQ4OFDN)))
private theorem factUW7SACVFLTXW : ¬(TopologyByExample.DimAtMostOneSpace (spMORUYCQ4OFDN)) :=
  have _h152 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h153 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factIDIYT3MT3A3B («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factYHJWG5X3G6F5 : ¬(TopologyByExample.HomogeneousSpace (spMORUYCQ4OFDN)) := TopologyByExample.Cylinders.sphere
private theorem factXTIXOJVWHXRK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spMORUYCQ4OFDN)) :=
  propLogicHSOW4744KAQM _ _ factX3ZTFAHVKEJ6 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spMORUYCQ4OFDN)))
private theorem factB2BERGXPY5G2 : TopologyByExample.FinitelyManyOrbitsSpace (spMORUYCQ4OFDN) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact25C676OUATZB Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factL2ZC7B5O5XHO : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spMORUYCQ4OFDN)) :=
  have _h160 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h161 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factMXY3KDMXVJ5J («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factIMKTSMZ6MVKB : TopologyByExample.CWComplexSpace (spMORUYCQ4OFDN) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factUT65C33GL4JN Shared01.fact6JIIX4VPO64F Shared01.factKE45BRK2RDVH («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factQK35NPILZQ6D : PreconnectedSpace (spMORUYCQ4OFDN) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTFDWUWKYC2IF Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factNXV3E5PDMYIH : CompactSpace (spMORUYCQ4OFDN) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factLVLBALH3SVLA Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (unitInterval)))
private theorem factAM2ANDUKQPIY : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.asph
private theorem fact7SCSQDXRNXYS : ¬(ContractibleSpace TopologyByExample.Wild.PTubeP) :=
  propLogicBTI3WTX5LYSO _ _ factAM2ANDUKQPIY (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factEV56VK6HXDN3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.finite
private theorem factLFAPC3Z7EG7Q : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP) :=
  propLogicBTI3WTX5LYSO _ _ factEV56VK6HXDN3 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factM4PL2OONWUUU : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.abelian
private theorem factPXCSR3VBHHVN : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.torsion
private theorem factXH64BVCQPHXZ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.hspace
private theorem factDA4ERIWFSSAO : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.euler
private theorem factMG7XBI7BG5R7 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP) :=
  propLogicMWKKQGY7A2YT _ _ factDA4ERIWFSSAO (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factHIFJL427CPEQ : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP) :=
  propLogicHSOW4744KAQM _ _ factMG7XBI7BG5R7 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factU4QUJVH3WQE6 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.cw
private theorem factYOZJ4DK4NCC3 : PreconnectedSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.connected
private theorem factH5MPAFJKXKVH : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTubeP :=
  propLogicIRMZMUXRMMDI _ _ _ factU4QUJVH3WQE6 factYOZJ4DK4NCC3 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTubeP)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVZMHKSYKGYYL : Nonempty TopologyByExample.Wild.PTubeP := by
  have h180 : Nonempty TopologyByExample.Wild.PTubeP := inferInstance
  exact h180
private theorem factITSN3DMIZQ2X : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP) :=
  have _h181 : Nonempty TopologyByExample.Wild.PTubeP := conditionVZMHKSYKGYYL
  propLogicMRIYWJYDYRXC _ _ _ _ factH5MPAFJKXKVH factM4PL2OONWUUU factLFAPC3Z7EG7Q (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factMM4K6MJSKYWX : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factH5MPAFJKXKVH factM4PL2OONWUUU factPXCSR3VBHHVN (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factLLG53FCCAD43 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.hfpp
private theorem fact5UKNC2KWWQPO : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP) :=
  propLogicHSOW4744KAQM _ _ factLLG53FCCAD43 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factYW62J7HKH42T : ¬(Subsingleton TopologyByExample.Wild.PTubeP) :=
  propLogicBTI3WTX5LYSO _ _ factAM2ANDUKQPIY (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factH3SS2VGNTB6K : CompactSpace TopologyByExample.Wild.PTubeP := TopologyByExample.Wild.PTubeP.compact
private theorem factU2ICO2TXALYC : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP) := TopologyByExample.Wild.PTubeP.orbits
private theorem factIKG5X5N7GGPH : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factU4QUJVH3WQE6 factH3SS2VGNTB6K factU2ICO2TXALYC (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP)))
private theorem fact6TN6B6QJFXRS : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP) :=
  propLogicBTI3WTX5LYSO _ _ factU2ICO2TXALYC (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factCYN23ZC5KNDB : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP) :=
  propLogicHSOW4744KAQM _ _ factXH64BVCQPHXZ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PTubeP)))
private theorem factKLRUNLNGGVYT : ¬(ContractibleSpace (spZUM6UYCVQJDT)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared01.factS23SZ6FXF7IO («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact65ZIWCJ6NWWT : ¬(SimplyConnectedSpace (spZUM6UYCVQJDT)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared01.factXUIL77Z7C7ZH («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h201 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h201
private theorem factUGTJJLKTCV3L : TopologyByExample.AbelianFundamentalGroupSpace (spZUM6UYCVQJDT) :=
  have _h200 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h202 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicDQ53D6FEWALC _ _ _ Shared01.factXXIHMHEQH7LN Shared01.factCV7A7ZRRN2A2 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFFV7O7ZAIN2L : TopologyByExample.FiniteFundamentalGroupSpace (spZUM6UYCVQJDT) :=
  have _h205 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h206 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicDQ53D6FEWALC _ _ _ Shared01.factJLU365SRD6YD Shared01.factULTGDLTIJFZC («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact6CQ2XURQEDPR : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spZUM6UYCVQJDT)) :=
  have _h209 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h210 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ Shared01.fact6SGH6676X5FU («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact2X3L32GOR4J7 : ¬(TopologyByExample.AsphericalSpace (spZUM6UYCVQJDT)) :=
  have _h213 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h214 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ Shared01.fact7UF5BDYYGYVS («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factVCFI4UMLYIMF : ¬(TopologyByExample.AdmitsHSpaceStructure (spZUM6UYCVQJDT)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factNJF5O6SAIELI : ¬(TopologyByExample.AcyclicSpace (spZUM6UYCVQJDT)) :=
  have _h219 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h220 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factYDSX5KX3LI6Y («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factMXVPB4T6RUZ7 : ¬(TopologyByExample.RationallyAcyclicSpace (spZUM6UYCVQJDT)) :=
  have _h223 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h224 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factNTPL772U47HB («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factWFMU3HESA2VZ : ¬(TopologyByExample.TrivialFirstHomologySpace (spZUM6UYCVQJDT)) :=
  have _h227 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h228 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factGMZAXFQUN576 («conditional_rule.product-trivial-first-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factOZY5DNZIX7YU : ¬(TopologyByExample.TorsionFreeHomologySpace (spZUM6UYCVQJDT)) :=
  have _h231 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h232 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factCDZ7VQJEU7NH («conditional_rule.product-torsion-free-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factKIKLMCUTVZN6 : TopologyByExample.EulerCharacteristicZeroSpace (spZUM6UYCVQJDT) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.eulerProduct
private theorem factWOMLK27PLXYG : ¬(TopologyByExample.FixedPointProperty (spZUM6UYCVQJDT)) :=
  propLogicJWH3GYU5KA63 _ _ _ Shared01.fact4Z37QLB7IGBY («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFDKIINODTI2J : ¬(DiscreteTopology (spZUM6UYCVQJDT)) :=
  have _h238 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicAHLBXSEGHYIE _ _ Shared01.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGPUFDVXAHQ7E : ¬(Subsingleton (spZUM6UYCVQJDT)) :=
  propLogicBTI3WTX5LYSO _ _ factFDKIINODTI2J (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spZUM6UYCVQJDT)))
private theorem factOTQ6GI57US4Q : ¬(TopologyByExample.DimAtMostOneSpace (spZUM6UYCVQJDT)) :=
  have _h242 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h243 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factLAK6VNNGUWKS («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factTQHBO2KGD6HI : TopologyByExample.HomogeneousSpace (spZUM6UYCVQJDT) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factVO23UFJMPULX Shared01.fact3JRCBLNQNCUU (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factU7YEYXUENBM4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZUM6UYCVQJDT)) :=
  propLogicHSOW4744KAQM _ _ factVCFI4UMLYIMF (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spZUM6UYCVQJDT)))
private theorem factECSIJ7HVHXZL : TopologyByExample.FinitelyManyOrbitsSpace (spZUM6UYCVQJDT) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact25C676OUATZB Shared01.factKXQRTE5POGLN (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factGR7NPOJQO46L : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spZUM6UYCVQJDT)) :=
  have _h252 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h253 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared01.factNRYQRQGWKQDW («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factQ7XVQMLE23S5 : LocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicIRMZMUXRMMDI _ _ _ Shared01.factGLAI7NN7NWMU Shared01.factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factXTJWVEWBIYOH : TopologyByExample.CWComplexSpace (spZUM6UYCVQJDT) :=
  propLogicKYDVF47OZCWH _ _ _ _ _ Shared01.factUT65C33GL4JN Shared01.factGLAI7NN7NWMU factQ7XVQMLE23S5 («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factUFTBRT2JNMHS : PreconnectedSpace (spZUM6UYCVQJDT) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTFDWUWKYC2IF Shared01.fact7IKDMCZRLJ7K (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFUY73F3DRWEC : CompactSpace (spZUM6UYCVQJDT) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factLVLBALH3SVLA Shared01.factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
-- 0011110001110111010: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness10 : (¬(ContractibleSpace Empty)) ∧ (¬(SimplyConnectedSpace Empty)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace Empty) ∧ (TopologyByExample.FiniteFundamentalGroupSpace Empty) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace Empty) ∧ (TopologyByExample.AsphericalSpace Empty) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure Empty)) ∧ (¬(TopologyByExample.AcyclicSpace Empty)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace Empty)) ∧ (TopologyByExample.TrivialFirstHomologySpace Empty) ∧ (TopologyByExample.TorsionFreeHomologySpace Empty) ∧ (TopologyByExample.EulerCharacteristicZeroSpace Empty) ∧ (¬(TopologyByExample.FixedPointProperty Empty)) ∧ (Subsingleton Empty) ∧ (TopologyByExample.DimAtMostOneSpace Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) := ⟨factHIS6RGG7P47G, factWV67J55KARJE, factL6ZPESQLCQBO, factNC6XTIIEBUNS, factZCEM7YVPGKIR, factYFBD5XXVXZWE, fact22QWNXVKM7JK, factTYRUGVWIJBGO, factS7RJD37SH62K, factF673SPJ4ABTV, factR6XJXMHJX246, factQD6TMPFZETID, fact4OSVBRJZ3GUC, factZXPK3ODLJRV2, factYKGETDFLVPHN, fact5Y2P4WCE7JEC, factOIJLIO5VY4YO, factMB67KKQO5VKI, factTMYSG2Z5V5AO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises10 : Core.studyRow (Empty) = (fun i ↦ (192060 : Nat).testBit i.val) :=
  Core.mk_realises 192060 (dec_false factHIS6RGG7P47G) (dec_false factWV67J55KARJE) (dec_true factL6ZPESQLCQBO) (dec_true factNC6XTIIEBUNS) (dec_true factZCEM7YVPGKIR) (dec_true factYFBD5XXVXZWE) (dec_false fact22QWNXVKM7JK) (dec_false factTYRUGVWIJBGO) (dec_false factS7RJD37SH62K) (dec_true factF673SPJ4ABTV) (dec_true factR6XJXMHJX246) (dec_true factQD6TMPFZETID) (dec_false fact4OSVBRJZ3GUC) (dec_true factZXPK3ODLJRV2) (dec_true factYKGETDFLVPHN) (dec_true fact5Y2P4WCE7JEC) (dec_false factOIJLIO5VY4YO) (dec_true factMB67KKQO5VKI) (dec_false factTMYSG2Z5V5AO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow10 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (192060 : Nat).testBit i.val) := by
  first
  | exact ⟨(Empty), inferInstance, ⟨factLBZSSLFZFEEO, fact446MT3KNFPDZ, factMPG5YROZ3UGD⟩, realises10⟩
  | let smallEquiv := (equivShrink.{0} (Empty)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Empty), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factLBZSSLFZFEEO), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact446MT3KNFPDZ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factMPG5YROZ3UGD)⟩, Core.mk_realises 192060 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factHIS6RGG7P47G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factWV67J55KARJE)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factL6ZPESQLCQBO)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factNC6XTIIEBUNS)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factZCEM7YVPGKIR)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factYFBD5XXVXZWE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact22QWNXVKM7JK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factTYRUGVWIJBGO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factS7RJD37SH62K)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factF673SPJ4ABTV)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factR6XJXMHJX246)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factQD6TMPFZETID)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact4OSVBRJZ3GUC)) (dec_true ((TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph).mpr factZXPK3ODLJRV2)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr factYKGETDFLVPHN)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr fact5Y2P4WCE7JEC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factOIJLIO5VY4YO)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factMB67KKQO5VKI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factTMYSG2Z5V5AO))⟩
-- 0010000000010001010: circle-cross-real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(ContractibleSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(Subsingleton (Circle × TopologyByExample.RealProjectivePlane))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.RealProjectivePlane))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectivePlane))) := ⟨fact22PH4BFVBGDK, factQCBKADKSVAEO, fact7WOLTUU6RZBX, factU6UBR3EIR6CE, factJTB3QEYXK7QV, factCWUOHQB2OG5T, factCVXKDIAMSLH3, factZV4JGRM5TM5D, fact5AEEOJYPQSCB, fact22YFXH762PRU, factQ4V5IN5JXGNS, factLFA46ILMTVDT, fact47FZTQYEL5JS, factBPMRFJLZ5RVR, factR7G4RFWZZTQE, factDZWAEAF2RQXB, factI5KX2KFFOHDH, factSH7RXXNLWLRX, factMQJKVIBTDPCH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (Circle × TopologyByExample.RealProjectivePlane) = (fun i ↦ (165892 : Nat).testBit i.val) :=
  Core.mk_realises 165892 (dec_false fact22PH4BFVBGDK) (dec_false factQCBKADKSVAEO) (dec_true fact7WOLTUU6RZBX) (dec_false factU6UBR3EIR6CE) (dec_false factJTB3QEYXK7QV) (dec_false factCWUOHQB2OG5T) (dec_false factCVXKDIAMSLH3) (dec_false factZV4JGRM5TM5D) (dec_false fact5AEEOJYPQSCB) (dec_false fact22YFXH762PRU) (dec_false factQ4V5IN5JXGNS) (dec_true factLFA46ILMTVDT) (dec_false fact47FZTQYEL5JS) (dec_false factBPMRFJLZ5RVR) (dec_false factR7G4RFWZZTQE) (dec_true factDZWAEAF2RQXB) (dec_false factI5KX2KFFOHDH) (dec_true factSH7RXXNLWLRX) (dec_false factMQJKVIBTDPCH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165892 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.RealProjectivePlane), inferInstance, ⟨factS327QQYVQBMP, fact6JPYU6WKHLPI, factCEBKHQ4GTK4U⟩, realises26⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factS327QQYVQBMP), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact6JPYU6WKHLPI), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factCEBKHQ4GTK4U)⟩, Core.mk_realises 165892 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact22PH4BFVBGDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factQCBKADKSVAEO)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact7WOLTUU6RZBX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factU6UBR3EIR6CE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factJTB3QEYXK7QV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factCWUOHQB2OG5T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factCVXKDIAMSLH3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factZV4JGRM5TM5D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact5AEEOJYPQSCB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact22YFXH762PRU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factQ4V5IN5JXGNS)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factLFA46ILMTVDT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact47FZTQYEL5JS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factBPMRFJLZ5RVR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factR7G4RFWZZTQE)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factDZWAEAF2RQXB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factI5KX2KFFOHDH)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factSH7RXXNLWLRX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factMQJKVIBTDPCH))⟩
-- 0111100001100000010: sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × unitInterval))) := ⟨fact4SLTVADRDF32, factO7OIOGVXGYTU, fact6JNYXKP25ASB, factNMK3D3XBEWXX, factH5C4IEDZXUDK, factZWBJMRCFA7WX, factX3ZTFAHVKEJ6, factZ4HRBOQLQFSR, factL7LLBXJGT2Q3, fact4QTDJU623OFB, factH22H5IUBKULX, factISGF6JAKSI4N, fact2TYAE4UUDJVQ, factDEQPC7R54VDZ, factUW7SACVFLTXW, factYHJWG5X3G6F5, factXTIXOJVWHXRK, factB2BERGXPY5G2, factL2ZC7B5O5XHO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.EuclSphere 2 × unitInterval) = (fun i ↦ (132638 : Nat).testBit i.val) :=
  Core.mk_realises 132638 (dec_false fact4SLTVADRDF32) (dec_true factO7OIOGVXGYTU) (dec_true fact6JNYXKP25ASB) (dec_true factNMK3D3XBEWXX) (dec_true factH5C4IEDZXUDK) (dec_false factZWBJMRCFA7WX) (dec_false factX3ZTFAHVKEJ6) (dec_false factZ4HRBOQLQFSR) (dec_false factL7LLBXJGT2Q3) (dec_true fact4QTDJU623OFB) (dec_true factH22H5IUBKULX) (dec_false factISGF6JAKSI4N) (dec_false fact2TYAE4UUDJVQ) (dec_false factDEQPC7R54VDZ) (dec_false factUW7SACVFLTXW) (dec_false factYHJWG5X3G6F5) (dec_false factXTIXOJVWHXRK) (dec_true factB2BERGXPY5G2) (dec_false factL2ZC7B5O5XHO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (132638 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × unitInterval), inferInstance, ⟨factIMKTSMZ6MVKB, factQK35NPILZQ6D, factNXV3E5PDMYIH⟩, realises42⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factIMKTSMZ6MVKB), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factQK35NPILZQ6D), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factNXV3E5PDMYIH)⟩, Core.mk_realises 132638 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact4SLTVADRDF32)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factO7OIOGVXGYTU)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6JNYXKP25ASB)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factNMK3D3XBEWXX)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factH5C4IEDZXUDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factZWBJMRCFA7WX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factX3ZTFAHVKEJ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factZ4HRBOQLQFSR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factL7LLBXJGT2Q3)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr fact4QTDJU623OFB)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factH22H5IUBKULX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factISGF6JAKSI4N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact2TYAE4UUDJVQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factDEQPC7R54VDZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factUW7SACVFLTXW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factYHJWG5X3G6F5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factXTIXOJVWHXRK)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factB2BERGXPY5G2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factL2ZC7B5O5XHO))⟩
-- 0010000000010000000: circle-cross-real-projective-plane-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(ContractibleSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP)) := ⟨fact7SCSQDXRNXYS, factLFAPC3Z7EG7Q, factM4PL2OONWUUU, factEV56VK6HXDN3, factPXCSR3VBHHVN, factAM2ANDUKQPIY, factXH64BVCQPHXZ, factHIFJL427CPEQ, factMG7XBI7BG5R7, factITSN3DMIZQ2X, factMM4K6MJSKYWX, factDA4ERIWFSSAO, fact5UKNC2KWWQPO, factYW62J7HKH42T, factIKG5X5N7GGPH, fact6TN6B6QJFXRS, factCYN23ZC5KNDB, factU2ICO2TXALYC, factLLG53FCCAD43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (TopologyByExample.Wild.PTubeP) = (fun i ↦ (2052 : Nat).testBit i.val) :=
  Core.mk_realises 2052 (dec_false fact7SCSQDXRNXYS) (dec_false factLFAPC3Z7EG7Q) (dec_true factM4PL2OONWUUU) (dec_false factEV56VK6HXDN3) (dec_false factPXCSR3VBHHVN) (dec_false factAM2ANDUKQPIY) (dec_false factXH64BVCQPHXZ) (dec_false factHIFJL427CPEQ) (dec_false factMG7XBI7BG5R7) (dec_false factITSN3DMIZQ2X) (dec_false factMM4K6MJSKYWX) (dec_true factDA4ERIWFSSAO) (dec_false fact5UKNC2KWWQPO) (dec_false factYW62J7HKH42T) (dec_false factIKG5X5N7GGPH) (dec_false fact6TN6B6QJFXRS) (dec_false factCYN23ZC5KNDB) (dec_false factU2ICO2TXALYC) (dec_false factLLG53FCCAD43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2052 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTubeP), inferInstance, ⟨factU4QUJVH3WQE6, factYOZJ4DK4NCC3, factH3SS2VGNTB6K⟩, realises58⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTubeP)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTubeP), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factU4QUJVH3WQE6), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factYOZJ4DK4NCC3), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factH3SS2VGNTB6K)⟩, Core.mk_realises 2052 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact7SCSQDXRNXYS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factLFAPC3Z7EG7Q)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factM4PL2OONWUUU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factEV56VK6HXDN3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factPXCSR3VBHHVN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factAM2ANDUKQPIY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factXH64BVCQPHXZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factHIFJL427CPEQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factMG7XBI7BG5R7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factITSN3DMIZQ2X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factMM4K6MJSKYWX)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factDA4ERIWFSSAO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact5UKNC2KWWQPO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factYW62J7HKH42T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factIKG5X5N7GGPH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact6TN6B6QJFXRS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factCYN23ZC5KNDB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factU2ICO2TXALYC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factLLG53FCCAD43))⟩
-- 0011000000010001010: sphere-cross-rp3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness74 : (¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(Subsingleton (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace))) := ⟨factKLRUNLNGGVYT, fact65ZIWCJ6NWWT, factUGTJJLKTCV3L, factFFV7O7ZAIN2L, fact6CQ2XURQEDPR, fact2X3L32GOR4J7, factVCFI4UMLYIMF, factNJF5O6SAIELI, factMXVPB4T6RUZ7, factWFMU3HESA2VZ, factOZY5DNZIX7YU, factKIKLMCUTVZN6, factWOMLK27PLXYG, factGPUFDVXAHQ7E, factOTQ6GI57US4Q, factTQHBO2KGD6HI, factU7YEYXUENBM4, factECSIJ7HVHXZL, factGR7NPOJQO46L⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises74 : Core.studyRow (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) = (fun i ↦ (165900 : Nat).testBit i.val) :=
  Core.mk_realises 165900 (dec_false factKLRUNLNGGVYT) (dec_false fact65ZIWCJ6NWWT) (dec_true factUGTJJLKTCV3L) (dec_true factFFV7O7ZAIN2L) (dec_false fact6CQ2XURQEDPR) (dec_false fact2X3L32GOR4J7) (dec_false factVCFI4UMLYIMF) (dec_false factNJF5O6SAIELI) (dec_false factMXVPB4T6RUZ7) (dec_false factWFMU3HESA2VZ) (dec_false factOZY5DNZIX7YU) (dec_true factKIKLMCUTVZN6) (dec_false factWOMLK27PLXYG) (dec_false factGPUFDVXAHQ7E) (dec_false factOTQ6GI57US4Q) (dec_true factTQHBO2KGD6HI) (dec_false factU7YEYXUENBM4) (dec_true factECSIJ7HVHXZL) (dec_false factGR7NPOJQO46L)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow74 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (165900 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ⟨factXTJWVEWBIYOH, factUFTBRT2JNMHS, factFUY73F3DRWEC⟩, realises74⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factXTJWVEWBIYOH), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factUFTBRT2JNMHS), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factFUY73F3DRWEC)⟩, Core.mk_realises 165900 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factKLRUNLNGGVYT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact65ZIWCJ6NWWT)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factUGTJJLKTCV3L)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factFFV7O7ZAIN2L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact6CQ2XURQEDPR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact2X3L32GOR4J7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factVCFI4UMLYIMF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factNJF5O6SAIELI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factMXVPB4T6RUZ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factWFMU3HESA2VZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factOZY5DNZIX7YU)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factKIKLMCUTVZN6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factWOMLK27PLXYG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factGPUFDVXAHQ7E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factOTQ6GI57US4Q)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factTQHBO2KGD6HI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factU7YEYXUENBM4)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factECSIJ7HVHXZL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factGR7NPOJQO46L))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
