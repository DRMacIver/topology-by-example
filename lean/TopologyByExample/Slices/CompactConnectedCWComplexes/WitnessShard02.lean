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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProducts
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
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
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
import TopologyByExample.Theorems.SeparationQuotientProduct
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
Generated witness proof shard 02 for explicit study spaces.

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
private noncomputable abbrev spPV223WCEELEW := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval
private noncomputable abbrev spR5LYTU63TEG4 := TopologyByExample.ThetaGraph × unitInterval
private noncomputable abbrev spR4HUCE7HNFZD := Circle × TopologyByExample.ThreeSphere
private theorem factKRQWSW6VGRNI : ¬(TopologyByExample.RationallyAcyclicSpace (spR4HUCE7HNFZD)) := TopologyByExample.circleCrossThreeSphere_not_rationallyAcyclic
private theorem fact5G5Q5BED2J5P : ¬(ContractibleSpace (spR4HUCE7HNFZD)) :=
  propLogicHSOW4744KAQM _ _ factKRQWSW6VGRNI (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (spR4HUCE7HNFZD)))
private theorem factD2FY5WWKQH53 : ¬(SimplyConnectedSpace (spR4HUCE7HNFZD)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5D6R322532Z5 : Nonempty TopologyByExample.ThreeSphere := by
  have h8 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h8
private theorem factSWSHR6XASBUL : TopologyByExample.AbelianFundamentalGroupSpace (spR4HUCE7HNFZD) :=
  have _h7 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h9 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared00.factYLJMLOZTVLK4 Shared00.factS5ABM5IMBJXH («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factMKMBDULCDTER : ¬(TopologyByExample.FiniteFundamentalGroupSpace (spR4HUCE7HNFZD)) :=
  have _h12 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h13 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factSM5INAI73JIR : TopologyByExample.TorsionFreeFundamentalGroupSpace (spR4HUCE7HNFZD) :=
  have _h16 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h17 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared00.factUPOOCH7WGC35 Shared00.fact2RIIFWGKD3L2 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factTCAIVQYU4M7A : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_aspherical
private theorem fact7ASL3KVGQT5J : ¬(TopologyByExample.AsphericalSpace (spR4HUCE7HNFZD)) :=
  have _h20 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h21 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicOANGXDX5MQHV _ _ _ factTCAIVQYU4M7A («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact5NLU666LAWDU : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphere :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact6S47UOZTHMHZ (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.ThreeSphere)))
private theorem factUN4TTN76J6XQ : TopologyByExample.AdmitsHSpaceStructure (spR4HUCE7HNFZD) :=
  propLogicDQ53D6FEWALC _ _ _ Shared00.factXZ64NSC37FKI fact5NLU666LAWDU («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factT3UEGFVDHMKI : ¬(TopologyByExample.AcyclicSpace (spR4HUCE7HNFZD)) :=
  propLogicHSOW4744KAQM _ _ factKRQWSW6VGRNI (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (spR4HUCE7HNFZD)))
private theorem factZOIIDMPOTR5T : ¬(TopologyByExample.TrivialFirstHomologySpace (spR4HUCE7HNFZD)) :=
  have _h30 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h31 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact4WWWGRQL3RLU : TopologyByExample.TorsionFreeHomologySpace (spR4HUCE7HNFZD) := TopologyByExample.circleCrossThreeSphere_torsionFreeHomology
private theorem fact5557GZH3UCMR : TopologyByExample.EulerCharacteristicZeroSpace (spR4HUCE7HNFZD) := TopologyByExample.circleCrossThreeSphere_eulerCharacteristicZero
private theorem factBBEOPJHO4Z3L : ¬(TopologyByExample.FixedPointProperty (spR4HUCE7HNFZD)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact2USLSQZNQOJ7 : ¬(DiscreteTopology (spR4HUCE7HNFZD)) :=
  have _h37 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicAHLBXSEGHYIE _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factCFJZIKJZLS3A : ¬(Subsingleton (spR4HUCE7HNFZD)) :=
  propLogicBTI3WTX5LYSO _ _ fact2USLSQZNQOJ7 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spR4HUCE7HNFZD)))
private theorem factS6HDJDEOQBF4 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere) := TopologyByExample.CWManifolds.threeSphere_not_dimAtMostOne
private theorem factM4R3ASYDOPLV : ¬(TopologyByExample.DimAtMostOneSpace (spR4HUCE7HNFZD)) :=
  have _h41 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h42 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicJWH3GYU5KA63 _ _ _ factS6HDJDEOQBF4 («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factY5JWYHHG2P4U : TopologyByExample.HomogeneousSpace (spR4HUCE7HNFZD) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact3YBNUIIUYUH2 Shared00.fact73DG5AJBGHEG (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factJNH5U234HYHL : TopologyByExample.AdmitsTopologicalGroupStructure (spR4HUCE7HNFZD) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factUGFSLWTW37TR Shared00.fact6S47UOZTHMHZ (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factZRF2H4AURH3F : TopologyByExample.FinitelyManyOrbitsSpace (spR4HUCE7HNFZD) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factMPOZHKJOSQ6I Shared00.factS2ZSXEEMJHDO (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact3DB7H4D4FBZT : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spR4HUCE7HNFZD)) :=
  have _h51 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h52 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact4N42QE7MKVTI : TopologyByExample.CWComplexSpace (spR4HUCE7HNFZD) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared00.factBWDBZK2R3JOV Shared00.factNN2VSXDNVNFI Shared00.factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact3PPUGPBC5FOX : PreconnectedSpace (spR4HUCE7HNFZD) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D Shared00.factTINKHBCWGAGN (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact6O4OWTB5772E : CompactSpace (spR4HUCE7HNFZD) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZDGZINGKFVX6 Shared00.fact73YBSVV32TAS (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factRE2DQSEUOPHC : ¬(ContractibleSpace (spR5LYTU63TEG4)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factTPDJY7ZRPSHX («conditional_rule.product-contractible» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factD44SVBKCSZXI : ¬(SimplyConnectedSpace (spR5LYTU63TEG4)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factMMAVOYYWO4IX («conditional_rule.product-simply-connected» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2ODRA4EEM3T5 : Nonempty TopologyByExample.ThetaGraph := by
  have h65 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h67 : Nonempty unitInterval := inferInstance
  exact h67
private theorem fact7CKAOQWEFGE5 : TopologyByExample.TorsionFreeFundamentalGroupSpace (spR5LYTU63TEG4) :=
  have _h66 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h68 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factMUXRJGST6ZOH Shared00.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact5MIKOBPVITVX : TopologyByExample.AsphericalSpace (spR5LYTU63TEG4) :=
  have _h71 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h72 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicDQ53D6FEWALC _ _ _ Shared00.factYDWKGGHGF5MC Shared00.factVTRKYSP53DJD («conditional_rule.product-aspherical» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factGQS7OIDYKXYO : ¬(TopologyByExample.AdmitsHSpaceStructure (spR5LYTU63TEG4)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factMHCNBILH5DAL («conditional_rule.product-h-space» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factXC7XAC4WMZ5F : ¬(TopologyByExample.AcyclicSpace (spR5LYTU63TEG4)) :=
  have _h77 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h78 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factRAJQR3MP2NZ7 («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factNKM25WIWQJN3 : ¬(TopologyByExample.TrivialFirstHomologySpace (spR5LYTU63TEG4)) :=
  have _h81 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h82 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factRXJOPXXNW3XM («conditional_rule.product-trivial-first-homology-reflects» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factAYURJWPHAFHS : TopologyByExample.TorsionFreeHomologySpace (spR5LYTU63TEG4) :=
  propLogicJXWDVQTSGLB3 _ _ _ _ _ Shared00.factKUOPZWI4E7GA Shared00.factMQZSFPVR5722 («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factII5UUSMLZHWD : ¬(TopologyByExample.EulerCharacteristicZeroSpace (spR5LYTU63TEG4)) :=
  propLogic6LHP7PKPFHG5 _ _ _ _ _ Shared00.factKUOPZWI4E7GA Shared00.factNLZI5QXU76M4 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem factNQSEG4HIFJG3 : ¬(ZeroDimensionalSpace TopologyByExample.ThetaGraph) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factZRO4KWCZVS77 (fun _ ↦ «conditional_rule.zero-dimensional-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
private theorem factFR67D32ISORI : ¬(DiscreteTopology TopologyByExample.ThetaGraph) :=
  propLogicHSOW4744KAQM _ _ factNQSEG4HIFJG3 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ThetaGraph)))
private theorem fact246P6VKWQF5Z : ¬(DiscreteTopology (spR5LYTU63TEG4)) :=
  have _h94 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ factFR67D32ISORI («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
private theorem fact7KZ4AYXVQI7F : ¬(Subsingleton (spR5LYTU63TEG4)) :=
  propLogicBTI3WTX5LYSO _ _ fact246P6VKWQF5Z (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spR5LYTU63TEG4)))
private theorem factD2UUDYPKDZRQ : ¬(TopologyByExample.DimAtMostOneSpace (spR5LYTU63TEG4)) := TopologyByExample.CWComplexes.theta_interval_not_dimAtMostOne
private theorem factLV7SK5GDXQ2A : ¬(TopologyByExample.HomogeneousSpace (spR5LYTU63TEG4)) := TopologyByExample.CWComplexes.theta_interval_not_homogeneous
private theorem factPY7YBLQETJOX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spR5LYTU63TEG4)) :=
  propLogicHSOW4744KAQM _ _ factGQS7OIDYKXYO (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spR5LYTU63TEG4)))
private theorem fact7I5546SJNKGF : ¬(SimplyConnectedSpace TopologyByExample.Wild.WRP3) := TopologyByExample.Wild.WRP3.simply
private theorem factLIWE4XRPTMTS : ¬(ContractibleSpace TopologyByExample.Wild.WRP3) :=
  propLogicHSOW4744KAQM _ _ fact7I5546SJNKGF (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact5KYSZIYOSYJX : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.abelian
private theorem factPL7KLLYJSE4W : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.finite
private theorem factLD6A3ZBEJI3K : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.cw
private theorem factIR3ACFGLSIAC : PreconnectedSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.connected
private theorem factI3KBWKZTCSNZ : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WRP3 :=
  propLogicIRMZMUXRMMDI _ _ _ factLD6A3ZBEJI3K factIR3ACFGLSIAC (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WRP3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDIAOS6GOOIUX : Nonempty TopologyByExample.Wild.WRP3 := by
  have h104 : Nonempty TopologyByExample.Wild.WRP3 := inferInstance
  exact h104
private theorem factTI27GJ3C6SBJ : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP3) :=
  have _h105 : Nonempty TopologyByExample.Wild.WRP3 := conditionDIAOS6GOOIUX
  propLogicMRIYWJYDYRXC _ _ _ _ factI3KBWKZTCSNZ factPL7KLLYJSE4W fact7I5546SJNKGF (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact5M5T3DBMTIQ7 : CompactSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.compact
private theorem factW52QMWNTIVUT : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP3) :=
  propLogicSGO4Y4KIK3P4 _ _ _ _ fact5M5T3DBMTIQ7 factLD6A3ZBEJI3K factTI27GJ3C6SBJ (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WRP3)))
private theorem factSL5YRYQIV6PG : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.hspace
private theorem factSVZ3GOF7P5T4 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.euler
private theorem factCTFPJDY3PPYV : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP3) :=
  propLogicMWKKQGY7A2YT _ _ factSVZ3GOF7P5T4 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WRP3)))
private theorem factLNIN3F47H45Q : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP3) :=
  propLogicHSOW4744KAQM _ _ factCTFPJDY3PPYV (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.WRP3)))
private theorem factHXIM4EDX7OEL : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP3) :=
  have _h114 : Nonempty TopologyByExample.Wild.WRP3 := conditionDIAOS6GOOIUX
  propLogicMRIYWJYDYRXC _ _ _ _ factI3KBWKZTCSNZ fact5KYSZIYOSYJX fact7I5546SJNKGF (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.WRP3)))
private theorem factVSO7MZW54Y3F : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP3) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factI3KBWKZTCSNZ fact5KYSZIYOSYJX factTI27GJ3C6SBJ (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.WRP3)))
private theorem factCWTDJHIQKCEM : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP3) := TopologyByExample.Wild.WRP3.fpp
private theorem factFAPCBIFF2MUA : ¬(Subsingleton TopologyByExample.Wild.WRP3) :=
  have _h119 : Nonempty TopologyByExample.Wild.WRP3 := conditionDIAOS6GOOIUX
  propLogicBTI3WTX5LYSO _ _ factCWTDJHIQKCEM (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WRP3)))
private theorem factCMFQGTK7EHT5 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP3) := TopologyByExample.Wild.WRP3.orbits
private theorem fact2BO7WS7PHSTX : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP3) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factLD6A3ZBEJI3K fact5M5T3DBMTIQ7 factCMFQGTK7EHT5 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP3)))
private theorem factSBDOQDCWWV6E : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP3) :=
  propLogicBTI3WTX5LYSO _ _ factCMFQGTK7EHT5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WRP3)))
private theorem factDXYCHJPN53O4 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP3 := TopologyByExample.Wild.WRP3.hfpp
private theorem factSUFIPX6TMEDK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP3) :=
  propLogicPO62FX7M2V75 _ _ _ factDXYCHJPN53O4 factFAPCBIFF2MUA (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WRP3)))
private theorem fact5KAHE7HCP4Y3 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Single) := TopologyByExample.CWKleinBottle.Single.homology
private theorem factUBNKH5EEU32B : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicHSOW4744KAQM _ _ fact5KAHE7HCP4Y3 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factIHLRVEBJDRNW : ¬(ContractibleSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicBTI3WTX5LYSO _ _ factUBNKH5EEU32B (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factTT6GWYEMP55F : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Single) := TopologyByExample.CWKleinBottle.Single.first
private theorem factWF5AVMYSCCIH : ¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicHSOW4744KAQM _ _ factTT6GWYEMP55F (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factR4ZFZCJMLRIE : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Single := TopologyByExample.CWKleinBottle.Single.cw
private theorem factZLRE4TSFDHJQ : CompactSpace TopologyByExample.CWKleinBottle.Single := TopologyByExample.CWKleinBottle.Single.compact
private theorem factPANY3WRK2KMQ : PreconnectedSpace TopologyByExample.CWKleinBottle.Single := TopologyByExample.CWKleinBottle.Single.connected
private theorem factOD3JW72SYTBR : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Single := TopologyByExample.CWKleinBottle.Single.asph
private theorem factV4UMQZGVEKJ2 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicCX6NTT4M36EU _ _ _ _ _ _ factR4ZFZCJMLRIE factZLRE4TSFDHJQ factPANY3WRK2KMQ factOD3JW72SYTBR fact5KAHE7HCP4Y3 (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factSYNJZ6Z2LHUH : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle.Single :=
  propLogic6OOMF226FIUI _ _ _ _ factZLRE4TSFDHJQ factR4ZFZCJMLRIE factOD3JW72SYTBR (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factBHBO5NUJ7MNP : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSYNJZ6Z2LHUH factV4UMQZGVEKJ2 (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem fact2ELD66KE6NWQ : TopologyByExample.PathPreconnectedSpace TopologyByExample.CWKleinBottle.Single :=
  propLogicIRMZMUXRMMDI _ _ _ factR4ZFZCJMLRIE factPANY3WRK2KMQ (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factV6U4Y3GISJMO : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle.Single) :=
  propLogic7P4VMALEVM6E _ _ _ fact2ELD66KE6NWQ factV4UMQZGVEKJ2 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factPE6M2T7ICMMO : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Single := TopologyByExample.CWKleinBottle.Single.eulerZero
private theorem factINFX6LVT5OZI : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicMWKKQGY7A2YT _ _ factPE6M2T7ICMMO (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factBZYAAPKOHGWE : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Single) := TopologyByExample.CWKleinBottle.Single.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYYKYU2RZFTF3 : Nonempty TopologyByExample.CWKleinBottle.Single := by
  have h146 : Nonempty TopologyByExample.CWKleinBottle.Single := inferInstance
  exact h146
private theorem fact337NLGSUV4DO : ¬(Subsingleton TopologyByExample.CWKleinBottle.Single) :=
  have _h147 : Nonempty TopologyByExample.CWKleinBottle.Single := conditionYYKYU2RZFTF3
  propLogicBTI3WTX5LYSO _ _ factBZYAAPKOHGWE (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factTUFV63PWLNJ6 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Single) := TopologyByExample.CWKleinBottle.Single.orbits
private theorem factMOA2SVMWQYJY : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factR4ZFZCJMLRIE factZLRE4TSFDHJQ factTUFV63PWLNJ6 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem fact26BIBLABAD74 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Single) :=
  propLogicBTI3WTX5LYSO _ _ factTUFV63PWLNJ6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factCQNNQVJHRLR3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle.Single) :=
  propLogicBTI3WTX5LYSO _ _ factV4UMQZGVEKJ2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Single)))
private theorem factCWAAXDX55LZB : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Single := TopologyByExample.CWKleinBottle.Single.hfpp
private theorem factA62CBT256VOP : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Double) := TopologyByExample.CWKleinBottle.Double.homology
private theorem factAXA3W3BP247F : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicHSOW4744KAQM _ _ factA62CBT256VOP (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factVZNBFQMWT2B6 : ¬(ContractibleSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicBTI3WTX5LYSO _ _ factAXA3W3BP247F (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem fact7RFFL3QBAWOG : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Double) := TopologyByExample.CWKleinBottle.Double.first
private theorem factKEDL67J5TSHY : ¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicHSOW4744KAQM _ _ fact7RFFL3QBAWOG (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factFZCHEIRKU2VE : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Double := TopologyByExample.CWKleinBottle.Double.cw
private theorem fact5W624Q6LBNT2 : CompactSpace TopologyByExample.CWKleinBottle.Double := TopologyByExample.CWKleinBottle.Double.compact
private theorem factEOD5HC3IBC25 : PreconnectedSpace TopologyByExample.CWKleinBottle.Double := TopologyByExample.CWKleinBottle.Double.connected
private theorem factGBE2YX373Z6S : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Double := TopologyByExample.CWKleinBottle.Double.asph
private theorem factVHGJNHWDV2QZ : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicCX6NTT4M36EU _ _ _ _ _ _ factFZCHEIRKU2VE fact5W624Q6LBNT2 factEOD5HC3IBC25 factGBE2YX373Z6S factA62CBT256VOP (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factSE2NRSB2MMBG : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle.Double :=
  propLogic6OOMF226FIUI _ _ _ _ fact5W624Q6LBNT2 factFZCHEIRKU2VE factGBE2YX373Z6S (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem fact3ULQWDUDM23A : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSE2NRSB2MMBG factVHGJNHWDV2QZ (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factZTX4WA44LBTU : TopologyByExample.PathPreconnectedSpace TopologyByExample.CWKleinBottle.Double :=
  propLogicIRMZMUXRMMDI _ _ _ factFZCHEIRKU2VE factEOD5HC3IBC25 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factSY34IKZQ2M4D : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle.Double) :=
  propLogic7P4VMALEVM6E _ _ _ factZTX4WA44LBTU factVHGJNHWDV2QZ (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factW2Z5XTDHIPBE : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Double := TopologyByExample.CWKleinBottle.Double.eulerZero
private theorem factXFMXV5U7LEDR : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicMWKKQGY7A2YT _ _ factW2Z5XTDHIPBE (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factGGDHVBDK4YPL : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Double) := TopologyByExample.CWKleinBottle.Double.hfpp
private theorem factOKH3VNBNFRFD : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Double) :=
  propLogicHSOW4744KAQM _ _ factGGDHVBDK4YPL (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factMSPOBDDIRHD4 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Double) := TopologyByExample.CWKleinBottle.Double.orbits
private theorem factQ6TSN3CKWGBL : ¬(Subsingleton TopologyByExample.CWKleinBottle.Double) :=
  propLogicBTI3WTX5LYSO _ _ factMSPOBDDIRHD4 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factIXCMO34QSGJ2 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factFZCHEIRKU2VE fact5W624Q6LBNT2 factMSPOBDDIRHD4 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factR22JQZHHWHHB : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Double) :=
  propLogicBTI3WTX5LYSO _ _ factMSPOBDDIRHD4 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factFD6YMXR6FY3K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle.Double) :=
  propLogicBTI3WTX5LYSO _ _ factVHGJNHWDV2QZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Double)))
private theorem factKLRUNLNGGVYT : ¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factS23SZ6FXF7IO («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factG22ELTJO5DLU : ¬(ContractibleSpace (spPV223WCEELEW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKLRUNLNGGVYT («conditional_rule.product-contractible» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact65ZIWCJ6NWWT : ¬(SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicOANGXDX5MQHV _ _ _ Shared00.factXUIL77Z7C7ZH («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factT6KJE4D7HOHT : ¬(SimplyConnectedSpace (spPV223WCEELEW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact65ZIWCJ6NWWT («conditional_rule.product-simply-connected» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h193 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h195 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h195
private theorem factUGTJJLKTCV3L : TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  have _h194 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h196 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicDQ53D6FEWALC _ _ _ Shared00.factXXIHMHEQH7LN Shared00.factCV7A7ZRRN2A2 («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQZ6ESBVILD7L : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := by
  have h199 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h199
  have h200 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  let : Nonempty TopologyByExample.RealProjectiveThreeSpace := h200
  have h198 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
  exact h198
private theorem factERUXDRZ4GXXF : TopologyByExample.AbelianFundamentalGroupSpace (spPV223WCEELEW) :=
  have _h201 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h202 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factUGTJJLKTCV3L Shared00.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factFFV7O7ZAIN2L : TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  have _h206 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h207 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicDQ53D6FEWALC _ _ _ Shared00.factJLU365SRD6YD Shared00.factULTGDLTIJFZC («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factEPY6HUN2STM4 : TopologyByExample.FiniteFundamentalGroupSpace (spPV223WCEELEW) :=
  have _h209 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h210 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factFFV7O7ZAIN2L Shared00.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact6CQ2XURQEDPR : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h214 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h215 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ Shared00.fact6SGH6676X5FU («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact3HIOUWRUHFXG : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (spPV223WCEELEW)) :=
  have _h217 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h218 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ fact6CQ2XURQEDPR («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact2X3L32GOR4J7 : ¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h222 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h223 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ Shared00.fact7UF5BDYYGYVS («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factRE7CFTNNFKD2 : ¬(TopologyByExample.AsphericalSpace (spPV223WCEELEW)) :=
  have _h225 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h226 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ fact2X3L32GOR4J7 («conditional_rule.product-aspherical» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factVCFI4UMLYIMF : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factDPPWONVLGTET : ¬(TopologyByExample.AdmitsHSpaceStructure (spPV223WCEELEW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factVCFI4UMLYIMF («conditional_rule.product-h-space» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factNJF5O6SAIELI : ¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h234 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h235 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factYDSX5KX3LI6Y («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factFE7KQLY3N4XY : ¬(TopologyByExample.AcyclicSpace (spPV223WCEELEW)) :=
  have _h237 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h238 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factNJF5O6SAIELI («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factMXVPB4T6RUZ7 : ¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h242 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h243 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factNTPL772U47HB («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factCOVOF6A4LAXH : ¬(TopologyByExample.RationallyAcyclicSpace (spPV223WCEELEW)) :=
  have _h245 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h246 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factMXVPB4T6RUZ7 («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factWFMU3HESA2VZ : ¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h250 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h251 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factGMZAXFQUN576 («conditional_rule.product-trivial-first-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact4BY7SGQGKIVZ : ¬(TopologyByExample.TrivialFirstHomologySpace (spPV223WCEELEW)) :=
  have _h253 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h254 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factWFMU3HESA2VZ («conditional_rule.product-trivial-first-homology-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factOZY5DNZIX7YU : ¬(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h258 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h259 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factCDZ7VQJEU7NH («conditional_rule.product-torsion-free-homology-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factJOFRJT2OMRWF : ¬(TopologyByExample.TorsionFreeHomologySpace (spPV223WCEELEW)) :=
  have _h261 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h262 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factOZY5DNZIX7YU («conditional_rule.product-torsion-free-homology-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factKIKLMCUTVZN6 : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.eulerProduct
private theorem factEK2UW62Z7SIY : TopologyByExample.EulerCharacteristicZeroSpace (spPV223WCEELEW) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared00.factKUOPZWI4E7GA factKIKLMCUTVZN6 («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factWOMLK27PLXYG : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicJWH3GYU5KA63 _ _ _ Shared00.fact4Z37QLB7IGBY («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factNXKGK5WZYWBT : ¬(TopologyByExample.FixedPointProperty (spPV223WCEELEW)) :=
  propLogicNACS6WE5I6RT _ _ _ factWOMLK27PLXYG («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factFDKIINODTI2J : ¬(DiscreteTopology (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h273 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicAHLBXSEGHYIE _ _ Shared00.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factAOULRQHD6ASJ : ¬(DiscreteTopology (spPV223WCEELEW)) :=
  have _h275 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ factFDKIINODTI2J («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factAAN2WM27P2W3 : ¬(Subsingleton (spPV223WCEELEW)) :=
  propLogicBTI3WTX5LYSO _ _ factAOULRQHD6ASJ (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spPV223WCEELEW)))
private theorem factOTQ6GI57US4Q : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h280 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h281 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factLAK6VNNGUWKS («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factYWNWYU66YHPL : ¬(TopologyByExample.DimAtMostOneSpace (spPV223WCEELEW)) :=
  have _h283 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h284 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factOTQ6GI57US4Q («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem fact7MOLJZN43GOS : ¬(TopologyByExample.HomogeneousSpace (spPV223WCEELEW)) := TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cylinder
private theorem factKXRJ4CVIQMKP : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spPV223WCEELEW)) :=
  propLogicHSOW4744KAQM _ _ factDPPWONVLGTET (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spPV223WCEELEW)))
private theorem factECSIJ7HVHXZL : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact25C676OUATZB Shared00.factKXQRTE5POGLN (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factP2LAEAAU5I3T : TopologyByExample.FinitelyManyOrbitsSpace (spPV223WCEELEW) :=
  propLogicNA4FZDH3CX7X _ _ _ factECSIJ7HVHXZL Shared00.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factGR7NPOJQO46L : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h294 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h295 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ Shared00.factNRYQRQGWKQDW («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact35FZF2E6SFHR : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spPV223WCEELEW)) :=
  have _h297 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) := conditionQZ6ESBVILD7L
  have _h298 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factGR7NPOJQO46L («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factXTJWVEWBIYOH : TopologyByExample.CWComplexSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicKYDVF47OZCWH _ _ _ _ _ Shared00.factUT65C33GL4JN Shared00.factGLAI7NN7NWMU Shared00.factQ7XVQMLE23S5 («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factIST3EVHVUB2W : LocallyCompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factKE45BRK2RDVH Shared00.factQ7XVQMLE23S5 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem fact4CBLHEACH25L : TopologyByExample.CWComplexSpace (spPV223WCEELEW) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ factXTJWVEWBIYOH Shared00.fact6JIIX4VPO64F factIST3EVHVUB2W («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factUFTBRT2JNMHS : PreconnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factTFDWUWKYC2IF Shared00.fact7IKDMCZRLJ7K (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factTAGWZ4HW2QGP : PreconnectedSpace (spPV223WCEELEW) :=
  propLogicNA4FZDH3CX7X _ _ _ factUFTBRT2JNMHS Shared00.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
private theorem factFUY73F3DRWEC : CompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factLVLBALH3SVLA Shared00.factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
private theorem factYPRS5YYVCYQC : CompactSpace (spPV223WCEELEW) :=
  propLogicNA4FZDH3CX7X _ _ _ factFUY73F3DRWEC Shared00.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace)) (Y := (unitInterval)))
-- 0010101000110001110: circle-cross-three-sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(ContractibleSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(Subsingleton (Circle × TopologyByExample.ThreeSphere))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.ThreeSphere))) ∧ (TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.ThreeSphere)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.ThreeSphere)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.ThreeSphere))) := ⟨fact5G5Q5BED2J5P, factD2FY5WWKQH53, factSWSHR6XASBUL, factMKMBDULCDTER, factSM5INAI73JIR, fact7ASL3KVGQT5J, factUN4TTN76J6XQ, factT3UEGFVDHMKI, factKRQWSW6VGRNI, factZOIIDMPOTR5T, fact4WWWGRQL3RLU, fact5557GZH3UCMR, factBBEOPJHO4Z3L, factCFJZIKJZLS3A, factM4R3ASYDOPLV, factY5JWYHHG2P4U, factJNH5U234HYHL, factZRF2H4AURH3F, fact3DB7H4D4FBZT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow (Circle × TopologyByExample.ThreeSphere) = (fun i ↦ (232532 : Nat).testBit i.val) :=
  Core.mk_realises 232532 (dec_false fact5G5Q5BED2J5P) (dec_false factD2FY5WWKQH53) (dec_true factSWSHR6XASBUL) (dec_false factMKMBDULCDTER) (dec_true factSM5INAI73JIR) (dec_false fact7ASL3KVGQT5J) (dec_true factUN4TTN76J6XQ) (dec_false factT3UEGFVDHMKI) (dec_false factKRQWSW6VGRNI) (dec_false factZOIIDMPOTR5T) (dec_true fact4WWWGRQL3RLU) (dec_true fact5557GZH3UCMR) (dec_false factBBEOPJHO4Z3L) (dec_false factCFJZIKJZLS3A) (dec_false factM4R3ASYDOPLV) (dec_true factY5JWYHHG2P4U) (dec_true factJNH5U234HYHL) (dec_true factZRF2H4AURH3F) (dec_false fact3DB7H4D4FBZT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (232532 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.ThreeSphere), inferInstance, ⟨fact4N42QE7MKVTI, fact3PPUGPBC5FOX, fact6O4OWTB5772E⟩, realises2⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.ThreeSphere)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.ThreeSphere), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact4N42QE7MKVTI), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact3PPUGPBC5FOX), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact6O4OWTB5772E)⟩, Core.mk_realises 232532 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact5G5Q5BED2J5P)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factD2FY5WWKQH53)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factSWSHR6XASBUL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factMKMBDULCDTER)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factSM5INAI73JIR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact7ASL3KVGQT5J)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factUN4TTN76J6XQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factT3UEGFVDHMKI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factKRQWSW6VGRNI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factZOIIDMPOTR5T)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact4WWWGRQL3RLU)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact5557GZH3UCMR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factBBEOPJHO4Z3L)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factCFJZIKJZLS3A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factM4R3ASYDOPLV)) (dec_true ((TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph).mpr factY5JWYHHG2P4U)) (dec_true ((TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph).mpr factJNH5U234HYHL)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factZRF2H4AURH3F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact3DB7H4D4FBZT))⟩
-- 0000110000100000010: theta-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(ContractibleSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(SimplyConnectedSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (TopologyByExample.AsphericalSpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.FixedPointProperty (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(Subsingleton (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThetaGraph × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ThetaGraph × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ThetaGraph × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ThetaGraph × unitInterval))) := ⟨factRE2DQSEUOPHC, factD44SVBKCSZXI, Shared00.factDKUVD54BVGRO, Shared00.factFWYGMIL3S76X, fact7CKAOQWEFGE5, fact5MIKOBPVITVX, factGQS7OIDYKXYO, factXC7XAC4WMZ5F, Shared00.factDBR3NI2MU3WM, factNKM25WIWQJN3, factAYURJWPHAFHS, factII5UUSMLZHWD, Shared00.factHETBL7IFMQT2, fact7KZ4AYXVQI7F, factD2UUDYPKDZRQ, factLV7SK5GDXQ2A, factPY7YBLQETJOX, Shared00.factWLOLV4VFKFFR, Shared00.factSDEXYO7SGJ2T⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow (TopologyByExample.ThetaGraph × unitInterval) = (fun i ↦ (132144 : Nat).testBit i.val) :=
  Core.mk_realises 132144 (dec_false factRE2DQSEUOPHC) (dec_false factD44SVBKCSZXI) (dec_false Shared00.factDKUVD54BVGRO) (dec_false Shared00.factFWYGMIL3S76X) (dec_true fact7CKAOQWEFGE5) (dec_true fact5MIKOBPVITVX) (dec_false factGQS7OIDYKXYO) (dec_false factXC7XAC4WMZ5F) (dec_false Shared00.factDBR3NI2MU3WM) (dec_false factNKM25WIWQJN3) (dec_true factAYURJWPHAFHS) (dec_false factII5UUSMLZHWD) (dec_false Shared00.factHETBL7IFMQT2) (dec_false fact7KZ4AYXVQI7F) (dec_false factD2UUDYPKDZRQ) (dec_false factLV7SK5GDXQ2A) (dec_false factPY7YBLQETJOX) (dec_true Shared00.factWLOLV4VFKFFR) (dec_false Shared00.factSDEXYO7SGJ2T)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (132144 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.ThetaGraph × unitInterval), inferInstance, ⟨Shared00.factQCIRBMWFOEW2, Shared00.factGVHY7NVU3FFO, Shared00.factJCARWZUUQLF3⟩, realises18⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.ThetaGraph × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.ThetaGraph × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared00.factQCIRBMWFOEW2), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared00.factGVHY7NVU3FFO), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared00.factJCARWZUUQLF3)⟩, Core.mk_realises 132144 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factRE2DQSEUOPHC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factD44SVBKCSZXI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factDKUVD54BVGRO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr Shared00.factFWYGMIL3S76X)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact7CKAOQWEFGE5)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact5MIKOBPVITVX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factGQS7OIDYKXYO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factXC7XAC4WMZ5F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr Shared00.factDBR3NI2MU3WM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factNKM25WIWQJN3)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factAYURJWPHAFHS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factII5UUSMLZHWD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factHETBL7IFMQT2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact7KZ4AYXVQI7F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factD2UUDYPKDZRQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factLV7SK5GDXQ2A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factPY7YBLQETJOX)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared00.factWLOLV4VFKFFR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr Shared00.factSDEXYO7SGJ2T))⟩
-- 0011001000010000001: real-projective-three-space-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(ContractibleSpace TopologyByExample.Wild.WRP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WRP3) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WRP3) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WRP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WRP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WRP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WRP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WRP3)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WRP3) := ⟨factLIWE4XRPTMTS, fact7I5546SJNKGF, fact5KYSZIYOSYJX, factPL7KLLYJSE4W, factTI27GJ3C6SBJ, factW52QMWNTIVUT, factSL5YRYQIV6PG, factLNIN3F47H45Q, factCTFPJDY3PPYV, factHXIM4EDX7OEL, factVSO7MZW54Y3F, factSVZ3GOF7P5T4, factCWTDJHIQKCEM, factFAPCBIFF2MUA, fact2BO7WS7PHSTX, factSBDOQDCWWV6E, factSUFIPX6TMEDK, factCMFQGTK7EHT5, factDXYCHJPN53O4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow (TopologyByExample.Wild.WRP3) = (fun i ↦ (264268 : Nat).testBit i.val) :=
  Core.mk_realises 264268 (dec_false factLIWE4XRPTMTS) (dec_false fact7I5546SJNKGF) (dec_true fact5KYSZIYOSYJX) (dec_true factPL7KLLYJSE4W) (dec_false factTI27GJ3C6SBJ) (dec_false factW52QMWNTIVUT) (dec_true factSL5YRYQIV6PG) (dec_false factLNIN3F47H45Q) (dec_false factCTFPJDY3PPYV) (dec_false factHXIM4EDX7OEL) (dec_false factVSO7MZW54Y3F) (dec_true factSVZ3GOF7P5T4) (dec_false factCWTDJHIQKCEM) (dec_false factFAPCBIFF2MUA) (dec_false fact2BO7WS7PHSTX) (dec_false factSBDOQDCWWV6E) (dec_false factSUFIPX6TMEDK) (dec_false factCMFQGTK7EHT5) (dec_true factDXYCHJPN53O4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264268 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WRP3), inferInstance, ⟨factLD6A3ZBEJI3K, factIR3ACFGLSIAC, fact5M5T3DBMTIQ7⟩, realises34⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WRP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WRP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factLD6A3ZBEJI3K), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factIR3ACFGLSIAC), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5M5T3DBMTIQ7)⟩, Core.mk_realises 264268 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factLIWE4XRPTMTS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact7I5546SJNKGF)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5KYSZIYOSYJX)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factPL7KLLYJSE4W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factTI27GJ3C6SBJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factW52QMWNTIVUT)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factSL5YRYQIV6PG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factLNIN3F47H45Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factCTFPJDY3PPYV)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factHXIM4EDX7OEL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factVSO7MZW54Y3F)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factSVZ3GOF7P5T4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factCWTDJHIQKCEM)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factFAPCBIFF2MUA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact2BO7WS7PHSTX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factSBDOQDCWWV6E)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factSUFIPX6TMEDK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factCMFQGTK7EHT5)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factDXYCHJPN53O4))⟩
-- 0000110000010000001: klein-bottle-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(ContractibleSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle.Single)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle.Single) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Single) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Single)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Single) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Single)) ∧ (¬(Subsingleton TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle.Single)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Single)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Single) := ⟨factIHLRVEBJDRNW, factWF5AVMYSCCIH, factV4UMQZGVEKJ2, factBHBO5NUJ7MNP, factSYNJZ6Z2LHUH, factOD3JW72SYTBR, factV6U4Y3GISJMO, factUBNKH5EEU32B, factINFX6LVT5OZI, factTT6GWYEMP55F, fact5KAHE7HCP4Y3, factPE6M2T7ICMMO, factBZYAAPKOHGWE, fact337NLGSUV4DO, factMOA2SVMWQYJY, fact26BIBLABAD74, factCQNNQVJHRLR3, factTUFV63PWLNJ6, factCWAAXDX55LZB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow (TopologyByExample.CWKleinBottle.Single) = (fun i ↦ (264240 : Nat).testBit i.val) :=
  Core.mk_realises 264240 (dec_false factIHLRVEBJDRNW) (dec_false factWF5AVMYSCCIH) (dec_false factV4UMQZGVEKJ2) (dec_false factBHBO5NUJ7MNP) (dec_true factSYNJZ6Z2LHUH) (dec_true factOD3JW72SYTBR) (dec_false factV6U4Y3GISJMO) (dec_false factUBNKH5EEU32B) (dec_false factINFX6LVT5OZI) (dec_false factTT6GWYEMP55F) (dec_false fact5KAHE7HCP4Y3) (dec_true factPE6M2T7ICMMO) (dec_false factBZYAAPKOHGWE) (dec_false fact337NLGSUV4DO) (dec_false factMOA2SVMWQYJY) (dec_false fact26BIBLABAD74) (dec_false factCQNNQVJHRLR3) (dec_false factTUFV63PWLNJ6) (dec_true factCWAAXDX55LZB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (264240 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle.Single), inferInstance, ⟨factR4ZFZCJMLRIE, factPANY3WRK2KMQ, factZLRE4TSFDHJQ⟩, realises50⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle.Single)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle.Single), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factR4ZFZCJMLRIE), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factPANY3WRK2KMQ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factZLRE4TSFDHJQ)⟩, Core.mk_realises 264240 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factIHLRVEBJDRNW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factWF5AVMYSCCIH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factV4UMQZGVEKJ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factBHBO5NUJ7MNP)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factSYNJZ6Z2LHUH)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factOD3JW72SYTBR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factV6U4Y3GISJMO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factUBNKH5EEU32B)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factINFX6LVT5OZI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factTT6GWYEMP55F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr fact5KAHE7HCP4Y3)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factPE6M2T7ICMMO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factBZYAAPKOHGWE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact337NLGSUV4DO)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factMOA2SVMWQYJY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact26BIBLABAD74)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factCQNNQVJHRLR3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factTUFV63PWLNJ6)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factCWAAXDX55LZB))⟩
-- 0000110000010000000: klein-bottle-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness66 : (¬(ContractibleSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle.Double)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle.Double) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Double) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Double)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Double) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Double)) ∧ (¬(Subsingleton TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Double)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Double)) := ⟨factVZNBFQMWT2B6, factKEDL67J5TSHY, factVHGJNHWDV2QZ, fact3ULQWDUDM23A, factSE2NRSB2MMBG, factGBE2YX373Z6S, factSY34IKZQ2M4D, factAXA3W3BP247F, factXFMXV5U7LEDR, fact7RFFL3QBAWOG, factA62CBT256VOP, factW2Z5XTDHIPBE, factOKH3VNBNFRFD, factQ6TSN3CKWGBL, factIXCMO34QSGJ2, factR22JQZHHWHHB, factFD6YMXR6FY3K, factMSPOBDDIRHD4, factGGDHVBDK4YPL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises66 : Core.studyRow (TopologyByExample.CWKleinBottle.Double) = (fun i ↦ (2096 : Nat).testBit i.val) :=
  Core.mk_realises 2096 (dec_false factVZNBFQMWT2B6) (dec_false factKEDL67J5TSHY) (dec_false factVHGJNHWDV2QZ) (dec_false fact3ULQWDUDM23A) (dec_true factSE2NRSB2MMBG) (dec_true factGBE2YX373Z6S) (dec_false factSY34IKZQ2M4D) (dec_false factAXA3W3BP247F) (dec_false factXFMXV5U7LEDR) (dec_false fact7RFFL3QBAWOG) (dec_false factA62CBT256VOP) (dec_true factW2Z5XTDHIPBE) (dec_false factOKH3VNBNFRFD) (dec_false factQ6TSN3CKWGBL) (dec_false factIXCMO34QSGJ2) (dec_false factR22JQZHHWHHB) (dec_false factFD6YMXR6FY3K) (dec_false factMSPOBDDIRHD4) (dec_false factGGDHVBDK4YPL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow66 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2096 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle.Double), inferInstance, ⟨factFZCHEIRKU2VE, factEOD5HC3IBC25, fact5W624Q6LBNT2⟩, realises66⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle.Double)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle.Double), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factFZCHEIRKU2VE), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factEOD5HC3IBC25), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact5W624Q6LBNT2)⟩, Core.mk_realises 2096 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factVZNBFQMWT2B6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factKEDL67J5TSHY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factVHGJNHWDV2QZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3ULQWDUDM23A)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factSE2NRSB2MMBG)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factGBE2YX373Z6S)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factSY34IKZQ2M4D)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factAXA3W3BP247F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factXFMXV5U7LEDR)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact7RFFL3QBAWOG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factA62CBT256VOP)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factW2Z5XTDHIPBE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factOKH3VNBNFRFD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factQ6TSN3CKWGBL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factIXCMO34QSGJ2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factR22JQZHHWHHB)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFD6YMXR6FY3K)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr factMSPOBDDIRHD4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factGGDHVBDK4YPL))⟩
-- 0011000000010000010: sphere-cross-rp3-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (¬(ContractibleSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(SimplyConnectedSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval))) := ⟨factG22ELTJO5DLU, factT6KJE4D7HOHT, factERUXDRZ4GXXF, factEPY6HUN2STM4, fact3HIOUWRUHFXG, factRE7CFTNNFKD2, factDPPWONVLGTET, factFE7KQLY3N4XY, factCOVOF6A4LAXH, fact4BY7SGQGKIVZ, factJOFRJT2OMRWF, factEK2UW62Z7SIY, factNXKGK5WZYWBT, factAAN2WM27P2W3, factYWNWYU66YHPL, fact7MOLJZN43GOS, factKXRJ4CVIQMKP, factP2LAEAAU5I3T, fact35FZF2E6SFHR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) = (fun i ↦ (133132 : Nat).testBit i.val) :=
  Core.mk_realises 133132 (dec_false factG22ELTJO5DLU) (dec_false factT6KJE4D7HOHT) (dec_true factERUXDRZ4GXXF) (dec_true factEPY6HUN2STM4) (dec_false fact3HIOUWRUHFXG) (dec_false factRE7CFTNNFKD2) (dec_false factDPPWONVLGTET) (dec_false factFE7KQLY3N4XY) (dec_false factCOVOF6A4LAXH) (dec_false fact4BY7SGQGKIVZ) (dec_false factJOFRJT2OMRWF) (dec_true factEK2UW62Z7SIY) (dec_false factNXKGK5WZYWBT) (dec_false factAAN2WM27P2W3) (dec_false factYWNWYU66YHPL) (dec_false fact7MOLJZN43GOS) (dec_false factKXRJ4CVIQMKP) (dec_true factP2LAEAAU5I3T) (dec_false fact35FZF2E6SFHR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (133132 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ⟨fact4CBLHEACH25L, factTAGWZ4HW2QGP, factYPRS5YYVCYQC⟩, realises82⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact4CBLHEACH25L), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factTAGWZ4HW2QGP), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factYPRS5YYVCYQC)⟩, Core.mk_realises 133132 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factG22ELTJO5DLU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factT6KJE4D7HOHT)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factERUXDRZ4GXXF)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factEPY6HUN2STM4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact3HIOUWRUHFXG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factRE7CFTNNFKD2)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factDPPWONVLGTET)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factFE7KQLY3N4XY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factCOVOF6A4LAXH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact4BY7SGQGKIVZ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factJOFRJT2OMRWF)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factEK2UW62Z7SIY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factNXKGK5WZYWBT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factAAN2WM27P2W3)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factYWNWYU66YHPL)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact7MOLJZN43GOS)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factKXRJ4CVIQMKP)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factP2LAEAAU5I3T)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact35FZF2E6SFHR))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
