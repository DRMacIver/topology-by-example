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
public import TopologyByExample.Spaces.CWCylinderExamples
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWThetaProductsCircle
import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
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
public import TopologyByExample.Spaces.RealProjectivePlane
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
import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev sp2WI2MIZR7BUF := (Circle × TopologyByExample.RealProjectivePlane) × unitInterval
private theorem fact4M6N4RZNTSIE : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_trivialFirstHomologySpace
private theorem factU77IEQWAN42M : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Tadpole) :=
  propLogicHSOW4744KAQM _ _ fact4M6N4RZNTSIE (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Tadpole)))
private theorem factLVFHAS23JZYE : ¬(ContractibleSpace TopologyByExample.Tadpole) :=
  propLogicBTI3WTX5LYSO _ _ factU77IEQWAN42M (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Tadpole)))
private theorem factMAW5WEBI33VN : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_finiteFundamentalGroupSpace
private theorem factZSKG4FAYTI4R : ¬(SimplyConnectedSpace TopologyByExample.Tadpole) :=
  propLogicBTI3WTX5LYSO _ _ factMAW5WEBI33VN (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Tadpole)))
private theorem factCZBVTT4FCAXX : TopologyByExample.PathPreconnectedSpace TopologyByExample.Tadpole := inferInstance
private theorem factZD2UAEV7NHD6 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Tadpole := TopologyByExample.Tadpole.admitsHSpaceStructure
private theorem factOSJ6O6EASFQ4 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Tadpole :=
  propLogicZ5QG5UVBVFQI _ _ _ factCZBVTT4FCAXX factZD2UAEV7NHD6 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Tadpole)))
private theorem fact26GSKWLMJKBV : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.torsionFreeFundamentalGroupSpace
private theorem factYPALSRMQFV2K : TopologyByExample.AsphericalSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.asphericalSpace
private theorem factYG3UTM5LDUGN : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.eulerCharacteristicZeroSpace
private theorem factDM5MMXB5PZJM : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Tadpole) :=
  propLogicMWKKQGY7A2YT _ _ factYG3UTM5LDUGN (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Tadpole)))
private theorem factYVKZ7AI67KC6 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.torsionFreeHomologySpace
private theorem factAK4TKSVTQ5IH : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQKXJGIK4ED3I : Nonempty TopologyByExample.Tadpole := by
  have h12 : Nonempty TopologyByExample.Tadpole := inferInstance
  exact h12
private theorem factYAD2EUELBHTF : ¬(Subsingleton TopologyByExample.Tadpole) :=
  have _h13 : Nonempty TopologyByExample.Tadpole := conditionQKXJGIK4ED3I
  propLogicBTI3WTX5LYSO _ _ factAK4TKSVTQ5IH (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Tadpole)))
private theorem factLGO6JZGYGD36 : TopologyByExample.DimAtMostOneSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.dimAtMostOneSpace
private theorem factZZZZKENXF6TR : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Tadpole) := TopologyByExample.Tadpole.not_homogeneousSpace
private theorem factD7SBX4FR37IW : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Tadpole) :=
  propLogicHSOW4744KAQM _ _ factZZZZKENXF6TR (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Tadpole)))
private theorem factI6Z25EG7YJ2R : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Tadpole) :=
  propLogicHSOW4744KAQM _ _ factD7SBX4FR37IW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Tadpole)))
private theorem factENTE4LCTJNJD : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.finitelyManyOrbitsSpace
private theorem factG3VSWXCTGR32 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tadpole := TopologyByExample.Tadpole.homeomorphismFixedPointProperty
private theorem factRV3PKIVUN2WX : TopologyByExample.CWComplexSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.cwComplexSpace
private theorem factUR2P2K4E2PLJ : PreconnectedSpace TopologyByExample.Tadpole :=
  propLogicOVQ5B3QYRHE2 _ _ factCZBVTT4FCAXX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Tadpole)))
private theorem factZMCICSVPL72C : CompactSpace TopologyByExample.Tadpole := TopologyByExample.Tadpole.compactSpace
private theorem fact2MJKSW33ZJXM : TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_rationallyAcyclic
private theorem fact55OC7MZNQQF3 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectivePlane) :=
  propLogic27A7SAUGIGCQ _ _ fact2MJKSW33ZJXM (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factIVT7L2GBGHD6 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGK37OLYGYFC6 : Nonempty TopologyByExample.RealProjectivePlane := by
  have h24 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  exact h24
private theorem fact6I26TPD2O6XW : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h25 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicBTI3WTX5LYSO _ _ Shared00.factS2F45YDFKYY2 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factRUPGV5ZY7KHD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ Shared00.factIJPOXKRQSJOQ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factKEB4KX7PXFG6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factIVT7L2GBGHD6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
private theorem factY4BOPHGSWNPB : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.asph
private theorem factN7CEOCMWNYUA : ¬(ContractibleSpace TopologyByExample.Wild.WTube3) :=
  propLogicBTI3WTX5LYSO _ _ factY4BOPHGSWNPB (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.WTube3)))
private theorem factVYLU3IK4DCAV : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.finite
private theorem factMWS676C2OENJ : ¬(SimplyConnectedSpace TopologyByExample.Wild.WTube3) :=
  propLogicBTI3WTX5LYSO _ _ factVYLU3IK4DCAV (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WTube3)))
private theorem factPALHX7VHDFDR : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.cw
private theorem factECFGQJZA6ST6 : PreconnectedSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.connected
private theorem factQY7FHYUVWPXW : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WTube3 :=
  propLogicIRMZMUXRMMDI _ _ _ factPALHX7VHDFDR factECFGQJZA6ST6 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WTube3)))
private theorem factTLYURYUT64OB : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.hspace
private theorem factDRVMTB7I2SGV : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube3 :=
  propLogicZ5QG5UVBVFQI _ _ _ factQY7FHYUVWPXW factTLYURYUT64OB (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WTube3)))
private theorem factY6DNH3LRKZG6 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.torsion
private theorem factRTQ7JFIWYSUY : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.euler
private theorem factKF2UDRI5SING : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube3) :=
  propLogicMWKKQGY7A2YT _ _ factRTQ7JFIWYSUY (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WTube3)))
private theorem factASIOS4NGVJC7 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube3) :=
  propLogicHSOW4744KAQM _ _ factKF2UDRI5SING (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WTube3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCLUASNDAGBDZ : Nonempty TopologyByExample.Wild.WTube3 := by
  have h44 : Nonempty TopologyByExample.Wild.WTube3 := inferInstance
  exact h44
private theorem factRIIYYVNZBLTZ : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube3) :=
  have _h45 : Nonempty TopologyByExample.Wild.WTube3 := conditionCLUASNDAGBDZ
  propLogicMRIYWJYDYRXC _ _ _ _ factQY7FHYUVWPXW factDRVMTB7I2SGV factMWS676C2OENJ (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.WTube3)))
private theorem factJYIHB5SICCHK : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.hom
private theorem factSHP4IZGVES4T : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.fpp
private theorem factYHP6VI3HATTM : ¬(Subsingleton TopologyByExample.Wild.WTube3) :=
  have _h48 : Nonempty TopologyByExample.Wild.WTube3 := conditionCLUASNDAGBDZ
  propLogicBTI3WTX5LYSO _ _ factSHP4IZGVES4T (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WTube3)))
private theorem factDZ6QDOINC5SR : CompactSpace TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.compact
private theorem factYHRACXIQRZLJ : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube3) := TopologyByExample.Wild.WTube3.orbits
private theorem factFMVOVBHU5IBS : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube3) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factPALHX7VHDFDR factDZ6QDOINC5SR factYHRACXIQRZLJ (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube3)))
private theorem factSKGEYW6L5TQT : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube3) :=
  propLogicBTI3WTX5LYSO _ _ factYHRACXIQRZLJ (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WTube3)))
private theorem factLW27225Z3OV7 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube3 := TopologyByExample.Wild.WTube3.hfpp
private theorem factHH2L4MAEASES : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube3) :=
  propLogicPO62FX7M2V75 _ _ _ factLW27225Z3OV7 factYHP6VI3HATTM (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WTube3)))
private theorem fact22PH4BFVBGDK : ¬(ContractibleSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact5BF4YIWU5KYP («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact4LQAHJRDK5RR : ¬(ContractibleSpace (sp2WI2MIZR7BUF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact22PH4BFVBGDK («conditional_rule.product-contractible» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factQCBKADKSVAEO : ¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factXYNUR4UA6TM7 : ¬(SimplyConnectedSpace (sp2WI2MIZR7BUF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factQCBKADKSVAEO («conditional_rule.product-simply-connected» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h66 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h66
private theorem fact7WOLTUU6RZBX : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  have _h67 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h68 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicDQ53D6FEWALC _ _ _ Shared00.factYLJMLOZTVLK4 Shared00.factTKSFZRHWMDMD («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUW2MJPYS5X7T : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := by
  have h71 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h71
  have h72 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  let : Nonempty TopologyByExample.RealProjectivePlane := h72
  have h70 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := inferInstance
  exact h70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h74 : Nonempty unitInterval := inferInstance
  exact h74
private theorem factQC3A3DFAUCBF : TopologyByExample.AbelianFundamentalGroupSpace (sp2WI2MIZR7BUF) :=
  have _h73 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h75 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ fact7WOLTUU6RZBX Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factU6UBR3EIR6CE : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h79 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h80 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factNP6KM5IKJTLW : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp2WI2MIZR7BUF)) :=
  have _h82 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h83 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factU6UBR3EIR6CE («conditional_rule.product-finite-fundamental-group» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factJTB3QEYXK7QV : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h87 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h88 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared00.factY6QL6AWZJUFR («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact57ZB5PMK32TC : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (sp2WI2MIZR7BUF)) :=
  have _h90 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h91 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factJTB3QEYXK7QV («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factCWUOHQB2OG5T : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h95 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h96 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicOANGXDX5MQHV _ _ _ Shared00.factKYXLUS2GD654 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factYNFIOJ3RW3XE : ¬(TopologyByExample.AsphericalSpace (sp2WI2MIZR7BUF)) :=
  have _h98 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h99 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factCWUOHQB2OG5T («conditional_rule.product-aspherical» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factCVXKDIAMSLH3 : ¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factIJPOXKRQSJOQ («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factQCVMXAMLUTNX : ¬(TopologyByExample.AdmitsHSpaceStructure (sp2WI2MIZR7BUF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCVXKDIAMSLH3 («conditional_rule.product-h-space» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factZV4JGRM5TM5D : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h107 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h108 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact3CRPV7TX6EO2 («conditional_rule.product-acyclic-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factJPIZMQTLRLKF : ¬(TopologyByExample.AcyclicSpace (sp2WI2MIZR7BUF)) :=
  have _h110 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h111 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factZV4JGRM5TM5D («conditional_rule.product-acyclic-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact5AEEOJYPQSCB : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h115 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h116 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factQQKGVP34JPFB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factTACGA2FZVJRP : ¬(TopologyByExample.RationallyAcyclicSpace (sp2WI2MIZR7BUF)) :=
  have _h118 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h119 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact5AEEOJYPQSCB («conditional_rule.product-rationally-acyclic-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact22YFXH762PRU : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h123 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h124 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factN2AQWP7CSV57 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp2WI2MIZR7BUF)) :=
  have _h126 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h127 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ fact22YFXH762PRU («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factQ4V5IN5JXGNS : ¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h131 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h132 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factAKMD2UT3IPZ6 («conditional_rule.product-torsion-free-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPQIZYPOUDVLV : ¬(TopologyByExample.TorsionFreeHomologySpace (sp2WI2MIZR7BUF)) :=
  have _h134 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h135 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factQ4V5IN5JXGNS («conditional_rule.product-torsion-free-homology-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factLFA46ILMTVDT : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectivePlane) := TopologyByExample.CircleRP2Stick.eulerProduct
private theorem factOR6WZPT3BYMW : TopologyByExample.EulerCharacteristicZeroSpace (sp2WI2MIZR7BUF) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared00.factKUOPZWI4E7GA factLFA46ILMTVDT («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact47FZTQYEL5JS : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectivePlane)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factE4DOACDUCVXJ : ¬(TopologyByExample.FixedPointProperty (sp2WI2MIZR7BUF)) :=
  propLogicNACS6WE5I6RT _ _ _ fact47FZTQYEL5JS («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact4APUXTG6RVQF : ¬(DiscreteTopology (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h146 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicAHLBXSEGHYIE _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factPQEFD7BEI4X3 : ¬(DiscreteTopology (sp2WI2MIZR7BUF)) :=
  have _h148 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ fact4APUXTG6RVQF («conditional_rule.product-discrete-first-factor» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factM4V5TLIXS3C7 : ¬(Subsingleton (sp2WI2MIZR7BUF)) :=
  propLogicBTI3WTX5LYSO _ _ factPQEFD7BEI4X3 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (sp2WI2MIZR7BUF)))
private theorem factR7G4RFWZZTQE : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h153 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h154 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factNGJEC4ITQDTL («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factR4TS54K3XZGP : ¬(TopologyByExample.DimAtMostOneSpace (sp2WI2MIZR7BUF)) :=
  have _h156 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h157 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factR7G4RFWZZTQE («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact6HWZRSDT3VFS : ¬(TopologyByExample.HomogeneousSpace (sp2WI2MIZR7BUF)) := TopologyByExample.Cylinders.realProjectivePlaneCircle
private theorem factNU4VLZ26EHI3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2WI2MIZR7BUF)) :=
  propLogicHSOW4744KAQM _ _ factQCVMXAMLUTNX (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp2WI2MIZR7BUF)))
private theorem factSH7RXXNLWLRX : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factMPOZHKJOSQ6I Shared00.factSQI22LHU7FOE (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factEPTI3WQCMPNJ : TopologyByExample.FinitelyManyOrbitsSpace (sp2WI2MIZR7BUF) :=
  propLogicNA4FZDH3CX7X _ _ _ factSH7RXXNLWLRX Shared00.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factMQJKVIBTDPCH : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectivePlane)) :=
  have _h167 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h168 : Nonempty TopologyByExample.RealProjectivePlane := conditionGK37OLYGYFC6
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factXMYPRHLQZSGJ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2WI2MIZR7BUF)) :=
  have _h170 : Nonempty (Circle × TopologyByExample.RealProjectivePlane) := conditionUW2MJPYS5X7T
  have _h171 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factMQJKVIBTDPCH («conditional_rule.product-hfpp-reflects» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factS327QQYVQBMP : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBWDBZK2R3JOV Shared00.factB2Y7EOFMGUHM Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factIFDUOCCSJ7GF : LocallyCompactSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factK6TBV6VPJPSI Shared00.fact4NW5TMX3M7MA (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factOJIPLZDVA7RO : TopologyByExample.CWComplexSpace (sp2WI2MIZR7BUF) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ factS327QQYVQBMP Shared00.fact6JIIX4VPO64F factIFDUOCCSJ7GF («conditional_rule.product-cw-complex-locally-compact» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem fact6JPYU6WKHLPI : PreconnectedSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factT6AZR2K6TSDG (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem fact3XQBR576PUM5 : PreconnectedSpace (sp2WI2MIZR7BUF) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6JPYU6WKHLPI Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factCEBKHQ4GTK4U : CompactSpace (Circle × TopologyByExample.RealProjectivePlane) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectivePlane)))
private theorem factYBWVJIGZZK6H : CompactSpace (sp2WI2MIZR7BUF) :=
  propLogicNA4FZDH3CX7X _ _ _ factCEBKHQ4GTK4U Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle × TopologyByExample.RealProjectivePlane)) (Y := (unitInterval)))
private theorem factIENHDRRIC2YK : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SuspendedPlane) := TopologyByExample.SuspendedPlane.torsion
private theorem factIWU6OT2RN2PP : ¬(TopologyByExample.AcyclicSpace TopologyByExample.SuspendedPlane) :=
  propLogicHSOW4744KAQM _ _ factIENHDRRIC2YK (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact5AQESYL6WKGV : ¬(ContractibleSpace TopologyByExample.SuspendedPlane) :=
  propLogicBTI3WTX5LYSO _ _ factIWU6OT2RN2PP (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact7QYE6TECJYKC : SimplyConnectedSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.simply
private theorem fact5RJ55L7KAR22 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
  propLogicOVQ5B3QYRHE2 _ _ fact7QYE6TECJYKC (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact67MDPLRQ43F5 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
  propLogicOVQ5B3QYRHE2 _ _ fact7QYE6TECJYKC (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact5IHKM7O4CEIE : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
  propLogic2ONNXVYZFURY _ _ fact7QYE6TECJYKC (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.SuspendedPlane)))
private theorem factOIR4OYX6K6PY : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SuspendedPlane) :=
  propLogic7P4VMALEVM6E _ _ _ fact7QYE6TECJYKC factIWU6OT2RN2PP (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-acyclic» (X := (TopologyByExample.SuspendedPlane)))
private theorem fact3ZBKKYNENJMQ : TopologyByExample.CWComplexSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.cwComplexSpace
private theorem fact4WP54WQ6LMWL : CompactSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.compact
private theorem factTWXHJJRI6K2K : TopologyByExample.RationallyAcyclicSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.rational
private theorem fact5YCEEJY536NV : PreconnectedSpace TopologyByExample.SuspendedPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factTWXHJJRI6K2K (fun _ ↦ «conditional_rule.rationally-acyclic-implies-connected» (X := (TopologyByExample.SuspendedPlane)))
private theorem factQGUDKVDLQW6X : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SuspendedPlane) :=
  propLogic27A7SAUGIGCQ _ _ factTWXHJJRI6K2K (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.SuspendedPlane)))
private theorem factPAXG5EMY3ECY : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SuspendedPlane) :=
  propLogicYRLMSYXUPGTC _ _ _ _ _ _ fact3ZBKKYNENJMQ fact4WP54WQ6LMWL fact5YCEEJY536NV fact5AQESYL6WKGV factQGUDKVDLQW6X (fun _ _ _ _ h5 ↦ «conditional_rule.cw-compact-connected-h-space-not-contractible-implies-euler-zero» (X := (TopologyByExample.SuspendedPlane)) (h5 := h5))
private theorem factFI6UD7KPUUBA : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SuspendedPlane :=
  propLogic2ONNXVYZFURY _ _ fact7QYE6TECJYKC (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem factLNYGSDSEL7VN : TopologyByExample.FixedPointProperty TopologyByExample.SuspendedPlane :=
  propLogicHKH22KNUGCMR _ _ _ _ fact3ZBKKYNENJMQ fact4WP54WQ6LMWL factTWXHJJRI6K2K (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.SuspendedPlane)))
private theorem factWKZ6NNJGF4VV : ¬(Subsingleton TopologyByExample.SuspendedPlane) :=
  propLogicHSOW4744KAQM _ _ factIENHDRRIC2YK (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem factYOZXRZTDH6NB : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SuspendedPlane) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ fact3ZBKKYNENJMQ fact4WP54WQ6LMWL factIENHDRRIC2YK (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.SuspendedPlane)))
private theorem factLLGT5QZS7LVU : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SuspendedPlane) := TopologyByExample.SuspendedPlane.nonhomogeneous
private theorem factZQAH5ZLFGITL : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.SuspendedPlane) :=
  propLogicHSOW4744KAQM _ _ factLLGT5QZS7LVU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.SuspendedPlane)))
private theorem factVP7RAE4VCUGI : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SuspendedPlane) :=
  propLogicHSOW4744KAQM _ _ factZQAH5ZLFGITL (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.SuspendedPlane)))
private theorem factDCF6CNEY4P6J : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SuspendedPlane := TopologyByExample.SuspendedPlane.orbits
private theorem fact6XV2F755Y5SW : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SuspendedPlane :=
  propLogic2ONNXVYZFURY _ _ factLNYGSDSEL7VN (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.SuspendedPlane)))
private theorem factP64OZQVQC47G : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSuspendedPlane) := TopologyByExample.Wild.WSuspendedPlane.torsion
private theorem factBMMMBT5RDIJH : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicHSOW4744KAQM _ _ factP64OZQVQC47G (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact4PLKW5556GZJ : ¬(ContractibleSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicBTI3WTX5LYSO _ _ factBMMMBT5RDIJH (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factJ5NALUFY7FGU : SimplyConnectedSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.simply
private theorem factOFUKTG4CL3UT : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factJ5NALUFY7FGU (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factWADHUPUUAHJM : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factJ5NALUFY7FGU (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factRV4QRDD3RLND : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic2ONNXVYZFURY _ _ factJ5NALUFY7FGU (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factK4RDUF7QEPZ6 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic7P4VMALEVM6E _ _ _ factJ5NALUFY7FGU factBMMMBT5RDIJH (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-acyclic» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factMMFPIH7XYOZD : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.cw
private theorem fact2VQR3K6BL7CU : CompactSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.compact
private theorem factA47WZJ3P3HNO : TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSuspendedPlane := TopologyByExample.Wild.WSuspendedPlane.rational
private theorem factVQC3JZOU2VQH : PreconnectedSpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factA47WZJ3P3HNO (fun _ ↦ «conditional_rule.rationally-acyclic-implies-connected» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factW4C6AWVFDD5C : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogic27A7SAUGIGCQ _ _ factA47WZJ3P3HNO (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factNW7Y3GZZLQKN : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicYRLMSYXUPGTC _ _ _ _ _ _ factMMFPIH7XYOZD fact2VQR3K6BL7CU factVQC3JZOU2VQH fact4PLKW5556GZJ factW4C6AWVFDD5C (fun _ _ _ _ h5 ↦ «conditional_rule.cw-compact-connected-h-space-not-contractible-implies-euler-zero» (X := (TopologyByExample.Wild.WSuspendedPlane)) (h5 := h5))
private theorem factEQURVUNW5OYA : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSuspendedPlane :=
  propLogic2ONNXVYZFURY _ _ factJ5NALUFY7FGU (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factQFRVNNTMFJLW : TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSuspendedPlane :=
  propLogicHKH22KNUGCMR _ _ _ _ factMMFPIH7XYOZD fact2VQR3K6BL7CU factA47WZJ3P3HNO (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact7FA5WTPKDVSH : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSuspendedPlane) := TopologyByExample.Wild.WSuspendedPlane.orbits
private theorem fact4GT7FQR23NCX : ¬(Subsingleton TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicBTI3WTX5LYSO _ _ fact7FA5WTPKDVSH (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem fact2DQUTDF7WBPU : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factMMFPIH7XYOZD fact2VQR3K6BL7CU fact7FA5WTPKDVSH (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factGQOMIBIYBACZ : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicBTI3WTX5LYSO _ _ fact7FA5WTPKDVSH (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factX7U4HHHCXUP4 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSuspendedPlane) :=
  propLogicPO62FX7M2V75 _ _ _ factQFRVNNTMFJLW fact4GT7FQR23NCX (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (TopologyByExample.Wild.WSuspendedPlane)))
private theorem factT2CTRZEB2YH3 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSuspendedPlane :=
  propLogic2ONNXVYZFURY _ _ factQFRVNNTMFJLW (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.WSuspendedPlane)))
-- 0010111000110010011: tadpole
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (¬(ContractibleSpace TopologyByExample.Tadpole)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Tadpole)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Tadpole)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Tadpole) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Tadpole) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Tadpole)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Tadpole)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Tadpole)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Tadpole) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Tadpole)) ∧ (¬(Subsingleton TopologyByExample.Tadpole)) ∧ (TopologyByExample.DimAtMostOneSpace TopologyByExample.Tadpole) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Tadpole)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Tadpole)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Tadpole) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tadpole) := ⟨factLVFHAS23JZYE, factZSKG4FAYTI4R, factOSJ6O6EASFQ4, factMAW5WEBI33VN, fact26GSKWLMJKBV, factYPALSRMQFV2K, factZD2UAEV7NHD6, factU77IEQWAN42M, factDM5MMXB5PZJM, fact4M6N4RZNTSIE, factYVKZ7AI67KC6, factYG3UTM5LDUGN, factAK4TKSVTQ5IH, factYAD2EUELBHTF, factLGO6JZGYGD36, factZZZZKENXF6TR, factI6Z25EG7YJ2R, factENTE4LCTJNJD, factG3VSWXCTGR32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow (TopologyByExample.Tadpole) = (fun i ↦ (412788 : Nat).testBit i.val) :=
  Core.mk_realises 412788 (dec_false factLVFHAS23JZYE) (dec_false factZSKG4FAYTI4R) (dec_true factOSJ6O6EASFQ4) (dec_false factMAW5WEBI33VN) (dec_true fact26GSKWLMJKBV) (dec_true factYPALSRMQFV2K) (dec_true factZD2UAEV7NHD6) (dec_false factU77IEQWAN42M) (dec_false factDM5MMXB5PZJM) (dec_false fact4M6N4RZNTSIE) (dec_true factYVKZ7AI67KC6) (dec_true factYG3UTM5LDUGN) (dec_false factAK4TKSVTQ5IH) (dec_false factYAD2EUELBHTF) (dec_true factLGO6JZGYGD36) (dec_false factZZZZKENXF6TR) (dec_false factI6Z25EG7YJ2R) (dec_true factENTE4LCTJNJD) (dec_true factG3VSWXCTGR32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (412788 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Tadpole), inferInstance, ⟨factRV3PKIVUN2WX, factUR2P2K4E2PLJ, factZMCICSVPL72C⟩, realises6⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Tadpole)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Tadpole), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factRV3PKIVUN2WX), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factUR2P2K4E2PLJ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factZMCICSVPL72C)⟩, Core.mk_realises 412788 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factLVFHAS23JZYE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factZSKG4FAYTI4R)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factOSJ6O6EASFQ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMAW5WEBI33VN)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact26GSKWLMJKBV)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factYPALSRMQFV2K)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factZD2UAEV7NHD6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factU77IEQWAN42M)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factDM5MMXB5PZJM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact4M6N4RZNTSIE)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factYVKZ7AI67KC6)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factYG3UTM5LDUGN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factAK4TKSVTQ5IH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factYAD2EUELBHTF)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr factLGO6JZGYGD36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factZZZZKENXF6TR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factI6Z25EG7YJ2R)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factENTE4LCTJNJD)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factG3VSWXCTGR32))⟩
-- 0011000010001001011: real-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(ContractibleSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(SimplyConnectedSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane) ∧ (¬(Subsingleton TopologyByExample.RealProjectivePlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectivePlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane) := ⟨Shared00.factS2F45YDFKYY2, Shared00.factGH7UYNZHV7WM, Shared00.factTKSFZRHWMDMD, Shared00.fact2L4PAIR5T4GS, Shared00.factY6QL6AWZJUFR, Shared00.factKYXLUS2GD654, Shared00.factIJPOXKRQSJOQ, Shared00.factFZYFOWPQ7DDV, fact2MJKSW33ZJXM, Shared00.factORJ3H5IDQFCY, Shared00.factAKMD2UT3IPZ6, fact55OC7MZNQQF3, factIVT7L2GBGHD6, fact6I26TPD2O6XW, Shared00.factNGJEC4ITQDTL, Shared00.factGZQINBWKNT5U, factRUPGV5ZY7KHD, Shared00.factSQI22LHU7FOE, factKEB4KX7PXFG6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (TopologyByExample.RealProjectivePlane) = (fun i ↦ (430348 : Nat).testBit i.val) :=
  Core.mk_realises 430348 (dec_false Shared00.factS2F45YDFKYY2) (dec_false Shared00.factGH7UYNZHV7WM) (dec_true Shared00.factTKSFZRHWMDMD) (dec_true Shared00.fact2L4PAIR5T4GS) (dec_false Shared00.factY6QL6AWZJUFR) (dec_false Shared00.factKYXLUS2GD654) (dec_false Shared00.factIJPOXKRQSJOQ) (dec_false Shared00.factFZYFOWPQ7DDV) (dec_true fact2MJKSW33ZJXM) (dec_false Shared00.factORJ3H5IDQFCY) (dec_false Shared00.factAKMD2UT3IPZ6) (dec_false fact55OC7MZNQQF3) (dec_true factIVT7L2GBGHD6) (dec_false fact6I26TPD2O6XW) (dec_false Shared00.factNGJEC4ITQDTL) (dec_true Shared00.factGZQINBWKNT5U) (dec_false factRUPGV5ZY7KHD) (dec_true Shared00.factSQI22LHU7FOE) (dec_true factKEB4KX7PXFG6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (430348 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.RealProjectivePlane), inferInstance, ⟨Shared00.factB2Y7EOFMGUHM, Shared00.factT6AZR2K6TSDG, Shared00.factWCEZ64E6GAFB⟩, realises22⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.RealProjectivePlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.RealProjectivePlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factB2Y7EOFMGUHM), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factT6AZR2K6TSDG), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factWCEZ64E6GAFB)⟩, Core.mk_realises 430348 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr Shared00.factS2F45YDFKYY2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr Shared00.factGH7UYNZHV7WM)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.factTKSFZRHWMDMD)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared00.fact2L4PAIR5T4GS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factY6QL6AWZJUFR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr Shared00.factKYXLUS2GD654)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr Shared00.factIJPOXKRQSJOQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factFZYFOWPQ7DDV)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr fact2MJKSW33ZJXM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.factORJ3H5IDQFCY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr Shared00.factAKMD2UT3IPZ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr fact55OC7MZNQQF3)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factIVT7L2GBGHD6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact6I26TPD2O6XW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr Shared00.factNGJEC4ITQDTL)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr Shared00.factGZQINBWKNT5U)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factRUPGV5ZY7KHD)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factSQI22LHU7FOE)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factKEB4KX7PXFG6))⟩
-- 0010101000110000001: circle-cross-three-sphere-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness38 : (¬(ContractibleSpace TopologyByExample.Wild.WTube3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTube3) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTube3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTube3)) ∧ (¬(Subsingleton TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WTube3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTube3)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTube3) := ⟨factN7CEOCMWNYUA, factMWS676C2OENJ, factDRVMTB7I2SGV, factVYLU3IK4DCAV, factY6DNH3LRKZG6, factY4BOPHGSWNPB, factTLYURYUT64OB, factASIOS4NGVJC7, factKF2UDRI5SING, factRIIYYVNZBLTZ, factJYIHB5SICCHK, factRTQ7JFIWYSUY, factSHP4IZGVES4T, factYHP6VI3HATTM, factFMVOVBHU5IBS, factSKGEYW6L5TQT, factHH2L4MAEASES, factYHRACXIQRZLJ, factLW27225Z3OV7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises38 : Core.studyRow (TopologyByExample.Wild.WTube3) = (fun i ↦ (265300 : Nat).testBit i.val) :=
  Core.mk_realises 265300 (dec_false factN7CEOCMWNYUA) (dec_false factMWS676C2OENJ) (dec_true factDRVMTB7I2SGV) (dec_false factVYLU3IK4DCAV) (dec_true factY6DNH3LRKZG6) (dec_false factY4BOPHGSWNPB) (dec_true factTLYURYUT64OB) (dec_false factASIOS4NGVJC7) (dec_false factKF2UDRI5SING) (dec_false factRIIYYVNZBLTZ) (dec_true factJYIHB5SICCHK) (dec_true factRTQ7JFIWYSUY) (dec_false factSHP4IZGVES4T) (dec_false factYHP6VI3HATTM) (dec_false factFMVOVBHU5IBS) (dec_false factSKGEYW6L5TQT) (dec_false factHH2L4MAEASES) (dec_false factYHRACXIQRZLJ) (dec_true factLW27225Z3OV7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow38 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265300 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WTube3), inferInstance, ⟨factPALHX7VHDFDR, factECFGQJZA6ST6, factDZ6QDOINC5SR⟩, realises38⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WTube3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WTube3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factPALHX7VHDFDR), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factECFGQJZA6ST6), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factDZ6QDOINC5SR)⟩, Core.mk_realises 265300 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factN7CEOCMWNYUA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factMWS676C2OENJ)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factDRVMTB7I2SGV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factVYLU3IK4DCAV)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factY6DNH3LRKZG6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factY4BOPHGSWNPB)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factTLYURYUT64OB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factASIOS4NGVJC7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factKF2UDRI5SING)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factRIIYYVNZBLTZ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factJYIHB5SICCHK)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factRTQ7JFIWYSUY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factSHP4IZGVES4T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factYHP6VI3HATTM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factFMVOVBHU5IBS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factSKGEYW6L5TQT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factHH2L4MAEASES)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factYHRACXIQRZLJ)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factLW27225Z3OV7))⟩
-- 0010000000010000010: circle-rp2-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (¬(ContractibleSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(Subsingleton ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval))) := ⟨fact4LQAHJRDK5RR, factXYNUR4UA6TM7, factQC3A3DFAUCBF, factNP6KM5IKJTLW, fact57ZB5PMK32TC, factYNFIOJ3RW3XE, factQCVMXAMLUTNX, factJPIZMQTLRLKF, factTACGA2FZVJRP, factN2AQWP7CSV57, factPQIZYPOUDVLV, factOR6WZPT3BYMW, factE4DOACDUCVXJ, factM4V5TLIXS3C7, factR4TS54K3XZGP, fact6HWZRSDT3VFS, factNU4VLZ26EHI3, factEPTI3WQCMPNJ, factXMYPRHLQZSGJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval) = (fun i ↦ (133124 : Nat).testBit i.val) :=
  Core.mk_realises 133124 (dec_false fact4LQAHJRDK5RR) (dec_false factXYNUR4UA6TM7) (dec_true factQC3A3DFAUCBF) (dec_false factNP6KM5IKJTLW) (dec_false fact57ZB5PMK32TC) (dec_false factYNFIOJ3RW3XE) (dec_false factQCVMXAMLUTNX) (dec_false factJPIZMQTLRLKF) (dec_false factTACGA2FZVJRP) (dec_false factN2AQWP7CSV57) (dec_false factPQIZYPOUDVLV) (dec_true factOR6WZPT3BYMW) (dec_false factE4DOACDUCVXJ) (dec_false factM4V5TLIXS3C7) (dec_false factR4TS54K3XZGP) (dec_false fact6HWZRSDT3VFS) (dec_false factNU4VLZ26EHI3) (dec_true factEPTI3WQCMPNJ) (dec_false factXMYPRHLQZSGJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133124 : Nat).testBit i.val) := by
  first
  | exact ⟨((Circle × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ⟨factOJIPLZDVA7RO, fact3XQBR576PUM5, factYBWVJIGZZK6H⟩, realises54⟩
  | let smallEquiv := (equivShrink.{0} ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((Circle × TopologyByExample.RealProjectivePlane) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factOJIPLZDVA7RO), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact3XQBR576PUM5), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factYBWVJIGZZK6H)⟩, Core.mk_realises 133124 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact4LQAHJRDK5RR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factXYNUR4UA6TM7)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factQC3A3DFAUCBF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factNP6KM5IKJTLW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact57ZB5PMK32TC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factYNFIOJ3RW3XE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factQCVMXAMLUTNX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factJPIZMQTLRLKF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factTACGA2FZVJRP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factN2AQWP7CSV57)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factPQIZYPOUDVLV)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factOR6WZPT3BYMW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factE4DOACDUCVXJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factM4V5TLIXS3C7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factR4TS54K3XZGP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact6HWZRSDT3VFS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factNU4VLZ26EHI3)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factEPTI3WQCMPNJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factXMYPRHLQZSGJ))⟩
-- 0111100011001000011: suspended-projective-plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (¬(ContractibleSpace TopologyByExample.SuspendedPlane)) ∧ (SimplyConnectedSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SuspendedPlane) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.SuspendedPlane)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.SuspendedPlane) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SuspendedPlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.SuspendedPlane) ∧ (¬(Subsingleton TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.SuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.SuspendedPlane)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SuspendedPlane) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SuspendedPlane) := ⟨fact5AQESYL6WKGV, fact7QYE6TECJYKC, fact5RJ55L7KAR22, fact67MDPLRQ43F5, fact5IHKM7O4CEIE, factOIR4OYX6K6PY, factPAXG5EMY3ECY, factIWU6OT2RN2PP, factTWXHJJRI6K2K, factFI6UD7KPUUBA, factIENHDRRIC2YK, factQGUDKVDLQW6X, factLNYGSDSEL7VN, factWKZ6NNJGF4VV, factYOZXRZTDH6NB, factLLGT5QZS7LVU, factVP7RAE4VCUGI, factDCF6CNEY4P6J, fact6XV2F755Y5SW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow (TopologyByExample.SuspendedPlane) = (fun i ↦ (398110 : Nat).testBit i.val) :=
  Core.mk_realises 398110 (dec_false fact5AQESYL6WKGV) (dec_true fact7QYE6TECJYKC) (dec_true fact5RJ55L7KAR22) (dec_true fact67MDPLRQ43F5) (dec_true fact5IHKM7O4CEIE) (dec_false factOIR4OYX6K6PY) (dec_false factPAXG5EMY3ECY) (dec_false factIWU6OT2RN2PP) (dec_true factTWXHJJRI6K2K) (dec_true factFI6UD7KPUUBA) (dec_false factIENHDRRIC2YK) (dec_false factQGUDKVDLQW6X) (dec_true factLNYGSDSEL7VN) (dec_false factWKZ6NNJGF4VV) (dec_false factYOZXRZTDH6NB) (dec_false factLLGT5QZS7LVU) (dec_false factVP7RAE4VCUGI) (dec_true factDCF6CNEY4P6J) (dec_true fact6XV2F755Y5SW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (398110 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.SuspendedPlane), inferInstance, ⟨fact3ZBKKYNENJMQ, fact5YCEEJY536NV, fact4WP54WQ6LMWL⟩, realises70⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.SuspendedPlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.SuspendedPlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact3ZBKKYNENJMQ), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact5YCEEJY536NV), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact4WP54WQ6LMWL)⟩, Core.mk_realises 398110 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact5AQESYL6WKGV)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr fact7QYE6TECJYKC)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5RJ55L7KAR22)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact67MDPLRQ43F5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5IHKM7O4CEIE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factOIR4OYX6K6PY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factPAXG5EMY3ECY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factIWU6OT2RN2PP)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factTWXHJJRI6K2K)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factFI6UD7KPUUBA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factIENHDRRIC2YK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factQGUDKVDLQW6X)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factLNYGSDSEL7VN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factWKZ6NNJGF4VV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factYOZXRZTDH6NB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factLLGT5QZS7LVU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factVP7RAE4VCUGI)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factDCF6CNEY4P6J)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact6XV2F755Y5SW))⟩
-- 0111100011001000001: suspended-projective-plane-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (¬(ContractibleSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (SimplyConnectedSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WSuspendedPlane) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WSuspendedPlane) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.Wild.WSuspendedPlane) ∧ (¬(Subsingleton TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WSuspendedPlane)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WSuspendedPlane)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WSuspendedPlane) := ⟨fact4PLKW5556GZJ, factJ5NALUFY7FGU, factOFUKTG4CL3UT, factWADHUPUUAHJM, factRV4QRDD3RLND, factK4RDUF7QEPZ6, factNW7Y3GZZLQKN, factBMMMBT5RDIJH, factA47WZJ3P3HNO, factEQURVUNW5OYA, factP64OZQVQC47G, factW4C6AWVFDD5C, factQFRVNNTMFJLW, fact4GT7FQR23NCX, fact2DQUTDF7WBPU, factGQOMIBIYBACZ, factX7U4HHHCXUP4, fact7FA5WTPKDVSH, factT2CTRZEB2YH3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (TopologyByExample.Wild.WSuspendedPlane) = (fun i ↦ (267038 : Nat).testBit i.val) :=
  Core.mk_realises 267038 (dec_false fact4PLKW5556GZJ) (dec_true factJ5NALUFY7FGU) (dec_true factOFUKTG4CL3UT) (dec_true factWADHUPUUAHJM) (dec_true factRV4QRDD3RLND) (dec_false factK4RDUF7QEPZ6) (dec_false factNW7Y3GZZLQKN) (dec_false factBMMMBT5RDIJH) (dec_true factA47WZJ3P3HNO) (dec_true factEQURVUNW5OYA) (dec_false factP64OZQVQC47G) (dec_false factW4C6AWVFDD5C) (dec_true factQFRVNNTMFJLW) (dec_false fact4GT7FQR23NCX) (dec_false fact2DQUTDF7WBPU) (dec_false factGQOMIBIYBACZ) (dec_false factX7U4HHHCXUP4) (dec_false fact7FA5WTPKDVSH) (dec_true factT2CTRZEB2YH3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (267038 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WSuspendedPlane), inferInstance, ⟨factMMFPIH7XYOZD, factVQC3JZOU2VQH, fact2VQR3K6BL7CU⟩, realises86⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WSuspendedPlane)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WSuspendedPlane), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factMMFPIH7XYOZD), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factVQC3JZOU2VQH), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact2VQR3K6BL7CU)⟩, Core.mk_realises 267038 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact4PLKW5556GZJ)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factJ5NALUFY7FGU)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factOFUKTG4CL3UT)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWADHUPUUAHJM)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factRV4QRDD3RLND)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factK4RDUF7QEPZ6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factNW7Y3GZZLQKN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factBMMMBT5RDIJH)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factA47WZJ3P3HNO)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factEQURVUNW5OYA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factP64OZQVQC47G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factW4C6AWVFDD5C)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factQFRVNNTMFJLW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact4GT7FQR23NCX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact2DQUTDF7WBPU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factGQOMIBIYBACZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factX7U4HHHCXUP4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact7FA5WTPKDVSH)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factT2CTRZEB2YH3))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
