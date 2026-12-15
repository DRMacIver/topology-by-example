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
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev spHNT2E72UNVDQ := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval
private noncomputable abbrev spZ6C4ZKFQUA4C := (Circle × TopologyByExample.EuclSphere 2) × unitInterval
private theorem factXABSNSHUOLIE : ¬(ContractibleSpace (Circle × unitInterval)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (unitInterval)))
private theorem factEYE4VTQGBBSV : ¬(SimplyConnectedSpace (Circle × unitInterval)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h8 : Nonempty unitInterval := inferInstance
  exact h8
private theorem factQ6HM44QUIDAY : TopologyByExample.AbelianFundamentalGroupSpace (Circle × unitInterval) :=
  have _h7 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h9 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factYLJMLOZTVLK4 Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (unitInterval)))
private theorem factFFZZFR6D2EUS : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × unitInterval)) :=
  have _h12 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h13 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (unitInterval)))
private theorem factMDOCXHK3ADEY : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × unitInterval) :=
  have _h16 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h17 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factUPOOCH7WGC35 Shared00.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (unitInterval)))
private theorem factVGMYZNKCV7NU : TopologyByExample.AsphericalSpace (Circle × unitInterval) :=
  have _h20 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h21 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factSKJGDFVVHLU5 Shared00.factVTRKYSP53DJD («conditional_rule.product-aspherical» (X := (Circle)) (Y := (unitInterval)))
private theorem factSK6SHEYUL22T : TopologyByExample.AdmitsHSpaceStructure (Circle × unitInterval) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factXZ64NSC37FKI Shared00.factVBLXYDUTCYOT («conditional_rule.product-h-space» (X := (Circle)) (Y := (unitInterval)))
private theorem factQKTCXUGFCQI2 : ¬(TopologyByExample.AcyclicSpace (Circle × unitInterval)) :=
  have _h26 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h27 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact3CRPV7TX6EO2 («conditional_rule.product-acyclic-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factVYHWNAKJNA7Q : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × unitInterval)) :=
  have _h30 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h31 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factOAZU5XEXLICI : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × unitInterval)) :=
  have _h34 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h35 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factKQARQHPBZ6FR : TopologyByExample.TorsionFreeHomologySpace (Circle × unitInterval) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared00.factKUOPZWI4E7GA Shared00.factUEK2IZJ7HCXW («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem factPH2UJ6K7HV3H : TopologyByExample.EulerCharacteristicZeroSpace (Circle × unitInterval) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared00.factKUOPZWI4E7GA Shared00.factZBOTCV46LJ37 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem factT4YOMQGEXAWJ : ¬(TopologyByExample.FixedPointProperty (Circle × unitInterval)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (unitInterval)))
private theorem factVHBR5MCFZ5AJ : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h45 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
private theorem fact7I7MMLOQ4WMT : ¬(Subsingleton (Circle × unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ factVHBR5MCFZ5AJ (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Circle × unitInterval)))
private theorem factCGNHSP4ATBH2 : ¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_dimAtMostOne
private theorem factDLRY25YRGWL5 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem factZRUOTPVXFVGF : ¬(TopologyByExample.BihomogeneousSpace (Circle × unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factDLRY25YRGWL5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle × unitInterval)))
private theorem factZT3V626TFATM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval)) :=
  propLogicHSOW4744KAQM _ _ factZRUOTPVXFVGF (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle × unitInterval)))
private theorem factZ5YGNU5PGL6X : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
private theorem factK6OV4BCKQJHV : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h53 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h54 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
private theorem factTNS5ZTH2M4CT : TopologyByExample.CWComplexSpace (Circle × unitInterval) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBWDBZK2R3JOV Shared00.fact6JIIX4VPO64F Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (unitInterval)))
private theorem factPBVHPKIU4UIR : PreconnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factFAFCU67425EM : CompactSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (unitInterval)))
private theorem factHRLNIZBBVDOX : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.first
private theorem factNVMCOOCBJV46 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogicHSOW4744KAQM _ _ factHRLNIZBBVDOX (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact3YZMDKMGKE5Z : ¬(ContractibleSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogicBTI3WTX5LYSO _ _ factNVMCOOCBJV46 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact67IKQGZOVYAY : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.nonabelian
private theorem factDRPSMJE5CTAQ : ¬(SimplyConnectedSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogicBTI3WTX5LYSO _ _ fact67IKQGZOVYAY (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem factTC6MCEIGF5H4 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.torsionFree
private theorem factX6XKZSVWSR3L : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTC6MCEIGF5H4 fact67IKQGZOVYAY (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem factO7RMVJ4OSN2F : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.aspherical
private theorem factALQSE7DRUKS5 : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.cw
private theorem factBHENZR6UQ3WP : PreconnectedSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.connected
private theorem factWE2JFATLGWRT : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphStick.Cylinder :=
  propLogicIRMZMUXRMMDI _ _ _ factALQSE7DRUKS5 factBHENZR6UQ3WP (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem factCVYZT6S3N65R : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Cylinder) :=
  propLogic7P4VMALEVM6E _ _ _ factWE2JFATLGWRT fact67IKQGZOVYAY (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem factJ5LXBXEF3ZCY : CompactSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.compact
private theorem factNIDJBZ6D4PLR : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.noFpp
private theorem factDVEJQBPKNEAK : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Cylinder) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factALQSE7DRUKS5 factJ5LXBXEF3ZCY factNIDJBZ6D4PLR (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem factADGKPOKK6LRG : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.homology
private theorem factUBPAPOPXWH4A : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.euler
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionSR6VYF5DJXI3 : Nonempty TopologyByExample.GraphStick.Cylinder := by
  have h77 : Nonempty TopologyByExample.GraphStick.Cylinder := inferInstance
  exact h77
private theorem factFKYR576IJNHB : ¬(Subsingleton TopologyByExample.GraphStick.Cylinder) :=
  have _h78 : Nonempty TopologyByExample.GraphStick.Cylinder := conditionSR6VYF5DJXI3
  propLogicBTI3WTX5LYSO _ _ factNIDJBZ6D4PLR (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem fact4C7QRR5I4UKJ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.dimension
private theorem fact3PD4OIRUXPIG : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Cylinder) := TopologyByExample.GraphStick.Cylinder.nonhomogeneous
private theorem factGRU7AA4PCBQ6 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Cylinder) :=
  propLogicBTI3WTX5LYSO _ _ fact67IKQGZOVYAY (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Cylinder)))
private theorem factJ6K2ENYZ6UDF : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.finitelyManyOrbits
private theorem factRN2LR32YWK4E : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Cylinder := TopologyByExample.GraphStick.Cylinder.hfpp
private theorem factS4UMDRXV6AXK : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.euler
private theorem fact2PXE2EDGJ5D6 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTorus) :=
  propLogicMWKKQGY7A2YT _ _ factS4UMDRXV6AXK (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTorus)))
private theorem factS4SMIF5NFRS4 : ¬(ContractibleSpace TopologyByExample.Wild.WTorus) :=
  propLogicHSOW4744KAQM _ _ fact2PXE2EDGJ5D6 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTorus)))
private theorem factK5Z26WOQETTK : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTorus) := TopologyByExample.Wild.WTorus.finite
private theorem factCDSU5RWRMTBJ : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTorus) :=
  propLogicBTI3WTX5LYSO _ _ factK5Z26WOQETTK (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact2FZ6EFTRZQBL : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.cw
private theorem fact4Y5K3XJFVHWQ : PreconnectedSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.connected
private theorem fact5UBBSUQ23FJD : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTorus :=
  propLogicIRMZMUXRMMDI _ _ _ fact2FZ6EFTRZQBL fact4Y5K3XJFVHWQ (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTorus)))
private theorem factVEKQC37S6H5N : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.hspace
private theorem factRXJT4K2YKEUF : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTorus :=
  propLogicZ5QG5UVBVFQI _ _ _ fact5UBBSUQ23FJD factVEKQC37S6H5N (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTorus)))
private theorem factGJIJNAEBAS7A : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.torsion
private theorem factJHOF3AIENWCD : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.asph
private theorem fact6CMPO6BBZXX3 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTorus) :=
  propLogicHSOW4744KAQM _ _ fact2PXE2EDGJ5D6 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTorus)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUQ3GWFAMZULY : Nonempty TopologyByExample.Wild.WTorus := by
  have h95 : Nonempty TopologyByExample.Wild.WTorus := inferInstance
  exact h95
private theorem factREF4MUFGUAK7 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTorus) :=
  have _h96 : Nonempty TopologyByExample.Wild.WTorus := conditionUQ3GWFAMZULY
  propLogicMRIYWJYDYRXC _ _ _ _ fact5UBBSUQ23FJD factRXJT4K2YKEUF factCDSU5RWRMTBJ (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.WTorus)))
private theorem factLBCLNOPPSEH5 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.hom
private theorem fact3UEJJ4COHP7Z : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTorus) := TopologyByExample.Wild.WTorus.fpp
private theorem factA7PSRNQYVF5M : ¬(Subsingleton TopologyByExample.Wild.WTorus) :=
  have _h99 : Nonempty TopologyByExample.Wild.WTorus := conditionUQ3GWFAMZULY
  propLogicBTI3WTX5LYSO _ _ fact3UEJJ4COHP7Z (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTorus)))
private theorem factIY2SFYJFIBT3 : CompactSpace TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.compact
private theorem factXF4AUQESJXE3 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTorus) := TopologyByExample.Wild.WTorus.orbits
private theorem factHFQENS2EA3W2 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTorus) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ fact2FZ6EFTRZQBL factIY2SFYJFIBT3 factXF4AUQESJXE3 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact5XVQUJARQVJ7 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTorus) :=
  propLogicBTI3WTX5LYSO _ _ factXF4AUQESJXE3 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact3O3MERPGM2DO : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTorus := TopologyByExample.Wild.WTorus.hfpp
private theorem fact2H7QM7ZDMSLF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTorus) :=
  propLogicPO62FX7M2V75 _ _ _ fact3O3MERPGM2DO factA7PSRNQYVF5M (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTorus)))
private theorem fact7ICYZMOG2IAN : ¬(ContractibleSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factIS3GICQICHXK : ¬(ContractibleSpace (spZ6C4ZKFQUA4C)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact7ICYZMOG2IAN («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factCYVBDRQPGC6U : ¬(SimplyConnectedSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factQKJMTGMQUHC7 : ¬(SimplyConnectedSpace (spZ6C4ZKFQUA4C)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCYVBDRQPGC6U («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h118 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h118
private theorem factU3NG2CZBGJEY : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2) :=
  have _h117 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h119 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicDQ53D6FEWALC _ _ _ Shared00.factYLJMLOZTVLK4 Shared00.factXXIHMHEQH7LN («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIS7BAQOQCMQV : Nonempty (Circle × TopologyByExample.EuclSphere 2) := by
  have h122 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h122
  have h123 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h123
  have h121 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := inferInstance
  exact h121
private theorem fact5KZPE2XC7DFR : TopologyByExample.AbelianFundamentalGroupSpace (spZ6C4ZKFQUA4C) :=
  have _h124 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h125 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factU3NG2CZBGJEY Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factARRKSWO5OP3V : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h129 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h130 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact4J45D5CS5BC3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spZ6C4ZKFQUA4C)) :=
  have _h132 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h133 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factARRKSWO5OP3V («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factCMACJOLYFMKU : TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.EuclSphere 2) :=
  have _h137 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h138 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicDQ53D6FEWALC _ _ _ Shared00.factUPOOCH7WGC35 Shared00.factEZ4JDBSYYZBE («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factZD6OHTGH47DH : TopologyByExample.TorsionFreeFundamentalGroupSpace (spZ6C4ZKFQUA4C) :=
  have _h140 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h141 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factCMACJOLYFMKU Shared00.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factBXCSRMRZ6GSB : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h145 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h146 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicOANGXDX5MQHV _ _ _ Shared00.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factQBIFVGNWCFM7 : ¬(TopologyByExample.AsphericalSpace (spZ6C4ZKFQUA4C)) :=
  have _h148 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h149 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factBXCSRMRZ6GSB («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factODCHR5XYT7OJ : ¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCFDUC3ALQPYG : ¬(TopologyByExample.AdmitsHSpaceStructure (spZ6C4ZKFQUA4C)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factODCHR5XYT7OJ («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact53PFREEVYKND : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h157 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h158 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact3CRPV7TX6EO2 («conditional_rule.product-acyclic-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factCKCFR243RY5S : ¬(TopologyByExample.AcyclicSpace (spZ6C4ZKFQUA4C)) :=
  have _h160 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h161 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact53PFREEVYKND («conditional_rule.product-acyclic-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factPL6X6S77VN4Q : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h165 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h166 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factZQ333LTU4VFJ : ¬(TopologyByExample.RationallyAcyclicSpace (spZ6C4ZKFQUA4C)) :=
  have _h168 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h169 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factPL6X6S77VN4Q («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factUGMMGBQD2JSP : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h173 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h174 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factMSDNFZ2AXL24 : ¬(TopologyByExample.TrivialFirstHomologySpace (spZ6C4ZKFQUA4C)) :=
  have _h176 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h177 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factUGMMGBQD2JSP («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factAMSSUAZOVNVE : TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.EuclSphere 2) := TopologyByExample.CircleSphereStick.torsionFreeProduct
private theorem factF22NEDWQRT6N : TopologyByExample.TorsionFreeHomologySpace (spZ6C4ZKFQUA4C) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared00.factKUOPZWI4E7GA factAMSSUAZOVNVE («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factIJPYHLDU4L3D : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.EuclSphere 2) := TopologyByExample.CircleSphereStick.eulerProduct
private theorem factI2YHLSEWHLCG : TopologyByExample.EulerCharacteristicZeroSpace (spZ6C4ZKFQUA4C) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared00.factKUOPZWI4E7GA factIJPYHLDU4L3D («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact5RJVU77PUF6Y : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.EuclSphere 2)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factGSM7GRY2MTOH : ¬(TopologyByExample.FixedPointProperty (spZ6C4ZKFQUA4C)) :=
  propLogicNACS6WE5I6RT _ _ _ fact5RJVU77PUF6Y («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factR4CRAGUGGJC6 : ¬(DiscreteTopology (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h190 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicAHLBXSEGHYIE _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact4OU3E6HUZQ24 : ¬(DiscreteTopology (spZ6C4ZKFQUA4C)) :=
  have _h192 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ factR4CRAGUGGJC6 («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact42IPUHLG2NZJ : ¬(Subsingleton (spZ6C4ZKFQUA4C)) :=
  propLogicBTI3WTX5LYSO _ _ fact4OU3E6HUZQ24 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spZ6C4ZKFQUA4C)))
private theorem factZFZDASNXEAZS : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h197 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h198 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factIDIYT3MT3A3B («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact2HQXJMLUQF5X : ¬(TopologyByExample.DimAtMostOneSpace (spZ6C4ZKFQUA4C)) :=
  have _h200 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h201 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factZFZDASNXEAZS («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem fact2UBMDIXWSHX3 : ¬(TopologyByExample.HomogeneousSpace (spZ6C4ZKFQUA4C)) := TopologyByExample.Cylinders.sphereCircle
private theorem factL4P5PSUS2SXN : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZ6C4ZKFQUA4C)) :=
  propLogicHSOW4744KAQM _ _ factCFDUC3ALQPYG (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spZ6C4ZKFQUA4C)))
private theorem factIOEAE7EKUNVP : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factMPOZHKJOSQ6I Shared00.fact25C676OUATZB (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factYK3JT7Z4BCGS : TopologyByExample.FinitelyManyOrbitsSpace (spZ6C4ZKFQUA4C) :=
  propLogicNA4FZDH3CX7X _ _ _ factIOEAE7EKUNVP Shared00.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factSISXLLDA6MEW : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.EuclSphere 2)) :=
  have _h211 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h212 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factWY4PUNWYYCMO : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spZ6C4ZKFQUA4C)) :=
  have _h214 : Nonempty (Circle × TopologyByExample.EuclSphere 2) := conditionIS7BAQOQCMQV
  have _h215 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factSISXLLDA6MEW («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factTHILGOQUXWGO : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBWDBZK2R3JOV Shared00.factUT65C33GL4JN Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem fact5JSOOZYTX73V : LocallyCompactSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factK6TBV6VPJPSI Shared00.factKE45BRK2RDVH (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factYPJC4L2YIQNK : TopologyByExample.CWComplexSpace (spZ6C4ZKFQUA4C) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ factTHILGOQUXWGO Shared00.fact6JIIX4VPO64F fact5JSOOZYTX73V («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factIFT6THZPNUML : PreconnectedSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factTFDWUWKYC2IF (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factOM6MCTDX6K7K : PreconnectedSpace (spZ6C4ZKFQUA4C) :=
  propLogicNA4FZDH3CX7X _ _ _ factIFT6THZPNUML Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factCR3DHJQJOB4X : CompactSpace (Circle × TopologyByExample.EuclSphere 2) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
private theorem factBVGVEFHBTOOD : CompactSpace (spZ6C4ZKFQUA4C) :=
  propLogicNA4FZDH3CX7X _ _ _ factCR3DHJQJOB4X Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.EuclSphere 2)) (Y := (unitInterval)))
private theorem factLAW7PMSUOADG : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.first
private theorem factOVSNT5PB7RXB : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PLoops) :=
  propLogicHSOW4744KAQM _ _ factLAW7PMSUOADG (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PLoops)))
private theorem factPQ2DQUE7GTN3 : ¬(ContractibleSpace TopologyByExample.Wild.PLoops) :=
  propLogicBTI3WTX5LYSO _ _ factOVSNT5PB7RXB (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.PLoops)))
private theorem factRUYNN7KIATMR : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.abelian
private theorem fact7PYXHNNQ2ALF : ¬(SimplyConnectedSpace TopologyByExample.Wild.PLoops) :=
  propLogicBTI3WTX5LYSO _ _ factRUYNN7KIATMR (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact4IGKZUKY3P46 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.torsion
private theorem fact63G754MKNGGB : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PLoops) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact4IGKZUKY3P46 factRUYNN7KIATMR (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem factYSC5VQEBMZDM : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.asph
private theorem factER52OMN7MXJN : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.cw
private theorem factSVJHUTN5DUEM : PreconnectedSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.connected
private theorem factCYFMZTCMRDGR : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PLoops :=
  propLogicIRMZMUXRMMDI _ _ _ factER52OMN7MXJN factSVJHUTN5DUEM (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PLoops)))
private theorem factEPUZAKQOPVQH : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PLoops) :=
  propLogic7P4VMALEVM6E _ _ _ factCYFMZTCMRDGR factRUYNN7KIATMR (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem factLYQAOKRGVBE4 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.euler
private theorem factX3OIOTIWABKR : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PLoops) :=
  propLogicMWKKQGY7A2YT _ _ factLYQAOKRGVBE4 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact3CPYZAXDVPVO : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.hom
private theorem factLD4NGDKWEK5D : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.hfpp
private theorem factYJW33456XKJL : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PLoops) :=
  propLogicHSOW4744KAQM _ _ factLD4NGDKWEK5D (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PLoops)))
private theorem factXNTSKGSYUAQF : ¬(Subsingleton TopologyByExample.Wild.PLoops) :=
  propLogicBTI3WTX5LYSO _ _ factRUYNN7KIATMR (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact7TOC3DDDSJCK : CompactSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.compact
private theorem factYQBUJV7OJIXD : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.orbits
private theorem factUTJB2P7ZRYUP : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PLoops) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factER52OMN7MXJN fact7TOC3DDDSJCK factYQBUJV7OJIXD (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PLoops)))
private theorem factGVJ44CZBMEU2 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PLoops) :=
  propLogicBTI3WTX5LYSO _ _ factYQBUJV7OJIXD (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PLoops)))
private theorem factJGDGQKCXNKIZ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PLoops) :=
  propLogicBTI3WTX5LYSO _ _ factRUYNN7KIATMR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem factGJH7CBGXL3FZ : ¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factS2F45YDFKYY2 («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factWFGWOHRNATVI : ¬(ContractibleSpace (spHNT2E72UNVDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGJH7CBGXL3FZ («conditional_rule.product-contractible» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact4Z7F3DKU5I44 : ¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factGH7UYNZHV7WM («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factBBVKR2EWJT7R : ¬(SimplyConnectedSpace (spHNT2E72UNVDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact4Z7F3DKU5I44 («conditional_rule.product-simply-connected» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h266 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h266
private theorem fact4VWYVGXS3NY2 : TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  have _h265 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h267 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicDQ53D6FEWALC _ _ _ Shared00.factXXIHMHEQH7LN Shared00.factTKSFZRHWMDMD («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWQYLUWPK35CF : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := by
  have h270 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h270
  have h271 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  let : Nonempty TopologyByExample.RealProjectivePlane := h271
  have h269 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := inferInstance
  exact h269
private theorem factEYA3LAN2IM7C : TopologyByExample.AbelianFundamentalGroupSpace (spHNT2E72UNVDQ) :=
  have _h272 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h273 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ fact4VWYVGXS3NY2 Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factPPELUNDKFDJI : TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  have _h277 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h278 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJLU365SRD6YD Shared00.fact2L4PAIR5T4GS («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact6UPPU7KQJNYL : TopologyByExample.FiniteFundamentalGroupSpace (spHNT2E72UNVDQ) :=
  have _h280 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h281 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factPPELUNDKFDJI Shared00.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factMR3JV6MUPJO4 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h285 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h286 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared00.factY6QL6AWZJUFR («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factGGNJVWCAHEKY : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spHNT2E72UNVDQ)) :=
  have _h288 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h289 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factMR3JV6MUPJO4 («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact5GLFCXCE4DCZ : ¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h293 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h294 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared00.factKYXLUS2GD654 («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factOXIKWRPMEYNB : ¬(TopologyByExample.AsphericalSpace (spHNT2E72UNVDQ)) :=
  have _h296 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h297 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ fact5GLFCXCE4DCZ («conditional_rule.product-aspherical» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact2ON3WI3ASGJJ : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factIJPOXKRQSJOQ («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factUMMXOWK5SOC4 : ¬(TopologyByExample.AdmitsHSpaceStructure (spHNT2E72UNVDQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact2ON3WI3ASGJJ («conditional_rule.product-h-space» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factDJIQLBFSAMGC : ¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h305 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h306 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factFZYFOWPQ7DDV («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factZOYGCE762Q2T : ¬(TopologyByExample.AcyclicSpace (spHNT2E72UNVDQ)) :=
  have _h308 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h309 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factDJIQLBFSAMGC («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact26TV2CRYGA5F : ¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h313 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h314 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factUR6AA6RAUZ4R («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factRMWLODXCHTC7 : ¬(TopologyByExample.RationallyAcyclicSpace (spHNT2E72UNVDQ)) :=
  have _h316 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h317 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact26TV2CRYGA5F («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factAIX6E2YDOCZH : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h321 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h322 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factORJ3H5IDQFCY («conditional_rule.product-trivial-first-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact3HFX44HP3FR6 : ¬(TopologyByExample.TrivialFirstHomologySpace (spHNT2E72UNVDQ)) :=
  have _h324 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h325 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factAIX6E2YDOCZH («conditional_rule.product-trivial-first-homology-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factSNVZN3YSRZFQ : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h329 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h330 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factAKMD2UT3IPZ6 («conditional_rule.product-torsion-free-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factYQ5MQWKXG3LL : ¬(TopologyByExample.TorsionFreeHomologySpace (spHNT2E72UNVDQ)) :=
  have _h332 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h333 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factSNVZN3YSRZFQ («conditional_rule.product-torsion-free-homology-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factGBUPCCSIJC4P : ¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) := TopologyByExample.SphereManifolds.RealProjectivePlane.eulerProduct
private theorem factMOIZYHO2IBUE : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spHNT2E72UNVDQ)) :=
  propLogicZGOUBNFD4GNO _ _ _ _ _ Shared00.factKUOPZWI4E7GA factGBUPCCSIJC4P («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factYZYDBVCU3BX6 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factE3CHKBTIUWY6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKK3YB752YANX : ¬(TopologyByExample.FixedPointProperty (spHNT2E72UNVDQ)) :=
  propLogicNACS6WE5I6RT _ _ _ factYZYDBVCU3BX6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factCO7VP7ULVYKF : ¬(DiscreteTopology (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h344 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicAHLBXSEGHYIE _ _ Shared00.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact7APP5JBYXFJV : ¬(DiscreteTopology (spHNT2E72UNVDQ)) :=
  have _h346 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ factCO7VP7ULVYKF («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factNCNUY4UUERCO : ¬(Subsingleton (spHNT2E72UNVDQ)) :=
  propLogicBTI3WTX5LYSO _ _ fact7APP5JBYXFJV (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spHNT2E72UNVDQ)))
private theorem factVENEX7MGYIFJ : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h351 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h352 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factNGJEC4ITQDTL («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factL73KYUNIAUJS : ¬(TopologyByExample.DimAtMostOneSpace (spHNT2E72UNVDQ)) :=
  have _h354 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h355 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factVENEX7MGYIFJ («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factVRKRQ2Q3YPTY : ¬(TopologyByExample.HomogeneousSpace (spHNT2E72UNVDQ)) := TopologyByExample.SphereManifolds.RealProjectivePlane.cylinder
private theorem factAPUON5XASILR : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spHNT2E72UNVDQ)) :=
  propLogicHSOW4744KAQM _ _ factUMMXOWK5SOC4 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spHNT2E72UNVDQ)))
private theorem factOUNKJMJB3JZV : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact25C676OUATZB Shared00.factSQI22LHU7FOE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factN7HJ7JYPNGCI : TopologyByExample.FinitelyManyOrbitsSpace (spHNT2E72UNVDQ) :=
  propLogicNA4FZDH3CX7X _ _ _ factOUNKJMJB3JZV Shared00.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factTDYEIH77BVAF : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) :=
  have _h365 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h366 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factMXY3KDMXVJ5J («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factM7PBX5KFAMTW : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spHNT2E72UNVDQ)) :=
  have _h368 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) := conditionWQYLUWPK35CF
  have _h369 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factTDYEIH77BVAF («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factL2HLAXHWAZ7I : TopologyByExample.CWComplexSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogicKYDVF47OZCWH _ _ _ _ _ Shared00.factUT65C33GL4JN Shared00.factB2Y7EOFMGUHM Shared00.fact4NW5TMX3M7MA («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factW7P7JK364M4A : LocallyCompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factKE45BRK2RDVH Shared00.fact4NW5TMX3M7MA (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factKFUFAVJFSL4C : TopologyByExample.CWComplexSpace (spHNT2E72UNVDQ) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ factL2HLAXHWAZ7I Shared00.fact6JIIX4VPO64F factW7P7JK364M4A («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factOIL3V7BUH3KS : PreconnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factTFDWUWKYC2IF Shared00.factT6AZR2K6TSDG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact7YVVTN3CMETU : PreconnectedSpace (spHNT2E72UNVDQ) :=
  propLogicNA4FZDH3CX7X _ _ _ factOIL3V7BUH3KS Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factBR3PBAWH2HZP : CompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factLVLBALH3SVLA Shared00.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factQVGADSPBCNPZ : CompactSpace (spHNT2E72UNVDQ) :=
  propLogicNA4FZDH3CX7X _ _ _ factBR3PBAWH2HZP Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
-- 0010111000110000010: closed-annulus
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(ContractibleSpace (Circle × unitInterval))) ∧ (¬(SimplyConnectedSpace (Circle × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (Circle × unitInterval)) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × unitInterval))) ∧ (¬(Subsingleton (Circle × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval))) := ⟨factXABSNSHUOLIE, factEYE4VTQGBBSV, factQ6HM44QUIDAY, factFFZZFR6D2EUS, factMDOCXHK3ADEY, factVGMYZNKCV7NU, factSK6SHEYUL22T, factQKTCXUGFCQI2, factVYHWNAKJNA7Q, factOAZU5XEXLICI, factKQARQHPBZ6FR, factPH2UJ6K7HV3H, factT4YOMQGEXAWJ, fact7I7MMLOQ4WMT, factCGNHSP4ATBH2, factDLRY25YRGWL5, factZT3V626TFATM, factZ5YGNU5PGL6X, factK6OV4BCKQJHV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (Circle × unitInterval) = (fun i ↦ (134260 : Nat).testBit i.val) :=
  Core.mk_realises 134260 (dec_false factXABSNSHUOLIE) (dec_false factEYE4VTQGBBSV) (dec_true factQ6HM44QUIDAY) (dec_false factFFZZFR6D2EUS) (dec_true factMDOCXHK3ADEY) (dec_true factVGMYZNKCV7NU) (dec_true factSK6SHEYUL22T) (dec_false factQKTCXUGFCQI2) (dec_false factVYHWNAKJNA7Q) (dec_false factOAZU5XEXLICI) (dec_true factKQARQHPBZ6FR) (dec_true factPH2UJ6K7HV3H) (dec_false factT4YOMQGEXAWJ) (dec_false fact7I7MMLOQ4WMT) (dec_false factCGNHSP4ATBH2) (dec_false factDLRY25YRGWL5) (dec_false factZT3V626TFATM) (dec_true factZ5YGNU5PGL6X) (dec_false factK6OV4BCKQJHV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134260 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × unitInterval), inferInstance, ⟨factTNS5ZTH2M4CT, factPBVHPKIU4UIR, factFAFCU67425EM⟩, realises3⟩
  | let smallEquiv := (equivShrink.{0} (Circle × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factTNS5ZTH2M4CT), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factPBVHPKIU4UIR), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factFAFCU67425EM)⟩, Core.mk_realises 134260 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factXABSNSHUOLIE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factEYE4VTQGBBSV)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factQ6HM44QUIDAY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factFFZZFR6D2EUS)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factMDOCXHK3ADEY)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factVGMYZNKCV7NU)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factSK6SHEYUL22T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factQKTCXUGFCQI2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factVYHWNAKJNA7Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factOAZU5XEXLICI)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factKQARQHPBZ6FR)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factPH2UJ6K7HV3H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factT4YOMQGEXAWJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact7I7MMLOQ4WMT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factCGNHSP4ATBH2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factDLRY25YRGWL5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factZT3V626TFATM)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factZ5YGNU5PGL6X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factK6OV4BCKQJHV))⟩
-- 0000110000100000011: theta-cylinder-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(ContractibleSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Cylinder) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Cylinder) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Cylinder)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Cylinder) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Cylinder)) ∧ (¬(Subsingleton TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Cylinder)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Cylinder)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Cylinder) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Cylinder) := ⟨fact3YZMDKMGKE5Z, factDRPSMJE5CTAQ, fact67IKQGZOVYAY, factX6XKZSVWSR3L, factTC6MCEIGF5H4, factO7RMVJ4OSN2F, factCVYZT6S3N65R, factNVMCOOCBJV46, factDVEJQBPKNEAK, factHRLNIZBBVDOX, factADGKPOKK6LRG, factUBPAPOPXWH4A, factNIDJBZ6D4PLR, factFKYR576IJNHB, fact4C7QRR5I4UKJ, fact3PD4OIRUXPIG, factGRU7AA4PCBQ6, factJ6K2ENYZ6UDF, factRN2LR32YWK4E⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.GraphStick.Cylinder) = (fun i ↦ (394288 : Nat).testBit i.val) :=
  Core.mk_realises 394288 (dec_false fact3YZMDKMGKE5Z) (dec_false factDRPSMJE5CTAQ) (dec_false fact67IKQGZOVYAY) (dec_false factX6XKZSVWSR3L) (dec_true factTC6MCEIGF5H4) (dec_true factO7RMVJ4OSN2F) (dec_false factCVYZT6S3N65R) (dec_false factNVMCOOCBJV46) (dec_false factDVEJQBPKNEAK) (dec_false factHRLNIZBBVDOX) (dec_true factADGKPOKK6LRG) (dec_false factUBPAPOPXWH4A) (dec_false factNIDJBZ6D4PLR) (dec_false factFKYR576IJNHB) (dec_false fact4C7QRR5I4UKJ) (dec_false fact3PD4OIRUXPIG) (dec_false factGRU7AA4PCBQ6) (dec_true factJ6K2ENYZ6UDF) (dec_true factRN2LR32YWK4E)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (394288 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphStick.Cylinder), inferInstance, ⟨factALQSE7DRUKS5, factBHENZR6UQ3WP, factJ5LXBXEF3ZCY⟩, realises19⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphStick.Cylinder)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphStick.Cylinder), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factALQSE7DRUKS5), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factBHENZR6UQ3WP), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factJ5LXBXEF3ZCY)⟩, Core.mk_realises 394288 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact3YZMDKMGKE5Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factDRPSMJE5CTAQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact67IKQGZOVYAY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factX6XKZSVWSR3L)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factTC6MCEIGF5H4)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factO7RMVJ4OSN2F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factCVYZT6S3N65R)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factNVMCOOCBJV46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factDVEJQBPKNEAK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factHRLNIZBBVDOX)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factADGKPOKK6LRG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factUBPAPOPXWH4A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factNIDJBZ6D4PLR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factFKYR576IJNHB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact4C7QRR5I4UKJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact3PD4OIRUXPIG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factGRU7AA4PCBQ6)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factJ6K2ENYZ6UDF)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factRN2LR32YWK4E))⟩
-- 0010111000110000001: torus-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(ContractibleSpace TopologyByExample.Wild.WTorus)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTorus) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTorus) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTorus) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTorus) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTorus) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTorus) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTorus)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTorus)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTorus)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTorus) := ⟨factS4SMIF5NFRS4, factCDSU5RWRMTBJ, factRXJT4K2YKEUF, factK5Z26WOQETTK, factGJIJNAEBAS7A, factJHOF3AIENWCD, factVEKQC37S6H5N, fact6CMPO6BBZXX3, fact2PXE2EDGJ5D6, factREF4MUFGUAK7, factLBCLNOPPSEH5, factS4UMDRXV6AXK, fact3UEJJ4COHP7Z, factA7PSRNQYVF5M, factHFQENS2EA3W2, fact5XVQUJARQVJ7, fact2H7QM7ZDMSLF, factXF4AUQESJXE3, fact3O3MERPGM2DO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow (TopologyByExample.Wild.WTorus) = (fun i ↦ (265332 : Nat).testBit i.val) :=
  Core.mk_realises 265332 (dec_false factS4SMIF5NFRS4) (dec_false factCDSU5RWRMTBJ) (dec_true factRXJT4K2YKEUF) (dec_false factK5Z26WOQETTK) (dec_true factGJIJNAEBAS7A) (dec_true factJHOF3AIENWCD) (dec_true factVEKQC37S6H5N) (dec_false fact6CMPO6BBZXX3) (dec_false fact2PXE2EDGJ5D6) (dec_false factREF4MUFGUAK7) (dec_true factLBCLNOPPSEH5) (dec_true factS4UMDRXV6AXK) (dec_false fact3UEJJ4COHP7Z) (dec_false factA7PSRNQYVF5M) (dec_false factHFQENS2EA3W2) (dec_false fact5XVQUJARQVJ7) (dec_false fact2H7QM7ZDMSLF) (dec_false factXF4AUQESJXE3) (dec_true fact3O3MERPGM2DO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265332 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTorus), inferInstance, ⟨fact2FZ6EFTRZQBL, fact4Y5K3XJFVHWQ, factIY2SFYJFIBT3⟩, realises35⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTorus)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTorus), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact2FZ6EFTRZQBL), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact4Y5K3XJFVHWQ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factIY2SFYJFIBT3)⟩, Core.mk_realises 265332 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factS4SMIF5NFRS4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factCDSU5RWRMTBJ)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factRXJT4K2YKEUF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factK5Z26WOQETTK)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factGJIJNAEBAS7A)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factJHOF3AIENWCD)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factVEKQC37S6H5N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact6CMPO6BBZXX3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact2PXE2EDGJ5D6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factREF4MUFGUAK7)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factLBCLNOPPSEH5)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factS4UMDRXV6AXK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact3UEJJ4COHP7Z)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factA7PSRNQYVF5M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factHFQENS2EA3W2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact5XVQUJARQVJ7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact2H7QM7ZDMSLF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factXF4AUQESJXE3)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact3O3MERPGM2DO))⟩
-- 0010100000110000010: circle-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(ContractibleSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.EuclSphere 2) × unitInterval))) := ⟨factIS3GICQICHXK, factQKJMTGMQUHC7, fact5KZPE2XC7DFR, fact4J45D5CS5BC3, factZD6OHTGH47DH, factQBIFVGNWCFM7, factCFDUC3ALQPYG, factCKCFR243RY5S, factZQ333LTU4VFJ, factMSDNFZ2AXL24, factF22NEDWQRT6N, factI2YHLSEWHLCG, factGSM7GRY2MTOH, fact42IPUHLG2NZJ, fact2HQXJMLUQF5X, fact2UBMDIXWSHX3, factL4P5PSUS2SXN, factYK3JT7Z4BCGS, factWY4PUNWYYCMO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((Circle × TopologyByExample.EuclSphere 2) × unitInterval) = (fun i ↦ (134164 : Nat).testBit i.val) :=
  Core.mk_realises 134164 (dec_false factIS3GICQICHXK) (dec_false factQKJMTGMQUHC7) (dec_true fact5KZPE2XC7DFR) (dec_false fact4J45D5CS5BC3) (dec_true factZD6OHTGH47DH) (dec_false factQBIFVGNWCFM7) (dec_false factCFDUC3ALQPYG) (dec_false factCKCFR243RY5S) (dec_false factZQ333LTU4VFJ) (dec_false factMSDNFZ2AXL24) (dec_true factF22NEDWQRT6N) (dec_true factI2YHLSEWHLCG) (dec_false factGSM7GRY2MTOH) (dec_false fact42IPUHLG2NZJ) (dec_false fact2HQXJMLUQF5X) (dec_false fact2UBMDIXWSHX3) (dec_false factL4P5PSUS2SXN) (dec_true factYK3JT7Z4BCGS) (dec_false factWY4PUNWYYCMO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134164 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ⟨factYPJC4L2YIQNK, factOM6MCTDX6K7K, factBVGVEFHBTOOD⟩, realises51⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.EuclSphere 2) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factYPJC4L2YIQNK), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factOM6MCTDX6K7K), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factBVGVEFHBTOOD)⟩, Core.mk_realises 134164 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factIS3GICQICHXK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factQKJMTGMQUHC7)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5KZPE2XC7DFR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact4J45D5CS5BC3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factZD6OHTGH47DH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factQBIFVGNWCFM7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factCFDUC3ALQPYG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factCKCFR243RY5S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factZQ333LTU4VFJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factMSDNFZ2AXL24)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factF22NEDWQRT6N)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factI2YHLSEWHLCG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factGSM7GRY2MTOH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact42IPUHLG2NZJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact2HQXJMLUQF5X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact2UBMDIXWSHX3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factL4P5PSUS2SXN)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factYK3JT7Z4BCGS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factWY4PUNWYYCMO))⟩
-- 0000110000110000000: circle-cross-tailed-figure-eight-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(ContractibleSpace TopologyByExample.Wild.PLoops)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PLoops)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PLoops) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.PLoops) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PLoops)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PLoops) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PLoops) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PLoops)) ∧ (¬(Subsingleton TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PLoops)) := ⟨factPQ2DQUE7GTN3, fact7PYXHNNQ2ALF, factRUYNN7KIATMR, fact63G754MKNGGB, fact4IGKZUKY3P46, factYSC5VQEBMZDM, factEPUZAKQOPVQH, factOVSNT5PB7RXB, factX3OIOTIWABKR, factLAW7PMSUOADG, fact3CPYZAXDVPVO, factLYQAOKRGVBE4, factYJW33456XKJL, factXNTSKGSYUAQF, factUTJB2P7ZRYUP, factGVJ44CZBMEU2, factJGDGQKCXNKIZ, factYQBUJV7OJIXD, factLD4NGDKWEK5D⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow (TopologyByExample.Wild.PLoops) = (fun i ↦ (3120 : Nat).testBit i.val) :=
  Core.mk_realises 3120 (dec_false factPQ2DQUE7GTN3) (dec_false fact7PYXHNNQ2ALF) (dec_false factRUYNN7KIATMR) (dec_false fact63G754MKNGGB) (dec_true fact4IGKZUKY3P46) (dec_true factYSC5VQEBMZDM) (dec_false factEPUZAKQOPVQH) (dec_false factOVSNT5PB7RXB) (dec_false factX3OIOTIWABKR) (dec_false factLAW7PMSUOADG) (dec_true fact3CPYZAXDVPVO) (dec_true factLYQAOKRGVBE4) (dec_false factYJW33456XKJL) (dec_false factXNTSKGSYUAQF) (dec_false factUTJB2P7ZRYUP) (dec_false factGVJ44CZBMEU2) (dec_false factJGDGQKCXNKIZ) (dec_false factYQBUJV7OJIXD) (dec_false factLD4NGDKWEK5D)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3120 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PLoops), inferInstance, ⟨factER52OMN7MXJN, factSVJHUTN5DUEM, fact7TOC3DDDSJCK⟩, realises67⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PLoops)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PLoops), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factER52OMN7MXJN), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factSVJHUTN5DUEM), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact7TOC3DDDSJCK)⟩, Core.mk_realises 3120 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factPQ2DQUE7GTN3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact7PYXHNNQ2ALF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factRUYNN7KIATMR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact63G754MKNGGB)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4IGKZUKY3P46)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factYSC5VQEBMZDM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factEPUZAKQOPVQH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factOVSNT5PB7RXB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factX3OIOTIWABKR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factLAW7PMSUOADG)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact3CPYZAXDVPVO)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factLYQAOKRGVBE4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factYJW33456XKJL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factXNTSKGSYUAQF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factUTJB2P7ZRYUP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factGVJ44CZBMEU2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factJGDGQKCXNKIZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factYQBUJV7OJIXD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factLD4NGDKWEK5D))⟩
-- 0011000000000000010: sphere-cross-rp2-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(ContractibleSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval))) := ⟨factWFGWOHRNATVI, factBBVKR2EWJT7R, factEYA3LAN2IM7C, fact6UPPU7KQJNYL, factGGNJVWCAHEKY, factOXIKWRPMEYNB, factUMMXOWK5SOC4, factZOYGCE762Q2T, factRMWLODXCHTC7, fact3HFX44HP3FR6, factYQ5MQWKXG3LL, factMOIZYHO2IBUE, factKK3YB752YANX, factNCNUY4UUERCO, factL73KYUNIAUJS, factVRKRQ2Q3YPTY, factAPUON5XASILR, factN7HJ7JYPNGCI, factM7PBX5KFAMTW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval) = (fun i ↦ (131084 : Nat).testBit i.val) :=
  Core.mk_realises 131084 (dec_false factWFGWOHRNATVI) (dec_false factBBVKR2EWJT7R) (dec_true factEYA3LAN2IM7C) (dec_true fact6UPPU7KQJNYL) (dec_false factGGNJVWCAHEKY) (dec_false factOXIKWRPMEYNB) (dec_false factUMMXOWK5SOC4) (dec_false factZOYGCE762Q2T) (dec_false factRMWLODXCHTC7) (dec_false fact3HFX44HP3FR6) (dec_false factYQ5MQWKXG3LL) (dec_false factMOIZYHO2IBUE) (dec_false factKK3YB752YANX) (dec_false factNCNUY4UUERCO) (dec_false factL73KYUNIAUJS) (dec_false factVRKRQ2Q3YPTY) (dec_false factAPUON5XASILR) (dec_true factN7HJ7JYPNGCI) (dec_false factM7PBX5KFAMTW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (131084 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ⟨factKFUFAVJFSL4C, fact7YVVTN3CMETU, factQVGADSPBCNPZ⟩, realises83⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factKFUFAVJFSL4C), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact7YVVTN3CMETU), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factQVGADSPBCNPZ)⟩, Core.mk_realises 131084 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factWFGWOHRNATVI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factBBVKR2EWJT7R)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factEYA3LAN2IM7C)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6UPPU7KQJNYL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factGGNJVWCAHEKY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factOXIKWRPMEYNB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factUMMXOWK5SOC4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factZOYGCE762Q2T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factRMWLODXCHTC7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact3HFX44HP3FR6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factYQ5MQWKXG3LL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factMOIZYHO2IBUE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factKK3YB752YANX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factNCNUY4UUERCO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factL73KYUNIAUJS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factVRKRQ2Q3YPTY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factAPUON5XASILR)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factN7HJ7JYPNGCI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factM7PBX5KFAMTW))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
