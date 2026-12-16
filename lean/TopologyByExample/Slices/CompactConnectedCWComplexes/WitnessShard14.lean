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
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev spOTZVRTID6TQJ := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval
private theorem factLVJBCTU7ZSYT : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
private theorem factNU54JUMEUMW7 : ¬(Subsingleton unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLVJBCTU7ZSYT (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
private theorem factEMRU5SGVZJPA : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
private theorem factP6UGMGSTBWJO : ¬(TopologyByExample.BihomogeneousSpace unitInterval) :=
  propLogicHSOW4744KAQM _ _ factEMRU5SGVZJPA (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (unitInterval)))
private theorem factV3HTXN5P3LTO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval) :=
  propLogicHSOW4744KAQM _ _ factP6UGMGSTBWJO (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (unitInterval)))
private theorem fact22KFVVZJBSGR : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic2ONNXVYZFURY _ _ Shared01.factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
private theorem factKF2AL4FPJU77 : ContractibleSpace TopologyByExample.OscillatingCylinder := TopologyByExample.OscillatingCylinder.contractible
private theorem factS4OTOK53MTTT : SimplyConnectedSpace TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factKF2AL4FPJU77 (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factJGL3K7CYHHTF : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.OscillatingCylinder :=
  propLogicOVQ5B3QYRHE2 _ _ factS4OTOK53MTTT (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact5IRCYWSCODEU : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.OscillatingCylinder :=
  propLogicOVQ5B3QYRHE2 _ _ factS4OTOK53MTTT (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factWBBHGHONZDYK : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factS4OTOK53MTTT (fun _ ↦ «conditional_rule.simply-connected-implies-torsion-free-fundamental-group» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factI5PKOX4JU3GD : TopologyByExample.AsphericalSpace TopologyByExample.OscillatingCylinder :=
  propLogicOVQ5B3QYRHE2 _ _ factKF2AL4FPJU77 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factK6DVMDR5ZHEM : TopologyByExample.CWComplexSpace TopologyByExample.OscillatingCylinder := TopologyByExample.OscillatingCylinder.cw
private theorem factOPD5VMLW3BQV : CompactSpace TopologyByExample.OscillatingCylinder := TopologyByExample.OscillatingCylinder.compact
private theorem factUQ57AMVH4FEJ : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OscillatingCylinder :=
  propLogic7TZYYRTXJ2KD _ _ _ _ factK6DVMDR5ZHEM factOPD5VMLW3BQV factKF2AL4FPJU77 (fun _ _ _ ↦ «conditional_rule.cw-compact-contractible-implies-h-space» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factEUUS6BHEG4XJ : TopologyByExample.AcyclicSpace TopologyByExample.OscillatingCylinder :=
  propLogicOVQ5B3QYRHE2 _ _ factKF2AL4FPJU77 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factGBWCHUYN4AGB : TopologyByExample.RationallyAcyclicSpace TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factKF2AL4FPJU77 (fun _ ↦ «conditional_rule.contractible-implies-rationally-acyclic» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factGKBANIWGGDZN : TopologyByExample.TrivialFirstHomologySpace TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factEUUS6BHEG4XJ (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factRHGA2BDOM56C : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factEUUS6BHEG4XJ (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factJP7CYWBJBWDP : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.OscillatingCylinder) :=
  propLogic27A7SAUGIGCQ _ _ factGBWCHUYN4AGB (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factZN63X7NU2R5X : TopologyByExample.FixedPointProperty TopologyByExample.OscillatingCylinder :=
  propLogicHKH22KNUGCMR _ _ _ _ factK6DVMDR5ZHEM factOPD5VMLW3BQV factGBWCHUYN4AGB (fun _ _ _ ↦ «conditional_rule.cw-compact-rationally-acyclic-implies-fixed-point-property» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact2TTY4XCO255J : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OscillatingCylinder) := TopologyByExample.OscillatingCylinder.infinite_orbits
private theorem factT34QTXOAQH7W : ¬(Subsingleton TopologyByExample.OscillatingCylinder) :=
  propLogicBTI3WTX5LYSO _ _ fact2TTY4XCO255J (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factO7A5LP3ZM2FE : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.OscillatingCylinder) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factK6DVMDR5ZHEM factOPD5VMLW3BQV fact2TTY4XCO255J (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factNZ5NAB6QBF6Q : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.OscillatingCylinder) :=
  propLogicBTI3WTX5LYSO _ _ fact2TTY4XCO255J (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact232HDKUTPL3R : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OscillatingCylinder) :=
  propLogicHSOW4744KAQM _ _ factNZ5NAB6QBF6Q (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factXRA6DGJTWTCG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OscillatingCylinder) :=
  propLogicHSOW4744KAQM _ _ fact232HDKUTPL3R (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factI6VPWWUOXW52 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factZN63X7NU2R5X (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.OscillatingCylinder)))
private theorem fact4RQH7G2EMJKF : TopologyByExample.PathPreconnectedSpace TopologyByExample.OscillatingCylinder :=
  propLogic2ONNXVYZFURY _ _ factKF2AL4FPJU77 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factSJ7FSPJT7TUP : PreconnectedSpace TopologyByExample.OscillatingCylinder :=
  propLogicOVQ5B3QYRHE2 _ _ fact4RQH7G2EMJKF (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OscillatingCylinder)))
private theorem factUMUD3JKUQ2GZ : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Stick) := TopologyByExample.CWKleinBottle.Stick.homology
private theorem factD3OVVSMJEMSU : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogicHSOW4744KAQM _ _ factUMUD3JKUQ2GZ (fun _ ↦ «conditional_rule.acyclic-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factYKJXK3P2W4JY : ¬(ContractibleSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factD3OVVSMJEMSU (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factFF7D7V6JEMP6 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Stick) := TopologyByExample.CWKleinBottle.Stick.first
private theorem factPMR2OOTONE3W : ¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogicHSOW4744KAQM _ _ factFF7D7V6JEMP6 (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factFCDOXYDQUXYH : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.cw
private theorem factSGKSB6PIO5IE : CompactSpace TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.compact
private theorem factWA6MM3T4GJBD : PreconnectedSpace TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.connected
private theorem factCB6JLCOUBES7 : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.asph
private theorem factB6AX3HN7MA6V : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogicCX6NTT4M36EU _ _ _ _ _ _ factFCDOXYDQUXYH factSGKSB6PIO5IE factWA6MM3T4GJBD factCB6JLCOUBES7 factUMUD3JKUQ2GZ (fun _ _ _ _ _ ↦ «conditional_rule.cw-abelian-aspherical-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factUPDYKNWMVX5F : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle.Stick :=
  propLogic6OOMF226FIUI _ _ _ _ factSGKSB6PIO5IE factFCDOXYDQUXYH factCB6JLCOUBES7 (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factKUXLNONRR5HC : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogic4UB2S7LKD7V7 _ _ _ factUPDYKNWMVX5F factB6AX3HN7MA6V (fun _ _ ↦ «conditional_rule.finite-torsion-free-pi1-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factPQ42VHXEMURT : TopologyByExample.PathPreconnectedSpace TopologyByExample.CWKleinBottle.Stick :=
  propLogicIRMZMUXRMMDI _ _ _ factFCDOXYDQUXYH factWA6MM3T4GJBD (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factBUEIJ66K73ZX : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle.Stick) :=
  propLogic7P4VMALEVM6E _ _ _ factPQ42VHXEMURT factB6AX3HN7MA6V (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem fact353ZUXVNB7H4 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.eulerZero
private theorem factTMFFKK3DPPGC : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogicMWKKQGY7A2YT _ _ fact353ZUXVNB7H4 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factCT7PMGR5RQSY : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Stick) := TopologyByExample.CWKleinBottle.Stick.fpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4AWBGUPXRJA7 : Nonempty TopologyByExample.CWKleinBottle.Stick := by
  have h68 : Nonempty TopologyByExample.CWKleinBottle.Stick := inferInstance
  exact h68
private theorem factPU4TFXYBA4MQ : ¬(Subsingleton TopologyByExample.CWKleinBottle.Stick) :=
  have _h69 : Nonempty TopologyByExample.CWKleinBottle.Stick := condition4AWBGUPXRJA7
  propLogicBTI3WTX5LYSO _ _ factCT7PMGR5RQSY (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factJNVVAI6UQHOP : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle.Stick) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ factFCDOXYDQUXYH factSGKSB6PIO5IE factUMUD3JKUQ2GZ (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-torsion-free-homology» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factAGCHYVISAX7C : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Stick) := TopologyByExample.CWKleinBottle.Stick.not_homogeneous
private theorem factFXU2FKBU4UQJ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle.Stick) :=
  propLogicBTI3WTX5LYSO _ _ factB6AX3HN7MA6V (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-abelian-fundamental-group» (X := (TopologyByExample.CWKleinBottle.Stick)))
private theorem factBPSLIP46GARZ : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.orbits
private theorem factVFUBWVXIMKBZ : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Stick := TopologyByExample.CWKleinBottle.Stick.hfpp
private theorem factD67QJM4Q65QO : ¬(SimplyConnectedSpace TopologyByExample.Wild.PRP3) := TopologyByExample.Wild.PRP3.simply
private theorem factBFJPW36FF7SF : ¬(ContractibleSpace TopologyByExample.Wild.PRP3) :=
  propLogicHSOW4744KAQM _ _ factD67QJM4Q65QO (fun _ ↦ «conditional_rule.contractible-implies-simply-connected» (X := (TopologyByExample.Wild.PRP3)))
private theorem factJH7E2R4HQRL6 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.abelian
private theorem fact6Z6HRE5X3SAT : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.finite
private theorem fact76GNOYGU5NGT : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.cw
private theorem factZMIIORPV6ZSD : PreconnectedSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.connected
private theorem factZRM5XF6CVDO7 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PRP3 :=
  propLogicIRMZMUXRMMDI _ _ _ fact76GNOYGU5NGT factZMIIORPV6ZSD (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PRP3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWNZVK7753LUI : Nonempty TopologyByExample.Wild.PRP3 := by
  have h80 : Nonempty TopologyByExample.Wild.PRP3 := inferInstance
  exact h80
private theorem factZHZ7LSFBUXXQ : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PRP3) :=
  have _h81 : Nonempty TopologyByExample.Wild.PRP3 := conditionWNZVK7753LUI
  propLogicMRIYWJYDYRXC _ _ _ _ factZRM5XF6CVDO7 fact6Z6HRE5X3SAT factD67QJM4Q65QO (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.PRP3)))
private theorem factSD4SU4YXEZC4 : CompactSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.compact
private theorem factDCP7G3KGE5OR : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PRP3) :=
  propLogicSGO4Y4KIK3P4 _ _ _ _ factSD4SU4YXEZC4 fact76GNOYGU5NGT factZHZ7LSFBUXXQ (fun _ _ _ ↦ «conditional_rule.compact-cw-complex-aspherical-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PRP3)))
private theorem factJT2O3UMUQJPK : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.hspace
private theorem factD6UNDDQRSMNK : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PRP3 := TopologyByExample.Wild.PRP3.euler
private theorem factLYKVZ45ZGNDT : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PRP3) :=
  propLogicMWKKQGY7A2YT _ _ factD6UNDDQRSMNK (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PRP3)))
private theorem factGOZYXFBEZCQW : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PRP3) :=
  propLogicHSOW4744KAQM _ _ factLYKVZ45ZGNDT (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact5L6HK4KBL62A : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PRP3) :=
  have _h90 : Nonempty TopologyByExample.Wild.PRP3 := conditionWNZVK7753LUI
  propLogicMRIYWJYDYRXC _ _ _ _ factZRM5XF6CVDO7 factJH7E2R4HQRL6 factD67QJM4Q65QO (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.Wild.PRP3)))
private theorem factDA7UV6IBSWHN : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PRP3) :=
  propLogicMRIYWJYDYRXC _ _ _ _ factZRM5XF6CVDO7 factJH7E2R4HQRL6 factZHZ7LSFBUXXQ (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-torsion-free-homology-implies-torsion-free-fundamental-group» (X := (TopologyByExample.Wild.PRP3)))
private theorem factVNODS7B2LFRS : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PRP3) := TopologyByExample.Wild.PRP3.hfpp
private theorem factWMF2RNNJL2LE : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PRP3) :=
  propLogicHSOW4744KAQM _ _ factVNODS7B2LFRS (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact2Z7NDARO7SWH : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PRP3) := TopologyByExample.Wild.PRP3.orbits
private theorem fact5FQCX5SUPNT5 : ¬(Subsingleton TopologyByExample.Wild.PRP3) :=
  propLogicBTI3WTX5LYSO _ _ fact2Z7NDARO7SWH (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PRP3)))
private theorem fact37WPVE7VBWMJ : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PRP3) :=
  propLogicEE4JCWCB7VBZ _ _ _ _ fact76GNOYGU5NGT factSD4SU4YXEZC4 fact2Z7NDARO7SWH (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PRP3)))
private theorem factPNP33GRZSCKT : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PRP3) :=
  propLogicBTI3WTX5LYSO _ _ fact2Z7NDARO7SWH (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PRP3)))
private theorem factHIFZTBYEO7X7 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Wild.PRP3) :=
  propLogicHSOW4744KAQM _ _ factPNP33GRZSCKT (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Wild.PRP3)))
private theorem factXUADUBV52CTH : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PRP3) :=
  propLogicHSOW4744KAQM _ _ factHIFZTBYEO7X7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.Wild.PRP3)))
private theorem factOZO63OVQM4OH : ¬(ContractibleSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factC5PLLKP6UVWB («conditional_rule.product-contractible» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factYQLWNC5AROF5 : ¬(ContractibleSpace (spOTZVRTID6TQJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factOZO63OVQM4OH («conditional_rule.product-contractible» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factFBUAIL6W2B3E : SimplyConnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogicDQ53D6FEWALC _ _ _ Shared01.factCD4AZZ534LDA Shared01.factXTM7XKRA2R3S («conditional_rule.product-simply-connected» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factXKSVAGVEX7CX : SimplyConnectedSpace (spOTZVRTID6TQJ) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factFBUAIL6W2B3E Shared01.factOCJTHFF7Y6HF («conditional_rule.product-simply-connected» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLCYCLDCIIDL2 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  have h116 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := TopologyByExample.Sphere.nonempty
  exact h116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5D6R322532Z5 : Nonempty TopologyByExample.ThreeSphere := by
  have h118 : Nonempty TopologyByExample.ThreeSphere := inferInstance
  exact h118
private theorem fact3ANBKAZYT4CG : TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  have _h117 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h119 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared01.factXXIHMHEQH7LN Shared01.factS5ABM5IMBJXH («conditional_rule.product-abelian-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionXV5FCXFBGVW2 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := by
  have h122 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  let : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := h122
  have h123 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  let : Nonempty TopologyByExample.ThreeSphere := h123
  have h121 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := inferInstance
  exact h121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h125 : Nonempty unitInterval := inferInstance
  exact h125
private theorem factLRBSSDDQHZZU : TopologyByExample.AbelianFundamentalGroupSpace (spOTZVRTID6TQJ) :=
  have _h124 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h126 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ fact3ANBKAZYT4CG Shared01.factERXVCC552O46 («conditional_rule.product-abelian-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factWLLSWAD565NT : TopologyByExample.FiniteFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  have _h130 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h131 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared01.factJLU365SRD6YD Shared01.factEWYBZI7ZXZYM («conditional_rule.product-finite-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact4KEK3FBNAXA7 : TopologyByExample.FiniteFundamentalGroupSpace (spOTZVRTID6TQJ) :=
  have _h133 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h134 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factWLLSWAD565NT Shared01.factP63KEP37MBU5 («conditional_rule.product-finite-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factFLIGBHN4CM3H : TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  have _h138 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h139 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicDQ53D6FEWALC _ _ _ Shared01.factEZ4JDBSYYZBE Shared01.fact2RIIFWGKD3L2 («conditional_rule.product-torsion-free-fundamental-group» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factOLPECGA47QMH : TopologyByExample.TorsionFreeFundamentalGroupSpace (spOTZVRTID6TQJ) :=
  have _h141 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h142 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicEZ2KJRZJYXM4 _ _ _ factFLIGBHN4CM3H Shared01.factWZYTKGVRDETY («conditional_rule.product-torsion-free-fundamental-group» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factYHPLS62XS3HR : ¬(TopologyByExample.AsphericalSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  have _h146 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h147 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogic5AHXCUDKUIYD _ _ _ Shared01.factC3MZAY4255HO («conditional_rule.product-aspherical» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factE27WHBBAGMWY : ¬(TopologyByExample.AsphericalSpace (spOTZVRTID6TQJ)) :=
  have _h149 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h150 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic6X4LPGK4BAIJ _ _ _ factYHPLS62XS3HR («conditional_rule.product-aspherical» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factKGHKQ63IQW7J : ¬(TopologyByExample.AdmitsHSpaceStructure (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  propLogic5AHXCUDKUIYD _ _ _ Shared01.fact2B3J67EEDRSR («conditional_rule.product-h-space» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factGV57L7DQMUCA : ¬(TopologyByExample.AdmitsHSpaceStructure (spOTZVRTID6TQJ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factKGHKQ63IQW7J («conditional_rule.product-h-space» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factAWPBQZWC6YMF : ¬(TopologyByExample.AcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  have _h158 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h159 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factO6OWYOJUQBUG («conditional_rule.product-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem fact7KI7BUA6V362 : ¬(TopologyByExample.AcyclicSpace (spOTZVRTID6TQJ)) :=
  have _h161 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h162 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factAWPBQZWC6YMF («conditional_rule.product-acyclic-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factSLCJG2IXUIWO : ¬(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  have _h166 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h167 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factUR6AA6RAUZ4R («conditional_rule.product-rationally-acyclic-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factN6242FPMXXWY : ¬(TopologyByExample.RationallyAcyclicSpace (spOTZVRTID6TQJ)) :=
  have _h169 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h170 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factSLCJG2IXUIWO («conditional_rule.product-rationally-acyclic-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factDRLWKI24JMUC : TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogic2ONNXVYZFURY _ _ factFBUAIL6W2B3E (fun _ ↦ «conditional_rule.simply-connected-implies-trivial-first-homology» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)))
private theorem factU4LTNNUOQ6GH : TopologyByExample.TrivialFirstHomologySpace (spOTZVRTID6TQJ) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared01.factKUOPZWI4E7GA factDRLWKI24JMUC («conditional_rule.product-trivial-first-homology-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factSMRLNG3NHN4C : TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := TopologyByExample.SphereManifolds.ThreeSphere.productHomology
private theorem factO77B36LWO2LX : TopologyByExample.TorsionFreeHomologySpace (spOTZVRTID6TQJ) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared01.factKUOPZWI4E7GA factSMRLNG3NHN4C («conditional_rule.product-torsion-free-homology-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factU2LT2SVPF45R : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := TopologyByExample.SphereManifolds.ThreeSphere.eulerProduct
private theorem fact2A7J5GWAW6LD : TopologyByExample.EulerCharacteristicZeroSpace (spOTZVRTID6TQJ) :=
  propLogic2GVN6KGNMK5H _ _ _ _ _ Shared01.factKUOPZWI4E7GA factU2LT2SVPF45R («conditional_rule.product-euler-characteristic-zero-contractible-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem fact6ERIQZCZORAE : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factE3CHKBTIUWY6 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factBWP2N3T6FBXI : ¬(TopologyByExample.FixedPointProperty (spOTZVRTID6TQJ)) :=
  propLogicNACS6WE5I6RT _ _ _ fact6ERIQZCZORAE («conditional_rule.product-not-fixed-point-property-clauses» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factYVTGIKQDUCVK : ¬(DiscreteTopology (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  have _h187 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicAHLBXSEGHYIE _ _ Shared01.fact62WJA2LFVZFB («conditional_rule.product-discrete-first-factor» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factAXN7SKSGNBOG : ¬(DiscreteTopology (spOTZVRTID6TQJ)) :=
  have _h189 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicFMFBO3QBI4TO _ _ factYVTGIKQDUCVK («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factVFOLXLOMB2TE : ¬(Subsingleton (spOTZVRTID6TQJ)) :=
  propLogicBTI3WTX5LYSO _ _ factAXN7SKSGNBOG (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (spOTZVRTID6TQJ)))
private theorem factDXHTMNE4ZO3W : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  have _h194 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h195 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factIDIYT3MT3A3B («conditional_rule.product-dim-at-most-one-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factMJWO5KOAZSNJ : ¬(TopologyByExample.DimAtMostOneSpace (spOTZVRTID6TQJ)) :=
  have _h197 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h198 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factDXHTMNE4ZO3W («conditional_rule.product-dim-at-most-one-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factL3QJU75IGB6F : ¬(TopologyByExample.HomogeneousSpace (spOTZVRTID6TQJ)) := TopologyByExample.SphereManifolds.ThreeSphere.cylinder
private theorem factWSU4SY2JDYLL : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spOTZVRTID6TQJ)) :=
  propLogicHSOW4744KAQM _ _ factGV57L7DQMUCA (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (spOTZVRTID6TQJ)))
private theorem fact2QOVL2LHY3JP : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.fact25C676OUATZB Shared01.factS2ZSXEEMJHDO (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factA5JL7LTRESFH : TopologyByExample.FinitelyManyOrbitsSpace (spOTZVRTID6TQJ) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2QOVL2LHY3JP Shared01.factXFQCT3HWLR65 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factQEOQHV4TFH5O : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) :=
  have _h208 : Nonempty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := conditionLCYCLDCIIDL2
  have _h209 : Nonempty TopologyByExample.ThreeSphere := condition5D6R322532Z5
  propLogicGLM7WZDV2DA5 _ _ _ Shared01.factMXY3KDMXVJ5J («conditional_rule.product-hfpp-reflects» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factHHHTL3V4XBXW : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spOTZVRTID6TQJ)) :=
  have _h211 : Nonempty (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) := conditionXV5FCXFBGVW2
  have _h212 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicNACS6WE5I6RT _ _ _ factQEOQHV4TFH5O («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factAFQ5E4WV4CGI : TopologyByExample.CWComplexSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogicAOTHPQLZEUFV _ _ _ _ _ Shared01.factUT65C33GL4JN Shared01.factNN2VSXDNVNFI Shared01.factKE45BRK2RDVH («conditional_rule.product-cw-complex-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factDRH37HYOPWKQ : LocallyCompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factKE45BRK2RDVH Shared01.factD34O6N5MV6WI (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factLXGQVVFJFKKS : TopologyByExample.CWComplexSpace (spOTZVRTID6TQJ) :=
  propLogicBFMJ4MU7PTHM _ _ _ _ _ factAFQ5E4WV4CGI Shared01.fact6JIIX4VPO64F factDRH37HYOPWKQ («conditional_rule.product-cw-complex-locally-compact» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factTKOXITMXADLA : PreconnectedSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factTFDWUWKYC2IF Shared01.factTINKHBCWGAGN (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factDNHCFUEKDKEQ : PreconnectedSpace (spOTZVRTID6TQJ) :=
  propLogicNA4FZDH3CX7X _ _ _ factTKOXITMXADLA Shared01.factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
private theorem factRZAT4ZMPZL7N : CompactSpace (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) :=
  propLogicB6XQEAJICZUX _ _ _ Shared01.factLVLBALH3SVLA Shared01.fact73YBSVV32TAS (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) (Y := (TopologyByExample.ThreeSphere)))
private theorem factHB44ZPREPOL4 : CompactSpace (spOTZVRTID6TQJ) :=
  propLogicNA4FZDH3CX7X _ _ _ factRZAT4ZMPZL7N Shared01.fact4WUNBJAIIFDP (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere)) (Y := (unitInterval)))
-- 1111111111101010011: unit-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (ContractibleSpace unitInterval) ∧ (SimplyConnectedSpace unitInterval) ∧ (TopologyByExample.AbelianFundamentalGroupSpace unitInterval) ∧ (TopologyByExample.FiniteFundamentalGroupSpace unitInterval) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace unitInterval) ∧ (TopologyByExample.AsphericalSpace unitInterval) ∧ (TopologyByExample.AdmitsHSpaceStructure unitInterval) ∧ (TopologyByExample.AcyclicSpace unitInterval) ∧ (TopologyByExample.RationallyAcyclicSpace unitInterval) ∧ (TopologyByExample.TrivialFirstHomologySpace unitInterval) ∧ (TopologyByExample.TorsionFreeHomologySpace unitInterval) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace unitInterval)) ∧ (TopologyByExample.FixedPointProperty unitInterval) ∧ (¬(Subsingleton unitInterval)) ∧ (TopologyByExample.DimAtMostOneSpace unitInterval) ∧ (¬(TopologyByExample.HomogeneousSpace unitInterval)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure unitInterval)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace unitInterval) ∧ (TopologyByExample.HomeomorphismFixedPointProperty unitInterval) := ⟨Shared01.factKUOPZWI4E7GA, Shared01.factOCJTHFF7Y6HF, Shared01.factERXVCC552O46, Shared01.factP63KEP37MBU5, Shared01.factWZYTKGVRDETY, Shared01.factVTRKYSP53DJD, Shared01.factVBLXYDUTCYOT, Shared01.factOKLAA7CBCLRY, Shared01.factPBYDCH2OKAYR, Shared01.factAXCPW6GDAWAS, Shared01.fact72EY3N6E63R5, Shared01.factBFEQHTSZOIDB, Shared01.factIVXFGWZB3ELY, factNU54JUMEUMW7, Shared01.factDQ6VXZR7LGYD, factEMRU5SGVZJPA, factV3HTXN5P3LTO, Shared01.factXFQCT3HWLR65, fact22KFVVZJBSGR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (unitInterval) = (fun i ↦ (415743 : Nat).testBit i.val) :=
  Core.mk_realises 415743 (dec_true Shared01.factKUOPZWI4E7GA) (dec_true Shared01.factOCJTHFF7Y6HF) (dec_true Shared01.factERXVCC552O46) (dec_true Shared01.factP63KEP37MBU5) (dec_true Shared01.factWZYTKGVRDETY) (dec_true Shared01.factVTRKYSP53DJD) (dec_true Shared01.factVBLXYDUTCYOT) (dec_true Shared01.factOKLAA7CBCLRY) (dec_true Shared01.factPBYDCH2OKAYR) (dec_true Shared01.factAXCPW6GDAWAS) (dec_true Shared01.fact72EY3N6E63R5) (dec_false Shared01.factBFEQHTSZOIDB) (dec_true Shared01.factIVXFGWZB3ELY) (dec_false factNU54JUMEUMW7) (dec_true Shared01.factDQ6VXZR7LGYD) (dec_false factEMRU5SGVZJPA) (dec_false factV3HTXN5P3LTO) (dec_true Shared01.factXFQCT3HWLR65) (dec_true fact22KFVVZJBSGR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (415743 : Nat).testBit i.val) := by
  first
  | exact ⟨(unitInterval), inferInstance, ⟨Shared01.fact6JIIX4VPO64F, Shared01.factS4LGU2DRFLIA, Shared01.fact4WUNBJAIIFDP⟩, realises14⟩
  | let smallEquiv := (equivShrink.{0} (unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr Shared01.fact6JIIX4VPO64F), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.factS4LGU2DRFLIA), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr Shared01.fact4WUNBJAIIFDP)⟩, Core.mk_realises 415743 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr Shared01.factKUOPZWI4E7GA)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr Shared01.factOCJTHFF7Y6HF)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factERXVCC552O46)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factP63KEP37MBU5)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr Shared01.factWZYTKGVRDETY)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr Shared01.factVTRKYSP53DJD)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr Shared01.factVBLXYDUTCYOT)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr Shared01.factOKLAA7CBCLRY)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr Shared01.factPBYDCH2OKAYR)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr Shared01.factAXCPW6GDAWAS)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr Shared01.fact72EY3N6E63R5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr Shared01.factBFEQHTSZOIDB)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr Shared01.factIVXFGWZB3ELY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factNU54JUMEUMW7)) (dec_true ((TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph).mpr Shared01.factDQ6VXZR7LGYD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factEMRU5SGVZJPA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factV3HTXN5P3LTO)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr Shared01.factXFQCT3HWLR65)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact22KFVVZJBSGR))⟩
-- 1111111111101000001: oscillating-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (ContractibleSpace TopologyByExample.OscillatingCylinder) ∧ (SimplyConnectedSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.AcyclicSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.RationallyAcyclicSpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.TrivialFirstHomologySpace TopologyByExample.OscillatingCylinder) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.OscillatingCylinder) ∧ (¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.OscillatingCylinder)) ∧ (TopologyByExample.FixedPointProperty TopologyByExample.OscillatingCylinder) ∧ (¬(Subsingleton TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.OscillatingCylinder)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OscillatingCylinder)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OscillatingCylinder) := ⟨factKF2AL4FPJU77, factS4OTOK53MTTT, factJGL3K7CYHHTF, fact5IRCYWSCODEU, factWBBHGHONZDYK, factI5PKOX4JU3GD, factUQ57AMVH4FEJ, factEUUS6BHEG4XJ, factGBWCHUYN4AGB, factGKBANIWGGDZN, factRHGA2BDOM56C, factJP7CYWBJBWDP, factZN63X7NU2R5X, factT34QTXOAQH7W, factO7A5LP3ZM2FE, factNZ5NAB6QBF6Q, factXRA6DGJTWTCG, fact2TTY4XCO255J, factI6VPWWUOXW52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow (TopologyByExample.OscillatingCylinder) = (fun i ↦ (268287 : Nat).testBit i.val) :=
  Core.mk_realises 268287 (dec_true factKF2AL4FPJU77) (dec_true factS4OTOK53MTTT) (dec_true factJGL3K7CYHHTF) (dec_true fact5IRCYWSCODEU) (dec_true factWBBHGHONZDYK) (dec_true factI5PKOX4JU3GD) (dec_true factUQ57AMVH4FEJ) (dec_true factEUUS6BHEG4XJ) (dec_true factGBWCHUYN4AGB) (dec_true factGKBANIWGGDZN) (dec_true factRHGA2BDOM56C) (dec_false factJP7CYWBJBWDP) (dec_true factZN63X7NU2R5X) (dec_false factT34QTXOAQH7W) (dec_false factO7A5LP3ZM2FE) (dec_false factNZ5NAB6QBF6Q) (dec_false factXRA6DGJTWTCG) (dec_false fact2TTY4XCO255J) (dec_true factI6VPWWUOXW52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (268287 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.OscillatingCylinder), inferInstance, ⟨factK6DVMDR5ZHEM, factSJ7FSPJT7TUP, factOPD5VMLW3BQV⟩, realises30⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.OscillatingCylinder)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.OscillatingCylinder), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factK6DVMDR5ZHEM), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factSJ7FSPJT7TUP), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factOPD5VMLW3BQV)⟩, Core.mk_realises 268287 (dec_true ((TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph).mpr factKF2AL4FPJU77)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factS4OTOK53MTTT)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factJGL3K7CYHHTF)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact5IRCYWSCODEU)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factWBBHGHONZDYK)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factI5PKOX4JU3GD)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factUQ57AMVH4FEJ)) (dec_true ((TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph).mpr factEUUS6BHEG4XJ)) (dec_true ((TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph).mpr factGBWCHUYN4AGB)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factGKBANIWGGDZN)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factRHGA2BDOM56C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph)).mpr factJP7CYWBJBWDP)) (dec_true ((TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph).mpr factZN63X7NU2R5X)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factT34QTXOAQH7W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factO7A5LP3ZM2FE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factNZ5NAB6QBF6Q)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factXRA6DGJTWTCG)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact2TTY4XCO255J)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factI6VPWWUOXW52))⟩
-- 0000110000010000011: klein-bottle-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness46 : (¬(ContractibleSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CWKleinBottle.Stick) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Stick) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Stick)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Stick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(Subsingleton TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Stick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CWKleinBottle.Stick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Stick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Stick) := ⟨factYKJXK3P2W4JY, factPMR2OOTONE3W, factB6AX3HN7MA6V, factKUXLNONRR5HC, factUPDYKNWMVX5F, factCB6JLCOUBES7, factBUEIJ66K73ZX, factD3OVVSMJEMSU, factTMFFKK3DPPGC, factFF7D7V6JEMP6, factUMUD3JKUQ2GZ, fact353ZUXVNB7H4, factCT7PMGR5RQSY, factPU4TFXYBA4MQ, factJNVVAI6UQHOP, factAGCHYVISAX7C, factFXU2FKBU4UQJ, factBPSLIP46GARZ, factVFUBWVXIMKBZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises46 : Core.studyRow (TopologyByExample.CWKleinBottle.Stick) = (fun i ↦ (395312 : Nat).testBit i.val) :=
  Core.mk_realises 395312 (dec_false factYKJXK3P2W4JY) (dec_false factPMR2OOTONE3W) (dec_false factB6AX3HN7MA6V) (dec_false factKUXLNONRR5HC) (dec_true factUPDYKNWMVX5F) (dec_true factCB6JLCOUBES7) (dec_false factBUEIJ66K73ZX) (dec_false factD3OVVSMJEMSU) (dec_false factTMFFKK3DPPGC) (dec_false factFF7D7V6JEMP6) (dec_false factUMUD3JKUQ2GZ) (dec_true fact353ZUXVNB7H4) (dec_false factCT7PMGR5RQSY) (dec_false factPU4TFXYBA4MQ) (dec_false factJNVVAI6UQHOP) (dec_false factAGCHYVISAX7C) (dec_false factFXU2FKBU4UQJ) (dec_true factBPSLIP46GARZ) (dec_true factVFUBWVXIMKBZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow46 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (395312 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CWKleinBottle.Stick), inferInstance, ⟨factFCDOXYDQUXYH, factWA6MM3T4GJBD, factSGKSB6PIO5IE⟩, realises46⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CWKleinBottle.Stick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CWKleinBottle.Stick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factFCDOXYDQUXYH), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factWA6MM3T4GJBD), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factSGKSB6PIO5IE)⟩, Core.mk_realises 395312 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factYKJXK3P2W4JY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factPMR2OOTONE3W)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factB6AX3HN7MA6V)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factKUXLNONRR5HC)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factUPDYKNWMVX5F)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr factCB6JLCOUBES7)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factBUEIJ66K73ZX)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factD3OVVSMJEMSU)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factTMFFKK3DPPGC)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr factFF7D7V6JEMP6)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factUMUD3JKUQ2GZ)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact353ZUXVNB7H4)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factCT7PMGR5RQSY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factPU4TFXYBA4MQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factJNVVAI6UQHOP)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factAGCHYVISAX7C)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factFXU2FKBU4UQJ)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factBPSLIP46GARZ)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr factVFUBWVXIMKBZ))⟩
-- 0011001000010000000: real-projective-three-space-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(ContractibleSpace TopologyByExample.Wild.PRP3)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PRP3)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PRP3) ∧ (TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PRP3) ∧ (¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PRP3)) ∧ (TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PRP3) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PRP3)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PRP3) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PRP3)) ∧ (¬(Subsingleton TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PRP3)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PRP3)) := ⟨factBFJPW36FF7SF, factD67QJM4Q65QO, factJH7E2R4HQRL6, fact6Z6HRE5X3SAT, factZHZ7LSFBUXXQ, factDCP7G3KGE5OR, factJT2O3UMUQJPK, factGOZYXFBEZCQW, factLYKVZ45ZGNDT, fact5L6HK4KBL62A, factDA7UV6IBSWHN, factD6UNDDQRSMNK, factWMF2RNNJL2LE, fact5FQCX5SUPNT5, fact37WPVE7VBWMJ, factPNP33GRZSCKT, factXUADUBV52CTH, fact2Z7NDARO7SWH, factVNODS7B2LFRS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow (TopologyByExample.Wild.PRP3) = (fun i ↦ (2124 : Nat).testBit i.val) :=
  Core.mk_realises 2124 (dec_false factBFJPW36FF7SF) (dec_false factD67QJM4Q65QO) (dec_true factJH7E2R4HQRL6) (dec_true fact6Z6HRE5X3SAT) (dec_false factZHZ7LSFBUXXQ) (dec_false factDCP7G3KGE5OR) (dec_true factJT2O3UMUQJPK) (dec_false factGOZYXFBEZCQW) (dec_false factLYKVZ45ZGNDT) (dec_false fact5L6HK4KBL62A) (dec_false factDA7UV6IBSWHN) (dec_true factD6UNDDQRSMNK) (dec_false factWMF2RNNJL2LE) (dec_false fact5FQCX5SUPNT5) (dec_false fact37WPVE7VBWMJ) (dec_false factPNP33GRZSCKT) (dec_false factXUADUBV52CTH) (dec_false fact2Z7NDARO7SWH) (dec_false factVNODS7B2LFRS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2124 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PRP3), inferInstance, ⟨fact76GNOYGU5NGT, factZMIIORPV6ZSD, factSD4SU4YXEZC4⟩, realises62⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PRP3)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PRP3), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact76GNOYGU5NGT), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factZMIIORPV6ZSD), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factSD4SU4YXEZC4)⟩, Core.mk_realises 2124 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factBFJPW36FF7SF)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr factD67QJM4Q65QO)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factJH7E2R4HQRL6)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact6Z6HRE5X3SAT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr factZHZ7LSFBUXXQ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factDCP7G3KGE5OR)) (dec_true ((TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph).mpr factJT2O3UMUQJPK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr factGOZYXFBEZCQW)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factLYKVZ45ZGNDT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact5L6HK4KBL62A)) (dec_false ((not_congr (TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph)).mpr factDA7UV6IBSWHN)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr factD6UNDDQRSMNK)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factWMF2RNNJL2LE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact5FQCX5SUPNT5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact37WPVE7VBWMJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factPNP33GRZSCKT)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factXUADUBV52CTH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact2Z7NDARO7SWH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factVNODS7B2LFRS))⟩
-- 0111100001110000010: sphere-cross-three-sphere-cylinder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(ContractibleSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (SimplyConnectedSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.FiniteFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.AsphericalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.TrivialFirstHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.TorsionFreeHomologySpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.FixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(Subsingleton ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval))) := ⟨factYQLWNC5AROF5, factXKSVAGVEX7CX, factLRBSSDDQHZZU, fact4KEK3FBNAXA7, factOLPECGA47QMH, factE27WHBBAGMWY, factGV57L7DQMUCA, fact7KI7BUA6V362, factN6242FPMXXWY, factU4LTNNUOQ6GH, factO77B36LWO2LX, fact2A7J5GWAW6LD, factBWP2N3T6FBXI, factVFOLXLOMB2TE, factMJWO5KOAZSNJ, factL3QJU75IGB6F, factWSU4SY2JDYLL, factA5JL7LTRESFH, factHHHTL3V4XBXW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval) = (fun i ↦ (134686 : Nat).testBit i.val) :=
  Core.mk_realises 134686 (dec_false factYQLWNC5AROF5) (dec_true factXKSVAGVEX7CX) (dec_true factLRBSSDDQHZZU) (dec_true fact4KEK3FBNAXA7) (dec_true factOLPECGA47QMH) (dec_false factE27WHBBAGMWY) (dec_false factGV57L7DQMUCA) (dec_false fact7KI7BUA6V362) (dec_false factN6242FPMXXWY) (dec_true factU4LTNNUOQ6GH) (dec_true factO77B36LWO2LX) (dec_true fact2A7J5GWAW6LD) (dec_false factBWP2N3T6FBXI) (dec_false factVFOLXLOMB2TE) (dec_false factMJWO5KOAZSNJ) (dec_false factL3QJU75IGB6F) (dec_false factWSU4SY2JDYLL) (dec_true factA5JL7LTRESFH) (dec_false factHHHTL3V4XBXW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134686 : Nat).testBit i.val) := by
  first
  | exact ⟨((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ⟨factLXGQVVFJFKKS, factDNHCFUEKDKEQ, factHB44ZPREPOL4⟩, realises78⟩
  | let smallEquiv := (equivShrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr factLXGQVVFJFKKS), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr factDNHCFUEKDKEQ), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr factHB44ZPREPOL4)⟩, Core.mk_realises 134686 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr factYQLWNC5AROF5)) (dec_true ((TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph).mpr factXKSVAGVEX7CX)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factLRBSSDDQHZZU)) (dec_true ((TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact4KEK3FBNAXA7)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr factOLPECGA47QMH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr factE27WHBBAGMWY)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr factGV57L7DQMUCA)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact7KI7BUA6V362)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr factN6242FPMXXWY)) (dec_true ((TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph).mpr factU4LTNNUOQ6GH)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr factO77B36LWO2LX)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact2A7J5GWAW6LD)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr factBWP2N3T6FBXI)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr factVFOLXLOMB2TE)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr factMJWO5KOAZSNJ)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr factL3QJU75IGB6F)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr factWSU4SY2JDYLL)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr factA5JL7LTRESFH)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr factHHHTL3V4XBXW))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
