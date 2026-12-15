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
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev spR26XUYZ4BDWY := TopologyByExample.ThreeSphere × unitInterval
private theorem factGERI6ESNYKZJ : ¬(ContractibleSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_contractible
private theorem factKAPQGZM2S5XB : SimplyConnectedSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_simplyConnected
private theorem factQJ3UHBBOIXOC : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphereStick :=
  propLogicOVQ5B3QYRHE2 _ _ factKAPQGZM2S5XB (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factEKTURLROAYAH : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphereStick :=
  propLogicOVQ5B3QYRHE2 _ _ factKAPQGZM2S5XB (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factBIM7GMRPF4LU : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphereStick :=
  propLogic2ONNXVYZFURY _ _ factKAPQGZM2S5XB (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factV7ZGJ7MOW6VI : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_aspherical
private theorem factWJYWJ3PARYKT : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_admitsHSpaceStructure
private theorem fact44OHR3GNIY7J : ¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphereStick) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factKAPQGZM2S5XB factV7ZGJ7MOW6VI (fun _ _ ↦ «conditional_rule.acyclic-simply-connected-implies-aspherical» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factRQBK3VQUHLHO : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_eulerCharacteristicZero
private theorem factLEJSCKSMHSSS : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphereStick) :=
  propLogicMWKKQGY7A2YT _ _ factRQBK3VQUHLHO (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factOXU2C66G3IH5 : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphereStick :=
  propLogic2ONNXVYZFURY _ _ factKAPQGZM2S5XB (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factUXU52GAR5JFB : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_torsionFreeHomology
private theorem factC7J2IWCTNLXB : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_fixedPointProperty
private theorem factVNZAMOLPUM5N : ¬(Subsingleton TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_subsingleton
private theorem fact6IFSXBX47V4G : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_dimAtMostOne
private theorem factB3VNJWESALBD : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphereStick) := TopologyByExample.threeSphereStick_not_homogeneous
private theorem factN33RTGI6R35F : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_homeomorphismFixedPointProperty
private theorem factU2E7RQOXDGIJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphereStick) :=
  propLogicPO62FX7M2V75 _ _ _ factN33RTGI6R35F factVNZAMOLPUM5N (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreeSphereStick)))
private theorem factGQCKVERC3U2I : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_finitelyManyOrbits
private theorem factDT744QOOFSNY : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_cwComplexSpace
private theorem factKEV4VQOD5I42 : PreconnectedSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_preconnectedSpace
private theorem factPTGILRR7GTQS : CompactSpace TopologyByExample.ThreeSphereStick := TopologyByExample.threeSphereStick_compactSpace
private theorem factFBDQGGM77S7H : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.notAspherical
private theorem factG3YJY6JNOZRC : ¬(ContractibleSpace TopologyByExample.CircleRP2Stick) :=
  propLogicBTI3WTX5LYSO _ _ factFBDQGGM77S7H (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.CircleRP2Stick)))
private theorem factYF2F4TVWZXQI : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.infiniteGroup
private theorem factICUVO45CUAGO : ¬(SimplyConnectedSpace TopologyByExample.CircleRP2Stick) :=
  propLogicBTI3WTX5LYSO _ _ factYF2F4TVWZXQI (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.CircleRP2Stick)))
private theorem factR4B3PNKFJFAQ : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.abelian
private theorem factCEPRRCOSKBQF : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.groupTorsion
private theorem factUI3PFEQJKFA7 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.noHSpace
private theorem factVUCKG5IIJNAO : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.euler
private theorem factDYFF7MBAKPH3 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleRP2Stick) :=
  propLogicMWKKQGY7A2YT _ _ factVUCKG5IIJNAO (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CircleRP2Stick)))
private theorem factOCMLOZSJMRGN : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleRP2Stick) :=
  propLogicHSOW4744KAQM _ _ factDYFF7MBAKPH3 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.CircleRP2Stick)))
private theorem factWL7L3F6GR6NZ : TopologyByExample.CWComplexSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.cw
private theorem factOTXT76I754RA : PreconnectedSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.connected
private theorem factV6C6HMFVLV3Q : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleRP2Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factWL7L3F6GR6NZ factOTXT76I754RA (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CircleRP2Stick)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJCYA5VBNIQSR : Nonempty TopologyByExample.CircleRP2Stick := by
  have h26 : Nonempty TopologyByExample.CircleRP2Stick := inferInstance
  exact h26
private theorem factWWRZO6MUA343 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleRP2Stick) :=
  have _h27 : Nonempty TopologyByExample.CircleRP2Stick := conditionJCYA5VBNIQSR
  propLogicMRIYWJYDYRXC _ _ _ _ factV6C6HMFVLV3Q factR4B3PNKFJFAQ factICUVO45CUAGO (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact34FRDG6YUGOA : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleRP2Stick) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factV6C6HMFVLV3Q factR4B3PNKFJFAQ factCEPRRCOSKBQF (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.CircleRP2Stick)))
private theorem factI6GOAEAFF27D : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.noFpp
private theorem factJTSUNK22OACK : ¬(Subsingleton TopologyByExample.CircleRP2Stick) :=
  have _h32 : Nonempty TopologyByExample.CircleRP2Stick := conditionJCYA5VBNIQSR
  propLogicBTI3WTX5LYSO _ _ factI6GOAEAFF27D (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleRP2Stick)))
private theorem fact4MNW5VUIQ4NJ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.dimension
private theorem factRWWTQRH5GIQ4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleRP2Stick) := TopologyByExample.CircleRP2Stick.nonhomogeneous
private theorem factR5XVD47NCGS2 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleRP2Stick) :=
  propLogicHSOW4744KAQM _ _ factUI3PFEQJKFA7 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.CircleRP2Stick)))
private theorem factDKNZMH3WT7FY : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.finitelyManyOrbits
private theorem factJ66APN5DOEMA : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.hfpp
private theorem factSBJD7G5VZACJ : CompactSpace TopologyByExample.CircleRP2Stick := TopologyByExample.CircleRP2Stick.compact
private theorem factNL4SBO6QDARV : ¬(ContractibleSpace (spR26XUYZ4BDWY)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact5G2HQDUJHPH3 («conditional_rule.product-contractible» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factVHBT5WVWRDQ7 : SimplyConnectedSpace (spR26XUYZ4BDWY) :=
  propLogicDQ53D6FEWALC _ _ _ Shared01.factXTM7XKRA2R3S Shared01.factOCJTHFF7Y6HF («conditional_rule.product-simply-connected» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5D6R322532Z5 : Nonempty TopologyByExample.ThreeSphere := by
  have h41 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h43 : Nonempty unitInterval := inferInstance
  exact h43
private theorem factQTNQYY5HXMVS : TopologyByExample.AbelianFundamentalGroupSpace (spR26XUYZ4BDWY) :=
  have _h42 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h44 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared01.factS5ABM5IMBJXH Shared01.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factW6SABZOQXMGJ : TopologyByExample.FiniteFundamentalGroupSpace (spR26XUYZ4BDWY) :=
  have _h47 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h48 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared01.factEWYBZI7ZXZYM Shared01.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factCOEBSCZLLBCP : TopologyByExample.TorsionFreeFundamentalGroupSpace (spR26XUYZ4BDWY) :=
  have _h51 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h52 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared01.fact2RIIFWGKD3L2 Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factILQYL4MCU3ID : ¬(TopologyByExample.AsphericalSpace (spR26XUYZ4BDWY)) :=
  have _h55 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h56 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factTCAIVQYU4M7A («conditional_rule.product-aspherical» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factMOGFHASYM6DV : TopologyByExample.AdmitsHSpaceStructure (spR26XUYZ4BDWY) :=
  propLogicDQ53D6FEWALC _ _ _ Shared01.fact5NLU666LAWDU Shared01.factVBLXYDUTCYOT («conditional_rule.product-h-space» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factNJFXIZMYYCSZ : ¬(TopologyByExample.AcyclicSpace (spR26XUYZ4BDWY)) :=
  have _h61 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h62 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factIFMSOSDT74KO («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factVFVDC4WAHP3X : ¬(TopologyByExample.RationallyAcyclicSpace (spR26XUYZ4BDWY)) :=
  have _h65 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h66 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factNTW3XXUT6QF5 («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factP4YX3ZG35B6X : TopologyByExample.TrivialFirstHomologySpace (spR26XUYZ4BDWY) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared01.factKUOPZWI4E7GA Shared01.factK4CLBUHRVK5P («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factLES7U32DFSZD : TopologyByExample.TorsionFreeHomologySpace (spR26XUYZ4BDWY) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared01.factKUOPZWI4E7GA Shared01.factIMYOCPR7Q7A7 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factAZG6V6XTICDJ : TopologyByExample.EulerCharacteristicZeroSpace (spR26XUYZ4BDWY) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared01.factKUOPZWI4E7GA Shared01.fact7A4Y3ZHPIJCX («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factPGDMWZDY7YLJ : ¬(TopologyByExample.FixedPointProperty (spR26XUYZ4BDWY)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factQVLAB3QWHXX7 («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factE6NOBDPWKMME : ¬(ZeroDimensionalSpace TopologyByExample.ThreeSphere) :=
  have _h80 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicMWKKQGY7A2YT _ _ Shared01.fact7A4Y3ZHPIJCX (fun _ ↦ «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X := (TopologyByExample.ThreeSphere)))
private theorem factQKCW47G7PARY : ¬(DiscreteTopology TopologyByExample.ThreeSphere) :=
  propLogicHSOW4744KAQM _ _ factE6NOBDPWKMME (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ThreeSphere)))
private theorem factZS5RH77JFAOY : ¬(DiscreteTopology (spR26XUYZ4BDWY)) :=
  have _h83 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ factQKCW47G7PARY («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factCFOYW7CD4C3Y : ¬(Subsingleton (spR26XUYZ4BDWY)) :=
  propLogicBTI3WTX5LYSO _ _ factZS5RH77JFAOY (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spR26XUYZ4BDWY)))
private theorem factOQYTKEEHJER7 : ¬(TopologyByExample.DimAtMostOneSpace (spR26XUYZ4BDWY)) :=
  have _h87 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h88 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factS6HDJDEOQBF4 («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factVXYVQWAA2SNC : ¬(TopologyByExample.HomogeneousSpace (spR26XUYZ4BDWY)) := TopologyByExample.Cylinders.threeSphere
private theorem factSSLX742V4EDR : ¬(TopologyByExample.BihomogeneousSpace (spR26XUYZ4BDWY)) :=
  propLogicHSOW4744KAQM _ _ factVXYVQWAA2SNC (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spR26XUYZ4BDWY)))
private theorem factD4FHK4Y2YBLG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spR26XUYZ4BDWY)) :=
  propLogicHSOW4744KAQM _ _ factSSLX742V4EDR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spR26XUYZ4BDWY)))
private theorem fact337P2QVBC7AV : TopologyByExample.FinitelyManyOrbitsSpace (spR26XUYZ4BDWY) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factS2ZSXEEMJHDO Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factR55KNV6OGEU6 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spR26XUYZ4BDWY)) :=
  have _h97 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  have _h98 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factHZKXCWU33GPA («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factBPKHEQZ67T5T : TopologyByExample.CWComplexSpace (spR26XUYZ4BDWY) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factNN2VSXDNVNFI Shared01.fact6JIIX4VPO64F Shared01.factD34O6N5MV6WI («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factZ6H63WU3FSZ5 : PreconnectedSpace (spR26XUYZ4BDWY) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTINKHBCWGAGN Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact7JYODUTBKZ77 : CompactSpace (spR26XUYZ4BDWY) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact73YBSVV32TAS Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact3QNYHBRTXIQZ : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.asph
private theorem factCDY52OTBWSJ3 : ¬(ContractibleSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ fact3QNYHBRTXIQZ (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factZG233R6BL3XZ : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.finite
private theorem factV5VCCJ33WBXA : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ factZG233R6BL3XZ (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factALJYKDR3QXO2 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.cw
private theorem factOLKGDGSMZLUE : PreconnectedSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.connected
private theorem fact4AU5UIHIXQNT : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PTubeP3 :=
  propLogicIRMZMUXRMMDI _ _ _ factALJYKDR3QXO2 factOLKGDGSMZLUE (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factA2VZHNKCWBFB : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.hspace
private theorem factJOTQYHF5FP7K : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP3 :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4AU5UIHIXQNT factA2VZHNKCWBFB (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factTOXEJDW5REEC : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.torsion
private theorem factJTYQZWZK25MD : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.euler
private theorem factOKY3C4Q4ZWFU : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicMWKKQGY7A2YT _ _ factJTYQZWZK25MD (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factYJGDUTWRBD34 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicHSOW4744KAQM _ _ factOKY3C4Q4ZWFU (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTubeP3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAL4K5DMOMILI : Nonempty TopologyByExample.Wild.PTubeP3 := by
  have h119 : Nonempty TopologyByExample.Wild.PTubeP3 := inferInstance
  exact h119
private theorem factPIZ2NOISHBV7 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP3) :=
  have _h120 : Nonempty TopologyByExample.Wild.PTubeP3 := conditionAL4K5DMOMILI
  propLogicMRIYWJYDYRXC _ _ _ _ fact4AU5UIHIXQNT factJOTQYHF5FP7K factV5VCCJ33WBXA (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factNEA47LWMQPPX : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP3) :=
  propLogicMRIYWJYDYRXC _ _ _ _ fact4AU5UIHIXQNT factJOTQYHF5FP7K factTOXEJDW5REEC (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem fact2RQTIXHWXBLM : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.hfpp
private theorem factRWXEEIUITIJQ : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP3) :=
  propLogicHSOW4744KAQM _ _ fact2RQTIXHWXBLM (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factV5NKJ4JD6EET : ¬(Subsingleton TopologyByExample.Wild.PTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ fact3QNYHBRTXIQZ (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factKM2HP2AO5VQV : CompactSpace TopologyByExample.Wild.PTubeP3 := TopologyByExample.Wild.PTubeP3.compact
private theorem factBPIUI25APMKY : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP3) := TopologyByExample.Wild.PTubeP3.orbits
private theorem factRJYSIAAVH74Y : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factALJYKDR3QXO2 factKM2HP2AO5VQV factBPIUI25APMKY (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factTNLFBXH6R2KO : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicBTI3WTX5LYSO _ _ factBPIUI25APMKY (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factEU4PXSCCIK2J : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PTubeP3) :=
  propLogicHSOW4744KAQM _ _ factTNLFBXH6R2KO (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factCJTTRSSAOKEQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP3) :=
  propLogicHSOW4744KAQM _ _ factEU4PXSCCIK2J (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PTubeP3)))
private theorem factU755QY7Q3CHM : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.asph
private theorem fact3M3EBZQFCB5A : ¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factU755QY7Q3CHM (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factAEPE5OJ6WOBO : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.nonabelian
private theorem factC66276KUXJGB : ¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factAEPE5OJ6WOBO (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factBPGMFQJCPBUP : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.torsion
private theorem factTQKO5D5K3QKN : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBPGMFQJCPBUP factAEPE5OJ6WOBO (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factUOW7FKY4LHL2 : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.cw
private theorem fact7YPGWL4UCEUN : PreconnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.connected
private theorem factPSP5WBUD32TR : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factUOW7FKY4LHL2 fact7YPGWL4UCEUN (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factADQKYDQEAKXF : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogic7P4VMALEVM6E _ _ _ factPSP5WBUD32TR factAEPE5OJ6WOBO (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factLZJOA3A3RSMW : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.first
private theorem factVLEDYAEYDZIT : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogicHSOW4744KAQM _ _ factLZJOA3A3RSMW (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factXLKYKN5XTXOF : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.euler
private theorem fact7Y5QVJJXTQGN : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogicMWKKQGY7A2YT _ _ factXLKYKN5XTXOF (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factUFHLO2G6ZOGF : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.homology
private theorem factK7KOYBEXW54W : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCWG4GTD6UFFR : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := by
  have h151 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := inferInstance
  exact h151
private theorem factZCUB5HK23EDI : ¬(Subsingleton TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  have _h152 : Nonempty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := conditionCWG4GTD6UFFR
  propLogicBTI3WTX5LYSO _ _ factK7KOYBEXW54W (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factVFTZIYGO5OD5 : CompactSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.compact
private theorem fact74XW4P6AL45N : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogicO44TQQB2FZ6L _ _ _ _ _ factUOW7FKY4LHL2 fact7YPGWL4UCEUN factVFTZIYGO5OD5 factU755QY7Q3CHM (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factPOOZX6HH3JHS : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := TopologyByExample.GraphManifoldSticks.ThreeSphere.nonhomogeneous
private theorem factUC6WCVCVNCKD : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factAEPE5OJ6WOBO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)))
private theorem factIXIIFTVPUK6U : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.orbits
private theorem factTRXEOMRTYJ4G : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick := TopologyByExample.GraphManifoldSticks.ThreeSphere.hfpp
-- 0111101001110000011: three-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness11 : (¬(ContractibleSpace TopologyByExample.ThreeSphereStick)) ∧ (SimplyConnectedSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphereStick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphereStick)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphereStick) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThreeSphereStick)) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphereStick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphereStick)) ∧ (¬(Subsingleton TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphereStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphereStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphereStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphereStick) := ⟨factGERI6ESNYKZJ, factKAPQGZM2S5XB, factQJ3UHBBOIXOC, factEKTURLROAYAH, factBIM7GMRPF4LU, factV7ZGJ7MOW6VI, factWJYWJ3PARYKT, fact44OHR3GNIY7J, factLEJSCKSMHSSS, factOXU2C66G3IH5, factUXU52GAR5JFB, factRQBK3VQUHLHO, factC7J2IWCTNLXB, factVNZAMOLPUM5N, fact6IFSXBX47V4G, factB3VNJWESALBD, factU2E7RQOXDGIJ, factGQCKVERC3U2I, factN33RTGI6R35F⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises11 : Core.studyRow (TopologyByExample.ThreeSphereStick) = (fun i ↦ (396894 : Nat).testBit i.val) :=
  Core.mk_realises 396894 (dec_false factGERI6ESNYKZJ) (dec_true factKAPQGZM2S5XB) (dec_true factQJ3UHBBOIXOC) (dec_true factEKTURLROAYAH) (dec_true factBIM7GMRPF4LU) (dec_false factV7ZGJ7MOW6VI) (dec_true factWJYWJ3PARYKT) (dec_false fact44OHR3GNIY7J) (dec_false factLEJSCKSMHSSS) (dec_true factOXU2C66G3IH5) (dec_true factUXU52GAR5JFB) (dec_true factRQBK3VQUHLHO) (dec_false factC7J2IWCTNLXB) (dec_false factVNZAMOLPUM5N) (dec_false fact6IFSXBX47V4G) (dec_false factB3VNJWESALBD) (dec_false factU2E7RQOXDGIJ) (dec_true factGQCKVERC3U2I) (dec_true factN33RTGI6R35F)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow11 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396894 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThreeSphereStick), inferInstance, ⟨factDT744QOOFSNY, factKEV4VQOD5I42, factPTGILRR7GTQS⟩, realises11⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThreeSphereStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThreeSphereStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factDT744QOOFSNY), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factKEV4VQOD5I42), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factPTGILRR7GTQS)⟩, Core.mk_realises 396894 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factGERI6ESNYKZJ)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factKAPQGZM2S5XB)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factQJ3UHBBOIXOC)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factEKTURLROAYAH)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factBIM7GMRPF4LU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factV7ZGJ7MOW6VI)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factWJYWJ3PARYKT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact44OHR3GNIY7J)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factLEJSCKSMHSSS)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factOXU2C66G3IH5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factUXU52GAR5JFB)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factRQBK3VQUHLHO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factC7J2IWCTNLXB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factVNZAMOLPUM5N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact6IFSXBX47V4G)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factB3VNJWESALBD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factU2E7RQOXDGIJ)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factGQCKVERC3U2I)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factN33RTGI6R35F))⟩
-- 0010000000010000011: circle-cross-real-projective-plane-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(ContractibleSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CircleRP2Stick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleRP2Stick) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleRP2Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleRP2Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleRP2Stick)) ∧ (¬(Subsingleton TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleRP2Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleRP2Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleRP2Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleRP2Stick) := ⟨factG3YJY6JNOZRC, factICUVO45CUAGO, factR4B3PNKFJFAQ, factYF2F4TVWZXQI, factCEPRRCOSKBQF, factFBDQGGM77S7H, factUI3PFEQJKFA7, factOCMLOZSJMRGN, factDYFF7MBAKPH3, factWWRZO6MUA343, fact34FRDG6YUGOA, factVUCKG5IIJNAO, factI6GOAEAFF27D, factJTSUNK22OACK, fact4MNW5VUIQ4NJ, factRWWTQRH5GIQ4, factR5XVD47NCGS2, factDKNZMH3WT7FY, factJ66APN5DOEMA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow (TopologyByExample.CircleRP2Stick) = (fun i ↦ (395268 : Nat).testBit i.val) :=
  Core.mk_realises 395268 (dec_false factG3YJY6JNOZRC) (dec_false factICUVO45CUAGO) (dec_true factR4B3PNKFJFAQ) (dec_false factYF2F4TVWZXQI) (dec_false factCEPRRCOSKBQF) (dec_false factFBDQGGM77S7H) (dec_false factUI3PFEQJKFA7) (dec_false factOCMLOZSJMRGN) (dec_false factDYFF7MBAKPH3) (dec_false factWWRZO6MUA343) (dec_false fact34FRDG6YUGOA) (dec_true factVUCKG5IIJNAO) (dec_false factI6GOAEAFF27D) (dec_false factJTSUNK22OACK) (dec_false fact4MNW5VUIQ4NJ) (dec_false factRWWTQRH5GIQ4) (dec_false factR5XVD47NCGS2) (dec_true factDKNZMH3WT7FY) (dec_true factJ66APN5DOEMA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395268 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CircleRP2Stick), inferInstance, ⟨factWL7L3F6GR6NZ, factOTXT76I754RA, factSBJD7G5VZACJ⟩, realises27⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CircleRP2Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CircleRP2Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factWL7L3F6GR6NZ), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factOTXT76I754RA), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factSBJD7G5VZACJ)⟩, Core.mk_realises 395268 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factG3YJY6JNOZRC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factICUVO45CUAGO)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factR4B3PNKFJFAQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factYF2F4TVWZXQI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factCEPRRCOSKBQF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factFBDQGGM77S7H)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factUI3PFEQJKFA7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factOCMLOZSJMRGN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factDYFF7MBAKPH3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factWWRZO6MUA343)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact34FRDG6YUGOA)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factVUCKG5IIJNAO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factI6GOAEAFF27D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factJTSUNK22OACK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact4MNW5VUIQ4NJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factRWWTQRH5GIQ4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factR5XVD47NCGS2)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factDKNZMH3WT7FY)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factJ66APN5DOEMA))⟩
-- 0111101001110000010: three-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(ContractibleSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (SimplyConnectedSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThreeSphere × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ThreeSphere × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ThreeSphere × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ThreeSphere × unitInterval))) := ⟨factNL4SBO6QDARV, factVHBT5WVWRDQ7, factQTNQYY5HXMVS, factW6SABZOQXMGJ, factCOEBSCZLLBCP, factILQYL4MCU3ID, factMOGFHASYM6DV, factNJFXIZMYYCSZ, factVFVDC4WAHP3X, factP4YX3ZG35B6X, factLES7U32DFSZD, factAZG6V6XTICDJ, factPGDMWZDY7YLJ, factCFOYW7CD4C3Y, factOQYTKEEHJER7, factVXYVQWAA2SNC, factD4FHK4Y2YBLG, fact337P2QVBC7AV, factR55KNV6OGEU6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (TopologyByExample.ThreeSphere × unitInterval) = (fun i ↦ (134750 : Nat).testBit i.val) :=
  Core.mk_realises 134750 (dec_false factNL4SBO6QDARV) (dec_true factVHBT5WVWRDQ7) (dec_true factQTNQYY5HXMVS) (dec_true factW6SABZOQXMGJ) (dec_true factCOEBSCZLLBCP) (dec_false factILQYL4MCU3ID) (dec_true factMOGFHASYM6DV) (dec_false factNJFXIZMYYCSZ) (dec_false factVFVDC4WAHP3X) (dec_true factP4YX3ZG35B6X) (dec_true factLES7U32DFSZD) (dec_true factAZG6V6XTICDJ) (dec_false factPGDMWZDY7YLJ) (dec_false factCFOYW7CD4C3Y) (dec_false factOQYTKEEHJER7) (dec_false factVXYVQWAA2SNC) (dec_false factD4FHK4Y2YBLG) (dec_true fact337P2QVBC7AV) (dec_false factR55KNV6OGEU6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134750 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThreeSphere × unitInterval), inferInstance, ⟨factBPKHEQZ67T5T, factZ6H63WU3FSZ5, fact7JYODUTBKZ77⟩, realises43⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThreeSphere × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThreeSphere × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factBPKHEQZ67T5T), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factZ6H63WU3FSZ5), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact7JYODUTBKZ77)⟩, Core.mk_realises 134750 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factNL4SBO6QDARV)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factVHBT5WVWRDQ7)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factQTNQYY5HXMVS)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factW6SABZOQXMGJ)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factCOEBSCZLLBCP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factILQYL4MCU3ID)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factMOGFHASYM6DV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factNJFXIZMYYCSZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factVFVDC4WAHP3X)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factP4YX3ZG35B6X)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factLES7U32DFSZD)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factAZG6V6XTICDJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factPGDMWZDY7YLJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factCFOYW7CD4C3Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factOQYTKEEHJER7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factVXYVQWAA2SNC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factD4FHK4Y2YBLG)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact337P2QVBC7AV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factR55KNV6OGEU6))⟩
-- 0010001000010000000: circle-cross-rp3-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(ContractibleSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTubeP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTubeP3) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTubeP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTubeP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTubeP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTubeP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTubeP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTubeP3)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTubeP3)) := ⟨factCDY52OTBWSJ3, factV5VCCJ33WBXA, factJOTQYHF5FP7K, factZG233R6BL3XZ, factTOXEJDW5REEC, fact3QNYHBRTXIQZ, factA2VZHNKCWBFB, factYJGDUTWRBD34, factOKY3C4Q4ZWFU, factPIZ2NOISHBV7, factNEA47LWMQPPX, factJTYQZWZK25MD, factRWXEEIUITIJQ, factV5NKJ4JD6EET, factRJYSIAAVH74Y, factTNLFBXH6R2KO, factCJTTRSSAOKEQ, factBPIUI25APMKY, fact2RQTIXHWXBLM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (TopologyByExample.Wild.PTubeP3) = (fun i ↦ (2116 : Nat).testBit i.val) :=
  Core.mk_realises 2116 (dec_false factCDY52OTBWSJ3) (dec_false factV5VCCJ33WBXA) (dec_true factJOTQYHF5FP7K) (dec_false factZG233R6BL3XZ) (dec_false factTOXEJDW5REEC) (dec_false fact3QNYHBRTXIQZ) (dec_true factA2VZHNKCWBFB) (dec_false factYJGDUTWRBD34) (dec_false factOKY3C4Q4ZWFU) (dec_false factPIZ2NOISHBV7) (dec_false factNEA47LWMQPPX) (dec_true factJTYQZWZK25MD) (dec_false factRWXEEIUITIJQ) (dec_false factV5NKJ4JD6EET) (dec_false factRJYSIAAVH74Y) (dec_false factTNLFBXH6R2KO) (dec_false factCJTTRSSAOKEQ) (dec_false factBPIUI25APMKY) (dec_false fact2RQTIXHWXBLM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2116 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTubeP3), inferInstance, ⟨factALJYKDR3QXO2, factOLKGDGSMZLUE, factKM2HP2AO5VQV⟩, realises59⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTubeP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTubeP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factALJYKDR3QXO2), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factOLKGDGSMZLUE), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factKM2HP2AO5VQV)⟩, Core.mk_realises 2116 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factCDY52OTBWSJ3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factV5VCCJ33WBXA)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factJOTQYHF5FP7K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factZG233R6BL3XZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factTOXEJDW5REEC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact3QNYHBRTXIQZ)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factA2VZHNKCWBFB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factYJGDUTWRBD34)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factOKY3C4Q4ZWFU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factPIZ2NOISHBV7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factNEA47LWMQPPX)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factJTYQZWZK25MD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factRWXEEIUITIJQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factV5NKJ4JD6EET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factRJYSIAAVH74Y)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factTNLFBXH6R2KO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factCJTTRSSAOKEQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factBPIUI25APMKY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact2RQTIXHWXBLM))⟩
-- 0000100000110000011: figure-eight-cross-three-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(ContractibleSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(Subsingleton TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) := ⟨fact3M3EBZQFCB5A, factC66276KUXJGB, factAEPE5OJ6WOBO, factTQKO5D5K3QKN, factBPGMFQJCPBUP, factU755QY7Q3CHM, factADQKYDQEAKXF, factVLEDYAEYDZIT, fact7Y5QVJJXTQGN, factLZJOA3A3RSMW, factUFHLO2G6ZOGF, factXLKYKN5XTXOF, factK7KOYBEXW54W, factZCUB5HK23EDI, fact74XW4P6AL45N, factPOOZX6HH3JHS, factUC6WCVCVNCKD, factIXIIFTVPUK6U, factTRXEOMRTYJ4G⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick) = (fun i ↦ (396304 : Nat).testBit i.val) :=
  Core.mk_realises 396304 (dec_false fact3M3EBZQFCB5A) (dec_false factC66276KUXJGB) (dec_false factAEPE5OJ6WOBO) (dec_false factTQKO5D5K3QKN) (dec_true factBPGMFQJCPBUP) (dec_false factU755QY7Q3CHM) (dec_false factADQKYDQEAKXF) (dec_false factVLEDYAEYDZIT) (dec_false fact7Y5QVJJXTQGN) (dec_false factLZJOA3A3RSMW) (dec_true factUFHLO2G6ZOGF) (dec_true factXLKYKN5XTXOF) (dec_false factK7KOYBEXW54W) (dec_false factZCUB5HK23EDI) (dec_false fact74XW4P6AL45N) (dec_false factPOOZX6HH3JHS) (dec_false factUC6WCVCVNCKD) (dec_true factIXIIFTVPUK6U) (dec_true factTRXEOMRTYJ4G)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396304 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick), inferInstance, ⟨factUOW7FKY4LHL2, fact7YPGWL4UCEUN, factVFTZIYGO5OD5⟩, realises75⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factUOW7FKY4LHL2), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact7YPGWL4UCEUN), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factVFTZIYGO5OD5)⟩, Core.mk_realises 396304 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact3M3EBZQFCB5A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factC66276KUXJGB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factAEPE5OJ6WOBO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factTQKO5D5K3QKN)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factBPGMFQJCPBUP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factU755QY7Q3CHM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factADQKYDQEAKXF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factVLEDYAEYDZIT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact7Y5QVJJXTQGN)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factLZJOA3A3RSMW)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factUFHLO2G6ZOGF)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factXLKYKN5XTXOF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factK7KOYBEXW54W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factZCUB5HK23EDI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact74XW4P6AL45N)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factPOOZX6HH3JHS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factUC6WCVCVNCKD)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factIXIIFTVPUK6U)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factTRXEOMRTYJ4G))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
