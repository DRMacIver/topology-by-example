/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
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
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinHomology
public import TopologyByExample.Spaces.CWKleinMotion
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWRP2Antipodal
public import TopologyByExample.Theorems.CWSphereObstruction
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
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
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared00
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem factYLJMLOZTVLK4 : TopologyByExample.AbelianFundamentalGroupSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (Circle)))
theorem fact4CHUTI2GBRTX : ¬(TopologyByExample.TrivialFirstHomologySpace Circle) := TopologyByExample.CWManifolds.circle_not_trivialFirstHomology
theorem fact3CRPV7TX6EO2 : ¬(TopologyByExample.AcyclicSpace Circle) :=
  propLogicHSOW4744KAQM _ _ fact4CHUTI2GBRTX (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (Circle)))
theorem factTSC4N3S2LMXY : TopologyByExample.InjectivelyPathConnectedSpace Circle := TopologyByExample.injectivelyPathConnectedSpace_circle
theorem factSKJGDFVVHLU5 : TopologyByExample.AsphericalSpace Circle := TopologyByExample.CWManifolds.circle_aspherical
theorem factO3ML7JGPAGWD : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact4KY3B2TUSJY7 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factTSC4N3S2LMXY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7IOEVKABKI3D : PreconnectedSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact4KY3B2TUSJY7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact5BF4YIWU5KYP : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact4GQDWPDDYQYM : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem factZBOTCV46LJ37 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem factZKEDKUGDAHOB : ¬(TopologyByExample.FiniteFundamentalGroupSpace Circle) := TopologyByExample.CWManifolds.circle_not_finiteFundamentalGroup
theorem factMPOZHKJOSQ6I : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogicEQZXJHKU5NX6 _ _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 fact4GQDWPDDYQYM (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h17 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h17
theorem fact346XHJ7BJDIW : ¬(Subsingleton Circle) :=
  have _h18 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicBTI3WTX5LYSO _ _ fact5BF4YIWU5KYP (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem factOKAXLSZNSLYC : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogicZZGHTQPGM6GV _ _ _ factUGFSLWTW37TR fact346XHJ7BJDIW (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem factXZ64NSC37FKI : TopologyByExample.AdmitsHSpaceStructure Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (Circle)))
theorem factBKJEVG7OKWW4 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogicZZGHTQPGM6GV _ _ _ factUGFSLWTW37TR fact346XHJ7BJDIW (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact3YBNUIIUYUH2 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factO3ML7JGPAGWD (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem factK6TBV6VPJPSI : LocallyCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem factQQKGVP34JPFB : ¬(TopologyByExample.RationallyAcyclicSpace Circle) :=
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact3GL43PISXF6E : ¬(SimplyConnectedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factZKEDKUGDAHOB (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Circle)))
theorem factUPOOCH7WGC35 : TopologyByExample.TorsionFreeFundamentalGroupSpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeFundamentalGroup
theorem factUEK2IZJ7HCXW : TopologyByExample.TorsionFreeHomologySpace Circle := TopologyByExample.CWManifolds.circle_torsionFreeHomology
theorem factJQRUY7IQQQHN : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_admitsTopologicalGroupStructure
theorem factCV7A7ZRRN2A2 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factJQRUY7IQQQHN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNUI6SG3HHH2A : Nonempty TopologyByExample.RealProjectiveThreeSpace := by
  have h37 : Nonempty TopologyByExample.RealProjectiveThreeSpace := inferInstance
  exact h37
theorem fact4THJKXAOWZZC : TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  have _h36 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h38 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicDQ53D6FEWALC _ _ _ factYLJMLOZTVLK4 factCV7A7ZRRN2A2 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factVJUIAUXGQBT2 : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) := TopologyByExample.circleCrossRP3_not_rationallyAcyclic
theorem factLWHHIWPB6JZ6 : ¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicHSOW4744KAQM _ _ factVJUIAUXGQBT2 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
theorem fact7UF5BDYYGYVS : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_aspherical
theorem fact43S35JWM7VOV : ¬(TopologyByExample.AsphericalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h43 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h44 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ fact7UF5BDYYGYVS («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factCMK3MUC3PON2 : CompactSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_compactSpace
theorem factFD3N6IJLTPJW : CompactSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ factZDGZINGKFVX6 factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factEOVXA6H2M5J7 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.CWManifolds.realProjectiveThreeSpace_pathConnectedSpace)
theorem fact7IKDMCZRLJ7K : PreconnectedSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factEOVXA6H2M5J7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factUJ2FGNPIJXXQ : PreconnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ fact7IOEVKABKI3D fact7IKDMCZRLJ7K (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact7VSEKMXGX7ET : ¬(ContractibleSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicHSOW4744KAQM _ _ factVJUIAUXGQBT2 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (Circle × TopologyByExample.RealProjectiveThreeSpace)))
theorem factGLAI7NN7NWMU : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_cwComplexSpace
theorem fact6CGHTAIB3EUG : TopologyByExample.CWComplexSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ factBWDBZK2R3JOV factGLAI7NN7NWMU factK6TBV6VPJPSI («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factLAK6VNNGUWKS : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_dimAtMostOne
theorem factET2DINIOVTPZ : ¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h57 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h58 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ factLAK6VNNGUWKS («conditional_rule.product-dim-at-most-one-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact5P2LCLY2HBDO : ¬(DiscreteTopology (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h61 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicAHLBXSEGHYIE _ _ factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factMSF3FKZ4HRKU : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.circleCrossRP3_eulerCharacteristicZero
theorem factMY6GFVKQ7P5N : ¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h64 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h65 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogic5AHXCUDKUIYD _ _ _ factZKEDKUGDAHOB («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factOWBWAB5653KC : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_stronglyLocallyHomogeneous
theorem factXHNHUL3WBL6D : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factOWBWAB5653KC (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factKXQRTE5POGLN : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factXHNHUL3WBL6D factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact6BMA7HFHNBO5 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicB6XQEAJICZUX _ _ _ factMPOZHKJOSQ6I factKXQRTE5POGLN (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact4KJ36Y6Q4S6S : ¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogicGLM7WZDV2DA5 _ _ _ factOKAXLSZNSLYC («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factQ5X6QQZBTMRZ : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectiveThreeSpace :=
  propLogic2ONNXVYZFURY _ _ factJQRUY7IQQQHN (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factLZR3LDBFZBRH : TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicDQ53D6FEWALC _ _ _ factXZ64NSC37FKI factQ5X6QQZBTMRZ («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factPF3H7LZM2YW7 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h80 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h81 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicGLM7WZDV2DA5 _ _ _ factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factXIBMZYF5EEVK : ¬(SimplyConnectedSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  propLogic5AHXCUDKUIYD _ _ _ fact3GL43PISXF6E («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem fact6SGH6676X5FU : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
theorem factPFM3OJ6UVIWN : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h86 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h87 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicOANGXDX5MQHV _ _ _ fact6SGH6676X5FU («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factCDZ7VQJEU7NH : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_torsionFreeHomology
theorem factMDZGYL2V5TIQ : ¬(TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h90 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h91 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicJWH3GYU5KA63 _ _ _ factCDZ7VQJEU7NH («conditional_rule.product-torsion-free-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factD4DNL65NNGIN : ¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
  have _h94 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h95 : Nonempty TopologyByExample.RealProjectiveThreeSpace := conditionNUI6SG3HHH2A
  propLogicGLM7WZDV2DA5 _ _ _ fact4CHUTI2GBRTX («conditional_rule.product-trivial-first-homology-reflects» (X := (Circle)) (Y := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factALYPEDYDN2GA : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_abelianFundamentalGroupSpace
theorem factENDJHKQMTT5H : CompactSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.compactSpace
theorem factMVSDDE3ONHXI : TopologyByExample.PathPreconnectedSpace TopologyByExample.FigureEight := inferInstance
theorem factFOHRTKCH4RWN : PreconnectedSpace TopologyByExample.FigureEight :=
  propLogicOVQ5B3QYRHE2 _ _ factMVSDDE3ONHXI (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FigureEight)))
theorem fact3EHPIHFNVQMT : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_rationallyAcyclicSpace
theorem factWC53HGOZJB66 : ¬(ContractibleSpace TopologyByExample.FigureEight) :=
  propLogicHSOW4744KAQM _ _ fact3EHPIHFNVQMT (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.FigureEight)))
theorem factBCQQABHE4A3O : TopologyByExample.CWComplexSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.cwComplexSpace
theorem factV723UHJSJHBQ : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_finiteFundamentalGroupSpace
theorem factZSCHLDHA7DCB : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FigureEight := TopologyByExample.FigureEight.finitelyManyOrbitsSpace
theorem factLFLAOEM6L7OI : ¬(TopologyByExample.FixedPointProperty TopologyByExample.FigureEight) := TopologyByExample.FigureEight.not_fixedPointProperty
theorem factS7FW6IVVS4OJ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.FigureEight) :=
  propLogic7P4VMALEVM6E _ _ _ factMVSDDE3ONHXI factALYPEDYDN2GA (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)))
theorem factBSQKWAX7RABN : ¬(SimplyConnectedSpace TopologyByExample.FigureEight) :=
  propLogicBTI3WTX5LYSO _ _ factALYPEDYDN2GA (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.FigureEight)))
theorem factHOG3IFCTAHDH : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.cwComplexSpace
theorem factHNXDTAKJEAQC : CompactSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.compact
theorem factQPLD6XAFR64L : PreconnectedSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.connected
theorem factWT2YFFURK2JM : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.aspherical
theorem fact3CINEBFN4YPN : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle) := TopologyByExample.CWKleinBottle.not_torsionFreeHomology
theorem fact7O6OG5K6MFOM : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle) :=
  propLogicCX6NTT4M36EU _ _ _ _ _ _ factHOG3IFCTAHDH factHNXDTAKJEAQC factQPLD6XAFR64L factWT2YFFURK2JM fact3CINEBFN4YPN (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
theorem factXCMCVIZVQOYU : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ fact3CINEBFN4YPN (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
theorem fact2R4CGD57AEXL : ¬(ContractibleSpace TopologyByExample.CWKleinBottle) :=
  propLogicBTI3WTX5LYSO _ _ factXCMCVIZVQOYU (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.CWKleinBottle)))
theorem factNKBSMDWN6ANG : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factHOG3IFCTAHDH factHNXDTAKJEAQC fact3CINEBFN4YPN (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle)))
theorem fact6R2AXAJOYNDB : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.euler
theorem factPZ2VKOEEC2LU : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle :=
  propLogic6OOMF226FIUI _ _ _ _ factHNXDTAKJEAQC factHOG3IFCTAHDH factWT2YFFURK2JM (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
theorem fact35IJSWHYTJHM : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPZ2VKOEEC2LU fact7O6OG5K6MFOM (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
theorem fact2LBI7YVBSTS6 : TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle := TopologyByExample.CWKleinBottle.homogeneous
theorem factH7FDJIE6I575 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle :=
  propLogicOVQ5B3QYRHE2 _ _ fact2LBI7YVBSTS6 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CWKleinBottle)))
theorem fact7HAXD3IRR433 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle) := TopologyByExample.CWKleinBottle.not_hfpp
theorem factZVEY2K4TZ2UH : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ fact7HAXD3IRR433 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CWKleinBottle)))
theorem factXFYBBV3ERK54 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CWKleinBottle :=
  propLogicIRMZMUXRMMDI _ _ _ factHOG3IFCTAHDH factQPLD6XAFR64L (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CWKleinBottle)))
theorem factYJ7BZYG7EG3Z : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle) :=
  propLogic7P4VMALEVM6E _ _ _ factXFYBBV3ERK54 fact7O6OG5K6MFOM (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle)))
theorem fact5OEPQFSACTRH : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle) :=
  propLogicMWKKQGY7A2YT _ _ fact6R2AXAJOYNDB (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CWKleinBottle)))
theorem factLJ5LDNXJ4SJW : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle) := TopologyByExample.CWKleinBottle.not_trivialFirstHomology
theorem factK2DT5MCXBK25 : ¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle) :=
  propLogicHSOW4744KAQM _ _ factLJ5LDNXJ4SJW (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.CWKleinBottle)))
theorem factTKSFZRHWMDMD : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_abelianFundamentalGroup
theorem factAKMD2UT3IPZ6 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeHomology
theorem factFZYFOWPQ7DDV : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factAKMD2UT3IPZ6 (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.RealProjectivePlane)))
theorem factKYXLUS2GD654 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical
theorem factQJQJBBB2W4F6 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem factWCEZ64E6GAFB : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem factD4KLAPUKPJTX : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem factT6AZR2K6TSDG : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factD4KLAPUKPJTX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem factS2F45YDFKYY2 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
theorem factB2Y7EOFMGUHM : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem factNGJEC4ITQDTL : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact2L4PAIR5T4GS : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_finiteFundamentalGroup
theorem factGZQINBWKNT5U : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic2ONNXVYZFURY _ _ factQJQJBBB2W4F6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem factSQI22LHU7FOE : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogicOVQ5B3QYRHE2 _ _ factGZQINBWKNT5U (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem factIJPOXKRQSJOQ : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane) := TopologyByExample.CWComplexes.realProjectivePlane_not_hSpace
theorem fact4NW5TMX3M7MA : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogicIRMZMUXRMMDI _ _ _ factB2Y7EOFMGUHM factWCEZ64E6GAFB (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem factY6QL6AWZJUFR : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
theorem factGH7UYNZHV7WM : ¬(SimplyConnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogicHSOW4744KAQM _ _ factY6QL6AWZJUFR (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectivePlane)))
theorem factORJ3H5IDQFCY : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectivePlane) := TopologyByExample.CWManifolds.realProjectivePlane_not_trivialFirstHomology
theorem factYDSX5KX3LI6Y : ¬(TopologyByExample.AcyclicSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicHSOW4744KAQM _ _ factCDZ7VQJEU7NH (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factS23SZ6FXF7IO : ¬(ContractibleSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact7UF5BDYYGYVS (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factOCPARYWET3OJ : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_eulerCharacteristicZero
theorem factULTGDLTIJFZC : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.RealProjectiveThreeSpace := TopologyByExample.CWManifolds.realProjectiveThreeSpace_finiteFundamentalGroup
theorem factNRYQRQGWKQDW : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_homeomorphismFixedPointProperty
theorem fact4Z37QLB7IGBY : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicHSOW4744KAQM _ _ factNRYQRQGWKQDW (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factQ7XVQMLE23S5 : LocallyCompactSpace TopologyByExample.RealProjectiveThreeSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factGLAI7NN7NWMU factCMK3MUC3PON2 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factNTPL772U47HB : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicMWKKQGY7A2YT _ _ factOCPARYWET3OJ (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factXUIL77Z7C7ZH : ¬(SimplyConnectedSpace TopologyByExample.RealProjectiveThreeSpace) :=
  propLogicHSOW4744KAQM _ _ fact6SGH6676X5FU (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.RealProjectiveThreeSpace)))
theorem factGMZAXFQUN576 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RealProjectiveThreeSpace) := TopologyByExample.CWManifolds.realProjectiveThreeSpace_not_trivialFirstHomology
theorem factCD4AZZ534LDA : SimplyConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_simplyConnected
theorem factXXIHMHEQH7LN : TopologyByExample.AbelianFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factCD4AZZ534LDA (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factUR6AA6RAUZ4R : ¬(TopologyByExample.RationallyAcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_rationallyAcyclic
theorem factO6OWYOJUQBUG : ¬(TopologyByExample.AcyclicSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
  propLogicHSOW4744KAQM _ _ factUR6AA6RAUZ4R (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factC3MZAY4255HO : ¬(TopologyByExample.AsphericalSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWManifolds.sphere_not_aspherical
theorem factXTNP7W7HY7WL : TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
theorem factLVLBALH3SVLA : CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.compactSpace
theorem factVLPAK6BAPRSU : TopologyByExample.PathPreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.pathPreconnectedSpace
theorem factTFDWUWKYC2IF : PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factVLPAK6BAPRSU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factC5PLLKP6UVWB : ¬(ContractibleSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.sphere_not_contractible
theorem factUT65C33GL4JN : TopologyByExample.CWComplexSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
theorem factIDIYT3MT3A3B : ¬(TopologyByExample.DimAtMostOneSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_sphere
theorem fact5XRCRCFW6LPF : ¬(∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
theorem fact62WJA2LFVZFB : ¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) :=
  propLogicHSOW4744KAQM _ _ fact5XRCRCFW6LPF (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factJLU365SRD6YD : TopologyByExample.FiniteFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factCD4AZZ534LDA (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factVO23UFJMPULX : TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic2ONNXVYZFURY _ _ factXTNP7W7HY7WL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem fact25C676OUATZB : TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogicOVQ5B3QYRHE2 _ _ factVO23UFJMPULX (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factE3CHKBTIUWY6 : ¬(TopologyByExample.FixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.PolishSpaces.sphere_not_fixedPointProperty
theorem fact2B3J67EEDRSR : ¬(TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.CWComplexes.sphere_not_hSpace
theorem factMXY3KDMXVJ5J : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
theorem factKE45BRK2RDVH : LocallyCompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogicIRMZMUXRMMDI _ _ _ factUT65C33GL4JN factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factEZ4JDBSYYZBE : TopologyByExample.TorsionFreeFundamentalGroupSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  propLogic2ONNXVYZFURY _ _ factCD4AZZ534LDA (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)))
theorem factZRO4KWCZVS77 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_abelianFundamentalGroupSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2ODRA4EEM3T5 : Nonempty TopologyByExample.ThetaGraph := by
  have h172 : Nonempty TopologyByExample.ThetaGraph := inferInstance
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h174 : Nonempty unitInterval := inferInstance
  exact h174
theorem factDKUVD54BVGRO : ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h173 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h175 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ factZRO4KWCZVS77 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem fact6NSJVAMLEK76 : CompactSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.compactSpace
theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem factJCARWZUUQLF3 : CompactSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ fact6NSJVAMLEK76 fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factKPOOWBINIIUO : PreconnectedSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.preconnectedSpace
theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem factGVHY7NVU3FFO : PreconnectedSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ factKPOOWBINIIUO factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factL5NXANCS4U4L : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.cwComplexSpace
theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem factFTXCMO6GB6A5 : LocallyCompactSpace TopologyByExample.ThetaGraph :=
  propLogicIRMZMUXRMMDI _ _ _ factL5NXANCS4U4L fact6NSJVAMLEK76 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (TopologyByExample.ThetaGraph)))
theorem factQCIRBMWFOEW2 : TopologyByExample.CWComplexSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ factL5NXANCS4U4L fact6JIIX4VPO64F factFTXCMO6GB6A5 («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factV6CVKUQOBM34 : TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph := TopologyByExample.ThetaGraph.dimAtMostOneSpace
theorem factMUXRJGST6ZOH : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThetaGraph :=
  propLogicZRZ2ZRSH7ZXC _ _ _ _ _ factL5NXANCS4U4L factKPOOWBINIIUO fact6NSJVAMLEK76 factV6CVKUQOBM34 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.ThetaGraph)))
theorem factMN22NH6JFK2S : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.ThetaGraph) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMUXRJGST6ZOH factZRO4KWCZVS77 (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem factFWYGMIL3S76X : ¬(TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h192 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h193 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ factMN22NH6JFK2S («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factXO23VWRM62AO : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThetaGraph :=
  propLogicEQZXJHKU5NX6 _ _ _ _ factL5NXANCS4U4L fact6NSJVAMLEK76 factV6CVKUQOBM34 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph)))
theorem factXFQCT3HWLR65 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem factWLOLV4VFKFFR : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ThetaGraph × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ factXO23VWRM62AO factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factLARJR3P4KT4W : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph) := TopologyByExample.ThetaGraph.not_homeomorphismFixedPointProperty
theorem factI25JIO7TJVZW : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThetaGraph) :=
  propLogicHSOW4744KAQM _ _ factLARJR3P4KT4W (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ThetaGraph)))
theorem factHETBL7IFMQT2 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.ThetaGraph × unitInterval)) :=
  propLogicGLM7WZDV2DA5 _ _ _ factI25JIO7TJVZW («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factSDEXYO7SGJ2T : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h204 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h205 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ factLARJR3P4KT4W («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factIE5UAUCQKLWQ : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.ThetaGraph) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factL5NXANCS4U4L fact6NSJVAMLEK76 factI25JIO7TJVZW (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.ThetaGraph)))
theorem factDBR3NI2MU3WM : ¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
  have _h210 : Nonempty TopologyByExample.ThetaGraph := condition2ODRA4EEM3T5
  have _h211 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ factIE5UAUCQKLWQ («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.ThetaGraph)) (Y := (unitInterval)))
theorem factRAJQR3MP2NZ7 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.ThetaGraph) :=
  propLogicHSOW4744KAQM _ _ factIE5UAUCQKLWQ (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.ThetaGraph)))
theorem factYDWKGGHGF5MC : TopologyByExample.AsphericalSpace TopologyByExample.ThetaGraph :=
  propLogic5U6MFJBCV666 _ _ _ _ _ factL5NXANCS4U4L factKPOOWBINIIUO fact6NSJVAMLEK76 factV6CVKUQOBM34 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.ThetaGraph)))
theorem factMMAVOYYWO4IX : ¬(SimplyConnectedSpace TopologyByExample.ThetaGraph) :=
  propLogicBTI3WTX5LYSO _ _ factZRO4KWCZVS77 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem factTPDJY7ZRPSHX : ¬(ContractibleSpace TopologyByExample.ThetaGraph) :=
  propLogicHSOW4744KAQM _ _ factMMAVOYYWO4IX (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.ThetaGraph)))
theorem factNLZI5QXU76M4 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThetaGraph) :=
  propLogicXS3YRDDCETVT _ _ _ _ _ _ factL5NXANCS4U4L factKPOOWBINIIUO fact6NSJVAMLEK76 factV6CVKUQOBM34 factZRO4KWCZVS77 (fun _ _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-euler-zero-implies-abelian-pi1» (X := (TopologyByExample.ThetaGraph)))
theorem factF3GI536T2UGY : TopologyByExample.PathPreconnectedSpace TopologyByExample.ThetaGraph :=
  propLogicIRMZMUXRMMDI _ _ _ factL5NXANCS4U4L factKPOOWBINIIUO (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.ThetaGraph)))
theorem factMHCNBILH5DAL : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThetaGraph) :=
  propLogic7P4VMALEVM6E _ _ _ factF3GI536T2UGY factZRO4KWCZVS77 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem factEQNVEWCXMA3V : ¬(Subsingleton TopologyByExample.ThetaGraph) :=
  propLogicBTI3WTX5LYSO _ _ factZRO4KWCZVS77 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (TopologyByExample.ThetaGraph)))
theorem factMQZSFPVR5722 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThetaGraph :=
  propLogicEQZXJHKU5NX6 _ _ _ _ factL5NXANCS4U4L fact6NSJVAMLEK76 factV6CVKUQOBM34 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.ThetaGraph)))
theorem factRXJOPXXNW3XM : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.ThetaGraph) :=
  propLogic3DQIMNLFX3L4 _ _ _ _ _ _ _ factL5NXANCS4U4L factKPOOWBINIIUO fact6NSJVAMLEK76 factV6CVKUQOBM34 factEQNVEWCXMA3V factTPDJY7ZRPSHX (fun _ _ _ _ _ h6 ↦ «conditional_rule.cw-compact-connected-dim1-trivial-h1-implies-contractible» (X := (TopologyByExample.ThetaGraph)) (h6 := h6))
theorem fact6S47UOZTHMHZ : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_admitsTopologicalGroupStructure
theorem factS5ABM5IMBJXH : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogicOVQ5B3QYRHE2 _ _ fact6S47UOZTHMHZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
theorem fact7WIP3FM56S2Q : TopologyByExample.BihomogeneousSpace TopologyByExample.ThreeSphere :=
  propLogic2ONNXVYZFURY _ _ fact6S47UOZTHMHZ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.ThreeSphere)))
theorem fact73YBSVV32TAS : CompactSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_compactSpace
theorem factXTM7XKRA2R3S : SimplyConnectedSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_simplyConnected
theorem factTINKHBCWGAGN : PreconnectedSpace TopologyByExample.ThreeSphere :=
  propLogicOVQ5B3QYRHE2 _ _ factXTM7XKRA2R3S (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.ThreeSphere)))
theorem factNN2VSXDNVNFI : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_cwComplexSpace
theorem factVYHN7PEEVW2O : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreeSphere := TopologyByExample.CWManifolds.threeSphere_stronglyLocallyHomogeneous
theorem factY45BAQX36JOL : TopologyByExample.OpenOrbitsSpace TopologyByExample.ThreeSphere :=
  propLogicOVQ5B3QYRHE2 _ _ factVYHN7PEEVW2O (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ThreeSphere)))
theorem factS2ZSXEEMJHDO : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphere :=
  propLogicILAKSUV5ZV37 _ _ _ factY45BAQX36JOL fact73YBSVV32TAS (fun _ _ ↦ «conditional_rule.open-orbits-compact-implies-finitely-many-orbits» (X := (TopologyByExample.ThreeSphere)))
theorem fact73DG5AJBGHEG : TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphere :=
  propLogic2ONNXVYZFURY _ _ fact7WIP3FM56S2Q (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.ThreeSphere)))
theorem fact2RIIFWGKD3L2 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.ThreeSphere :=
  propLogic2ONNXVYZFURY _ _ factXTM7XKRA2R3S (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.ThreeSphere)))
theorem fact3J46DJHMDNEY : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factERXVCC552O46 : TopologyByExample.AbelianFundamentalGroupSpace unitInterval := by
  first
  | infer_instance
  |
    have h248 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.AbelianFundamentalGroupSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-abelian-fundamental-group» (X := X) (h1 := h1) : TopologyByExample.AbelianFundamentalGroupSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-abelian-fundamental-group» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.AbelianFundamentalGroupSpace unitInterval)
    have h247 : TopologyByExample.AbelianFundamentalGroupSpace unitInterval := propLogicOVQ5B3QYRHE2 (TopologyByExample.AbelianFundamentalGroupSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h248
    exact h247
theorem factKUOPZWI4E7GA : ContractibleSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_contractible
theorem factVTRKYSP53DJD : TopologyByExample.AsphericalSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factKUOPZWI4E7GA (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (unitInterval)))
theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem factLZSFFNQ5REDI : TopologyByExample.GeneralizedOrderedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-go-space» (X := (unitInterval)))
theorem factP63KEP37MBU5 : TopologyByExample.FiniteFundamentalGroupSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factLZSFFNQ5REDI (fun _ ↦ «conditional_rule.go-space-implies-finite-fundamental-group» (X := (unitInterval)))
theorem factVBLXYDUTCYOT : TopologyByExample.AdmitsHSpaceStructure unitInterval := TopologyByExample.CWManifolds.unitInterval_admitsHSpaceStructure
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factWZYTKGVRDETY : TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval := by
  first
  | infer_instance
  |
    have h256 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-torsion-free-fundamental-group» (X := X) (h1 := h1) : TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-torsion-free-fundamental-group» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval)
    have h255 : TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval := propLogic2ONNXVYZFURY (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval) fact3J46DJHMDNEY h256
    exact h255
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Shared00
