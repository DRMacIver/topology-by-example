/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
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
public import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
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
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
private noncomputable abbrev spGGVZERVWNL2M := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev sp2TFR4CFUMCEF := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))
private noncomputable abbrev spVWS6VGSI46OT := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp77JL6COMWQHT := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev spAJOQ4AOHCH2K := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev spMNSHJUIYX7XW := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev spZ3UXDZ5KXDSW := (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev spTV2L2VEYQCGW := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev spIB72SFUWYBIW := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev spXOVKBNJZEFZT := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)
private noncomputable abbrev spETI7HQCRGECW := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp32DYYMGRXJ4D := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev spFEYCWTWKBCIV := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev spGL52WIWBKNWU := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spSRT6I5F6POHI := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev spAMFMVAPHQUNY := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22PVN24BXDSU := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev spSMGLIYFBCWQT := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev spKODCLQPGA2MY := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spMUAH474TCIG5 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev spWJ47MYRQC7DM := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev spLE2ATMIAF2G3 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev spZ6ZTLF4KDXUP := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spWP7XHFPYJ6G2 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev spAJBABZ44556A := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev spQOF244KE7AQU := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp7JTLAWC6IK4Q := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev spW2IOBYS6OX5A := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev spTS4VQDBD3BIN := TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev spEYNBJAJISGFG := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev spT3TMZEL2VCUC := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev spYMBEUQGPIYJN := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev spEYAZRMDUC5SX := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spE75TQTBED6UC := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spUCJFLYV7VTSQ := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev spTWZJQMB6A7FQ := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp7C6BUNL5JIST := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev spXXMHBN6KTMXQ := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spLS6UTWIKGRKT := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev spRJOHTWCFS67W := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev spJXQWZVIOPSM5 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spOBFYKM3DRQRH := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev spS666RV3ODQ2E := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp3WI7RAI7Z6ZJ := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spYPAE4NDJPU6Z := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev spMCVZY4EKJK2Z := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev spY6ASGP4FDPCL := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev spQH72NFMXEN5H := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spYZDIWQMGK5BT := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spMW2UZ5EYIXCI := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev spHNCZPGD4RQGM := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev spG2PCOVZ2BIZ3 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spPIWS5CARSTSV := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp2LZKQ4G6XSGC := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spGTAL5TJWY34W := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev spP2JZK7RJRKQ3 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp6QEBINTKVZKT := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp4O6KGPMTTU35 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spDBDMEA7PTUMB := (ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev spEVAFGBJNNMPK := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp3SOAEX325AQV := (TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev spLMKDAKGM4UVN := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spGLOMGXH5DCHB := TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point
private noncomputable abbrev sp6EUY4YXEVBO2 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev spN5F2YSCV3GXZ := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev spLXNCUG5SXPU4 := (Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev spFFZ4APT2HCDD := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev spRQGYVLHG5QWD := (Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev spYCT3WJEVH4HP := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp2Z53SJ6K6QMF := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev spEAIYCUDFJXGZ := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp3RSEPPQWCEZP := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev spBLA4NZQPOMGC := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev spFOBMJMHY2ZET := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp5UFK7CUXYIRR := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev spCI724N5EOOGB := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp6JK4HGFHLZU7 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev spJJ4H2XPLXMLB := (OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev spOY5S2HNTWTDD := (ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev spJIOKWULEP4ZQ := (OnePoint ℚ) ⊕ (CofiniteTopology ℝ)
private noncomputable abbrev spJT7L57JDYDFU := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private theorem factJGG6Z3WNTHVZ : TopologyByExample.TDSpace (sp4O6KGPMTTU35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factP5ILIGMY4DN2 Shared01.factR5BHWYHVZ2JG («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factFKLWSAUROESU : ¬(T1Space (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFHSZDQXXEUFP («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factXH3KGCAJNCEC : ¬(TopologyByExample.KCSpace (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKL7WOV7JJSGD («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factLEKZUEE7PBKF : ¬(T2Space (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKFYERT5SGVZQ («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factUATIGCO3FY55 : ¬(TopologyByExample.DSpace (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factY5OFCVDQNTP4 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3HIM3CQAX4FS : ¬(TopologyByExample.WellFilteredSpace (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSD4RMO4SWOEC («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factLZIV5RQ6F7GM : ¬(TopologyByExample.SoberSpace (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGEUHI2SICZHW («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factRCPPYFU2VOH3 : ¬(AlexandrovDiscrete (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factB2RW5KYU4OSA («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factBQVS5D5LR6BF : ¬(TopologyByExample.ScottTopologySpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factILOFPHO6EVXG («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact2U3SVQNQOTEW : ¬(TopologyByExample.BSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factY2KGBNULW4XP («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6LJCPXO2VWBK : ¬(TopologyByExample.CSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7EREKU2FL6BP («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factTRD2AUKABTQX : ¬(TopologyByExample.CoreCompactSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCU3YW45ZSSAT («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factRTIXXXJHPI56 : CompactSpace (sp4O6KGPMTTU35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWMPNRVXQ2UIL Shared01.factT7AJFXJHLRB4 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factAWQUHENLGYZJ : ¬(LocallyCompactSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVZUAOLK3TOHR («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factCYKS6KGEB4DY : ¬(PrespectralSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factL4XMFCOLWMIS («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factVN6BPQZKNNY5 : ¬(TopologyByExample.CoherentSpace (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact24TUDY2FHCG5 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factPHPRMUHMJDMA : ¬(TopologicalSpace.NoetherianSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX3R7QZK4ZB6S («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factU4VGHKU6EEK5 : ¬(ZeroDimensionalSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDH4J5Y4I45TH («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factT6SLZLLBECW6 : ¬(Finite (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKXUHV3ESVO5H («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factQJ5JQWVNZQRJ : ¬(Countable (sp4O6KGPMTTU35)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQZLNDTGKKP2Z («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factDSYQFVCAN2CD : ¬(FirstCountableTopology (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ2IVBOZXM2NC («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factDQTSN4XGOAOY : ¬(SecondCountableTopology (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGHA7ET4UIUHM («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factYMQ26I4XUVAD : ¬(BaireSpace (sp4O6KGPMTTU35)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ3HSCHWT6NYG («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factSITYFCR5QDPJ : T0Space (sp4O6KGPMTTU35) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD4M6I247HR47 Shared01.factXIUKRS6RWWWR («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factGZRMU43AAILG : ¬(T1Space (spG2PCOVZ2BIZ3)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factVMZ45WXECPDU («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factWPJBXW77ZWX5 : ¬(TopologyByExample.KCSpace (spG2PCOVZ2BIZ3)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factJEBCHUYBTVJE («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factIDF2Y6NIPKYS : ¬(T2Space (spG2PCOVZ2BIZ3)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factKDZUAYFEHHZN («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factWJDDHGHBMR3P : LocallyCompactSpace (spG2PCOVZ2BIZ3) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factGHN4NQ6N4QCF Shared01.factTDKPDETH3RKT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factTV27FJFDNNDI : ¬(ZeroDimensionalSpace (spG2PCOVZ2BIZ3)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPAI6HPRJYNIO («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factY5MQQQ5KFRQW : ¬(BaireSpace (spG2PCOVZ2BIZ3)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3M4KLNWHWJZ4 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factWQSULSEMWWOR : CompactSpace (spEYNBJAJISGFG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHDVEPTKJKDBU Shared01.factINZ4ZKDJWWFW («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact2RITOTSOR4KV : ¬(TopologicalSpace.NoetherianSpace (spEYNBJAJISGFG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3VOY3MOTTDO4 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factCTYL5ODJPTEL : ¬(Finite (spEYNBJAJISGFG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factH3WVP4FM6NDB («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factNH4IPZRZAXBZ : ¬(Countable (spEYNBJAJISGFG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2GEK3NNAK45V («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact7325XMF4EBNA : ¬(SecondCountableTopology (spEYNBJAJISGFG)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5POCBEBRCYBR («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factXSCDZOQ4YCYF : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factICZGWEBFLQDJ Shared01.factP5ILIGMY4DN2 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factSUU255E2AYYJ : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZYUIJW5DLJU4 Shared01.factNXIRME2H4Y75 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factJGEEAFF23WMM : T2Space (ℝ × ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared01.factL2R2SRW6CPR6 Shared01.factL2R2SRW6CPR6 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem factRBBM5AYHLFVW : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factJGEEAFF23WMM (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
private theorem factJDBMUML5WIS3 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ factRBBM5AYHLFVW Shared01.fact4CFCDJHFJDYE («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factT4JEOHMIE4G3 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKFYERT5SGVZQ («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factQ5PCF6ME7NMA : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCIEOI36UW57O Shared01.factCDDV4FQILN2S («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factRJIQPJI6M3KK : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBB5GBDB4FMBU Shared01.factJ5VRDRQ6V26O («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact6PZKCHRCWA5Z : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factA62CFBZT4WQD Shared01.factVJYL66V6CYL4 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factJJ2WYUSFQNOK : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factB2RW5KYU4OSA («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factTKKI7TJZPDGX : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factILOFPHO6EVXG («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factYPEDLHTA7MVG : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factY2KGBNULW4XP («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact4ZAIN3VOYS5E : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7EREKU2FL6BP («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factAMA6PXWPPTT3 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCU3YW45ZSSAT («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factGKJMVTXCRS54 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factJZW37OU6MVOI : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVZUAOLK3TOHR («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factKDSYRPVGKTHY : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factL4XMFCOLWMIS («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factEEVZ7NW24VSX : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6VLD7ODSNID2 Shared01.factNAJ63754SJRP («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factZU5VVIBJD7HK : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factX3R7QZK4ZB6S («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact7747JFH4EKJK : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factDH4J5Y4I45TH («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact3RVHVKFJAVS4 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKXUHV3ESVO5H («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factMNUR7LGXYMTM : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6OV5A7YBMQYM («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factXB7N6PCNIHF2 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQ2IVBOZXM2NC («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact7T37LZX2JG74 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGHA7ET4UIUHM («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factC3ARZX2TZASZ : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJ3HSCHWT6NYG («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factBCPVYV75FYAH : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATKWYG6JBMUQ Shared01.factD4M6I247HR47 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem factULYC4TIUEPJH : TopologyByExample.TDSpace (spJIOKWULEP4ZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factP5ILIGMY4DN2 Shared01.factOFMCOQPHMTPG («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factCBBSAOT2RQFG : T1Space (spJIOKWULEP4ZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNXIRME2H4Y75 Shared01.factEPK5UYFSTJBW («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factAPOY6SKIUIPK : ¬(TopologyByExample.KCSpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7WIVE6SV73OV («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factXIEKO3HWBAU5 : ¬(T2Space (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJH2IRJFI3NPV («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact7NC6N7SGPMMG : TopologyByExample.DSpace (spJIOKWULEP4ZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCDDV4FQILN2S Shared01.factRL3XYXYEPBOL («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factYZO7OVV3374C : ¬(TopologyByExample.WellFilteredSpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factT5DVO3OVF7M4 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factDTDQPGLUNZQN : ¬(TopologyByExample.SoberSpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTUFFOFJB7CXT («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factNWEYHLQ4E7U6 : ¬(AlexandrovDiscrete (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNQBWYHHTSVBQ («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem fact67CEEUVT72K4 : ¬(TopologyByExample.ScottTopologySpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3UAXX4XRSDPF («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factE2I6MJ335NF3 : ¬(TopologyByExample.BSpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHUVENWHFW7UQ («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factQEMNTVXZB4RR : ¬(TopologyByExample.CSpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVL7PHSZY4BLX («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factKEB65FQT3ECP : ¬(TopologyByExample.CoreCompactSpace (spJIOKWULEP4ZQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCU3YW45ZSSAT («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factOK2RUXALQD5V : CompactSpace (spJIOKWULEP4ZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWMPNRVXQ2UIL Shared01.factLMWUQUC5OOCE («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factS3FZ66BD3KMU : ¬(LocallyCompactSpace (spJIOKWULEP4ZQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVZUAOLK3TOHR («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factS6H4ESG5RV4G : ¬(PrespectralSpace (spJIOKWULEP4ZQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factL4XMFCOLWMIS («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factGM3CEIGMJ7RV : TopologyByExample.CoherentSpace (spJIOKWULEP4ZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factNAJ63754SJRP Shared01.factQMMKKF7XW2XW («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factOHEBVAJEXYM4 : ¬(TopologicalSpace.NoetherianSpace (spJIOKWULEP4ZQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX3R7QZK4ZB6S («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factAFLKE7QQY7OL : ¬(ZeroDimensionalSpace (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP2P6YZEYTMIX («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factBC5D22CELYYU : ¬(Finite (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact52LEVCWZUQGS («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factQXVYFGAEWOHT : ¬(Countable (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factD5QXEU3T5P4D («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factLASCZ7L7VOCS : ¬(FirstCountableTopology (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEJIVU3FKXHPN («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factDFDXVT3QG7OI : ¬(SecondCountableTopology (spJIOKWULEP4ZQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP7O7QYAIMTCT («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factD2Z2ICUGZH5L : ¬(BaireSpace (spJIOKWULEP4ZQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ3HSCHWT6NYG («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factNCAOLJMZ5GPJ : T0Space (spJIOKWULEP4ZQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD4M6I247HR47 Shared01.fact4P3HD6SKOWSZ («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (CofiniteTopology ℝ)))
private theorem factWFUWHGKDPXCB : ¬(TopologyByExample.TDSpace (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact32KPDWWR4BKP («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factKO2KYBTYS6XJ : ¬(T1Space (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factOIDRVNYUPQUN («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factE2D7N2LVZHKR : ¬(TopologyByExample.KCSpace (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factSXCRJGR7RL2E («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact3GAGD7OHSC3O : ¬(T2Space (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factZKM6MK4UHHBA («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factRSVG4ULAZNK6 : ¬(TopologyByExample.DSpace (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBATUB4UB2QRB («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factI6QS2LAGNIWG : ¬(TopologyByExample.WellFilteredSpace (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factCBORY3VJVUN7 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factDMXVTJNYI2PQ : ¬(TopologyByExample.SoberSpace (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factDDJQL5VILJEY («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factLBZIIPYG3A6R : ¬(AlexandrovDiscrete (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factN4K6OLFRWBK5 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factJJMRAJHYUCK6 : ¬(TopologyByExample.ScottTopologySpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact7FGGT4DMXAY3 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factEJ32PQUEQYFE : ¬(TopologyByExample.BSpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factSQDMUQM3IWTY («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factCWNBCLWZJUFO : ¬(TopologyByExample.CSpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factCUOBU7ZAJIFA («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factDFOT2TKDRLPI : TopologyByExample.CoreCompactSpace (spDBDMEA7PTUMB) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factZ26TMH7ILWQM Shared01.factYZZMYGOAEGBH («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factDRUCFN6VRKMI : ¬(CompactSpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact77KGNPW4CL7V : LocallyCompactSpace (spDBDMEA7PTUMB) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factKNL3O56T6ZYZ Shared01.factYDUD74YJZL23 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factYNZRXF4XWN5G : ¬(PrespectralSpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factR5DFXHIJOIF3 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factLJ5MQTWNAOU7 : TopologyByExample.CoherentSpace (spDBDMEA7PTUMB) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact6VLD7ODSNID2 Shared01.factEI2VHPRJBTGL («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factMVLXLQCLFKXO : ¬(TopologicalSpace.NoetherianSpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factNNRXVRVMF7TP («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factK5JTYNC2N6JD : ¬(ZeroDimensionalSpace (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factHG7GAVWP7HVK : ¬(Finite (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factV2ZLIZH3HJXT («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact7QDHNCAESCGT : ¬(Countable (spDBDMEA7PTUMB)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6OV5A7YBMQYM («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact3FJVSSTS56CP : ¬(FirstCountableTopology (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact5LONIGOJ5EWS («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factPU7JYU2TISIO : ¬(SecondCountableTopology (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factWWER4OPG4VZG («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factEQSM6VC6F76Q : ¬(BaireSpace (spDBDMEA7PTUMB)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factWJFKKP6Q3DWI («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factVFGYBQPKEGH3 : T0Space (spDBDMEA7PTUMB) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factATKWYG6JBMUQ Shared01.factRFWT4M2Z444U («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem factKKFFDN4DIWTJ : ¬(T1Space (sp2Z53SJ6K6QMF)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factVMZ45WXECPDU («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factD5LJIRAD42RD : ¬(TopologyByExample.KCSpace (sp2Z53SJ6K6QMF)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factJEBCHUYBTVJE («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factW3KBHDRT2EWB : ¬(T2Space (sp2Z53SJ6K6QMF)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factKDZUAYFEHHZN («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factPU6HXQEJPRFN : ¬(ZeroDimensionalSpace (sp2Z53SJ6K6QMF)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact5R7S7KECZ3LL («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factU6BMOG52BJIP : ¬(BaireSpace (sp2Z53SJ6K6QMF)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3M4KLNWHWJZ4 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factIW5NVMLP6VVC : TopologyByExample.TDSpace (spLMKDAKGM4UVN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact4Q3HHXWAJIQP Shared01.factFN7CG3BMDRHS («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factM3XOMWKPIEEM : ¬(T1Space (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVMZ45WXECPDU («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factFE2U6L3FTWJZ : ¬(TopologyByExample.KCSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJEBCHUYBTVJE («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factUIAUI5UQGQ5C : ¬(T2Space (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKDZUAYFEHHZN («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factRJZYNP2PK66Q : ¬(TopologyByExample.DSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCOFPUFOJKCL5 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factRQM7GCGN27KT : ¬(TopologyByExample.WellFilteredSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHOH52YAUDTHJ («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factM6ECXI4FFUPD : ¬(TopologyByExample.SoberSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEWB3HIYBEOF6 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factFJA4PPGFNYEO : ¬(AlexandrovDiscrete (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBEZ7BZNVY3QM («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factPALOJ56JY5KU : ¬(TopologyByExample.ScottTopologySpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP3DRLQGH7BDF («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factGNPOUVNME6YY : ¬(TopologyByExample.BSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXJDLQTRM2L5B («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact66O2JQSGKYTL : ¬(TopologyByExample.CSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factS7AQIWQWPGYQ («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factGKBSNW7FE7VJ : TopologyByExample.CoreCompactSpace (spLMKDAKGM4UVN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factT5S5MJKZUBSK Shared01.factN4XI7EQHAQCQ («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factTVT2EFET7BDC : CompactSpace (spLMKDAKGM4UVN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV64C2AT5MJKR Shared01.factPMJVPASK5NII («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factVTIFPZS3X6JS : LocallyCompactSpace (spLMKDAKGM4UVN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7QQ5HK5UAZSX Shared01.factTDKPDETH3RKT («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factXYT4IAKJPC4U : ¬(PrespectralSpace (spLMKDAKGM4UVN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7VCDXKBQGPVT («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factZEGWJEJ7IL6S : TopologyByExample.CoherentSpace (spLMKDAKGM4UVN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factI3BSUZY7OBM2 Shared01.fact54YCAHL23IHK («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact3KT5JPORDBJ5 : ¬(TopologicalSpace.NoetherianSpace (spLMKDAKGM4UVN)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5EAOOHWUMPJH («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factD73IGU4LGY27 : ¬(ZeroDimensionalSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPAI6HPRJYNIO («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factKRPRQ2DH6GFU : ¬(Finite (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNQT2JXRSE2EO («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factXSLXVWUKF4XI : ¬(Countable (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJ46MMPMGOQP6 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factIYZUNH5MKVJB : ¬(FirstCountableTopology (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMAKCDWPVRYIK («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factMIV6Y2IDDVFJ : ¬(SecondCountableTopology (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEQL6US55OFYP («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact2I5XSEL5IGZ2 : ¬(BaireSpace (spLMKDAKGM4UVN)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3M4KLNWHWJZ4 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact4F6OUIG66RED : T0Space (spLMKDAKGM4UVN) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factN2PE2U6DLKCN Shared01.fact36T7ZUB7WG4X («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factDGCTSIWGEA4E : TopologyByExample.TDSpace (sp2LZKQ4G6XSGC) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factHLMBJWUVYDD2 Shared01.factFN7CG3BMDRHS («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factJFPX3IKGTDNL : ¬(T1Space (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factVMZ45WXECPDU («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factM77WWMWOJAGY : ¬(TopologyByExample.KCSpace (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factJEBCHUYBTVJE («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factTM3XMUMLLIXM : ¬(T2Space (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factKDZUAYFEHHZN («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factKWF7JCJMXXN4 : ¬(TopologyByExample.DSpace (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factCOFPUFOJKCL5 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factDDYWI7LMK64P : ¬(TopologyByExample.WellFilteredSpace (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factHOH52YAUDTHJ («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factUUK2PZDQF3YI : ¬(TopologyByExample.SoberSpace (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factEWB3HIYBEOF6 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factLK5MPXVLS4L7 : ¬(AlexandrovDiscrete (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOI4UOGAK7OQB («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factWWLOYHLE6XA7 : ¬(TopologyByExample.ScottTopologySpace (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6MHNDSQAWLDB («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factF6QH3HYNS3JB : ¬(TopologyByExample.BSpace (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTIOTT2R6ZGWP («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factY7WPYBU3QBPG : ¬(TopologyByExample.CSpace (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQ5WRR5GNUW52 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factLZYMKD2M5SHA : TopologyByExample.CoreCompactSpace (sp2LZKQ4G6XSGC) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factPAAJQWDLLI5H Shared01.factN4XI7EQHAQCQ («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factVG7KNUF3L6X5 : ¬(CompactSpace (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factFFB4FLLUSQ2K («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factPZ2ANQMAMMAU : LocallyCompactSpace (sp2LZKQ4G6XSGC) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO2WBQ3CKJSPA Shared01.factTDKPDETH3RKT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factBGXFTUZTLKZV : PrespectralSpace (sp2LZKQ4G6XSGC) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYWDJMWQ3VXYU Shared01.factX7LTTN2WYMMX («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factJTPYUCI7UPYB : TopologyByExample.CoherentSpace (sp2LZKQ4G6XSGC) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact6K26B2NAWL3K Shared01.fact54YCAHL23IHK («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact3PW76J6BT6WM : ¬(TopologicalSpace.NoetherianSpace (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEBKJZ2W3V2GL («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factGPG55JBKTV3G : ¬(ZeroDimensionalSpace (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPAI6HPRJYNIO («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factMAZWKERJE5HW : ¬(Finite (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3PCI24ENLMYF («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factG63AJMKSYAJ5 : ¬(Countable (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZB6ASR4NVNGO («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factNEJOSM4ARCLS : ¬(FirstCountableTopology (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factMAKCDWPVRYIK («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact5EQ7SJRIXYCZ : ¬(SecondCountableTopology (sp2LZKQ4G6XSGC)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factBLEV3TTQIFFU («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factMMXWX472IXE3 : ¬(BaireSpace (sp2LZKQ4G6XSGC)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3M4KLNWHWJZ4 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factIT6EESUP5MS4 : T0Space (sp2LZKQ4G6XSGC) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factTY6IFWITBTK2 Shared01.fact36T7ZUB7WG4X («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factN2NMZBKT3PHN : TopologyByExample.TDSpace (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factAQMXVUCTY65Q Shared01.factFN7CG3BMDRHS («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factR2W2QOX2ISHC : ¬(T1Space (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factXFA2Y4D7KMMD : ¬(TopologyByExample.KCSpace (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factYSR6NZWPJPE5 : ¬(T2Space (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factUZLDIRPNZNUJ : ¬(TopologyByExample.DSpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factCOFPUFOJKCL5 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factLDL257BXZP7S : ¬(TopologyByExample.WellFilteredSpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factHOH52YAUDTHJ («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factNE2ZXL5GJSTL : ¬(TopologyByExample.SoberSpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factEWB3HIYBEOF6 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact5N5JTMAJ2XDR : ¬(AlexandrovDiscrete (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBEZ7BZNVY3QM («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factOBREPSOCWNHB : ¬(TopologyByExample.ScottTopologySpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factP3DRLQGH7BDF («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factNNBX3IZ2MOCL : ¬(TopologyByExample.BSpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factXJDLQTRM2L5B («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factJFBR5I2AJA5W : ¬(TopologyByExample.CSpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factS7AQIWQWPGYQ («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factG52AZIBEDSLE : TopologyByExample.CoreCompactSpace (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSQ3G2DPH4GBJ Shared01.factN4XI7EQHAQCQ («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factSL47GXKLIFC2 : CompactSpace (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factCWQN66X35RGP Shared01.factPMJVPASK5NII («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact5CNN2J4Y7JHU : LocallyCompactSpace (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factTDKPDETH3RKT («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factTNMXJAHDF43J : PrespectralSpace (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSHB2EJER23AF Shared01.factX7LTTN2WYMMX («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factYO74T4RWHG2J : TopologyByExample.CoherentSpace (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factFH7UPCXXE4IB Shared01.fact54YCAHL23IHK («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factPPNAKTN4ZOPD : ¬(TopologicalSpace.NoetherianSpace (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factACGV2S3JOQYJ : ¬(ZeroDimensionalSpace (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factE5R7B5MRZB2E («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factPBRKEUQUTYPJ : ¬(Finite (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEJZIEGPAZNFU («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact6IQ4DL46SB55 : ¬(Countable (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factADWRJF3PAVUS («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact3EJ4443N6VRX : ¬(FirstCountableTopology (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factMAKCDWPVRYIK («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factN3EIJR5ZKEOK : ¬(SecondCountableTopology (spZ6ZTLF4KDXUP)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact24FFZST22NSC («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factLD3OY23YRCXO : ¬(BaireSpace (spZ6ZTLF4KDXUP)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3M4KLNWHWJZ4 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factLX2NKYJQ7IIN : T0Space (spZ6ZTLF4KDXUP) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.fact36T7ZUB7WG4X («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem factLVPSUKPAHVJ3 : ¬(T1Space (spE75TQTBED6UC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factESQ6OKGHXQFP («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factHXIX6SIL3N7D : ¬(TopologyByExample.KCSpace (spE75TQTBED6UC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factLWWMGQSXGXIH («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factI73CAYGTWRNB : ¬(T2Space (spE75TQTBED6UC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact357Z2TCHGZBD («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factX34PGEEFCQIP : ¬(CompactSpace (spE75TQTBED6UC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTNA35KU7XCZP («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact6ESCIZTNZRYX : ¬(ZeroDimensionalSpace (spE75TQTBED6UC)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZUZWRFWZMAVL («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factXZTS2AXVIWOT : TopologyByExample.TDSpace (spPIWS5CARSTSV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factP5ILIGMY4DN2 Shared01.factJ2OYAJWXPX2O («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factM3BLVZJJQFHQ : ¬(T1Space (spPIWS5CARSTSV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTEQ7H6OVNN62 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factF2BA54T6CBWB : ¬(TopologyByExample.KCSpace (spPIWS5CARSTSV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3I37CKUKNXHP («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factEHJCLKOLN3ZR : ¬(T2Space (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKFYERT5SGVZQ («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factAFSJSH6NHEHQ : ¬(TopologyByExample.DSpace (spPIWS5CARSTSV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUDBE6KXBLOKE («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factS5MI2YEYDMHF : ¬(TopologyByExample.WellFilteredSpace (spPIWS5CARSTSV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ6L4BIUCEFB5 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factAWUS4ICZX2LC : ¬(TopologyByExample.SoberSpace (spPIWS5CARSTSV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWYKRPBNJNKYO («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factSCSXDFL5L7UX : ¬(AlexandrovDiscrete (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factB2RW5KYU4OSA («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact57YRIXCAQSSO : ¬(TopologyByExample.ScottTopologySpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factILOFPHO6EVXG («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factVMLKNQX6IGTK : ¬(TopologyByExample.BSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factY2KGBNULW4XP («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factATJYHTK2UK5W : ¬(TopologyByExample.CSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7EREKU2FL6BP («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factQSCZRR3DHRTX : ¬(TopologyByExample.CoreCompactSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCU3YW45ZSSAT («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factW5TEXLUPRF7K : CompactSpace (spPIWS5CARSTSV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factWMPNRVXQ2UIL Shared01.factW2EV2W3W6RIH («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factWIK6FV5ROCNZ : ¬(LocallyCompactSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factVZUAOLK3TOHR («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact3SWUKV2KBWYF : ¬(PrespectralSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factL4XMFCOLWMIS («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factDFPPOARS6OG2 : ¬(TopologyByExample.CoherentSpace (spPIWS5CARSTSV)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWPYAUVNOHJ5U («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factG4SAZIPOZFEA : ¬(TopologicalSpace.NoetherianSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factX3R7QZK4ZB6S («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factIBWV6II7CGD4 : ¬(ZeroDimensionalSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factDH4J5Y4I45TH («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact5IWYEIQSY4EN : ¬(Finite (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKXUHV3ESVO5H («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact2QWFJZBA4257 : Countable (spPIWS5CARSTSV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZSGIJLDOI3WY Shared01.factKOH7EDVGF5II («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factRIKFXR5LCXRO : ¬(FirstCountableTopology (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ2IVBOZXM2NC («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factBCLOHS4K4WUV : ¬(SecondCountableTopology (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGHA7ET4UIUHM («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factXKOJWCYPFLLF : ¬(BaireSpace (spPIWS5CARSTSV)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJ3HSCHWT6NYG («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factUU3U4IBCQB7P : T0Space (spPIWS5CARSTSV) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factD4M6I247HR47 Shared01.factZZZCVQI35C5E («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factV62LQ3GD4ZBL : ¬(TopologyByExample.TDSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTZERQLTAPYQ4 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6HL3MDIO2LEF : ¬(T1Space (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factESQ6OKGHXQFP («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7YGAUZ2HZUVA : ¬(TopologyByExample.KCSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLWWMGQSXGXIH («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factCEQ25HIHQRJC : ¬(T2Space (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact357Z2TCHGZBD («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factL4LYEKSIK4N3 : TopologyByExample.DSpace (spOY5S2HNTWTDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUC3E7SFQKJE5 Shared01.factZ76HRL5PD2RQ («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factFW3OGWOTZGZZ : ¬(TopologyByExample.WellFilteredSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCCBQSPITB2GL («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factQ5ZLSJB45646 : ¬(TopologyByExample.SoberSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQWIYIHZ4CGUD («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factEKKW5BI6X3FF : ¬(AlexandrovDiscrete (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factH3JKO7CZGTXB («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factQJ4WRT5IELQT : ¬(TopologyByExample.ScottTopologySpace (spOY5S2HNTWTDD)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factIDBOIKV2UGSK («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factFM6UWRJAYTLK : ¬(TopologyByExample.BSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHGKPBN56W5OL («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factAX2JXIIYL6QA : ¬(TopologyByExample.CSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIGOW35T7JLCO («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factBEJOHGQLMDG7 : ¬(TopologyByExample.CoreCompactSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMZXZGTJM6BRT («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factGRI4X33ABPYW : ¬(CompactSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTNA35KU7XCZP («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factN7L4EPFLQXJE : ¬(LocallyCompactSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factM6H4KXO73YFG («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factZUHLWBUMKKNK : ¬(PrespectralSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJQPL72WFGGR4 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factGLVUVPGQC4IR : TopologyByExample.CoherentSpace (spOY5S2HNTWTDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQNFSVPDS6ZDY Shared01.factC6GLEKF2KSCQ («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factCE53KHXT3VAU : ¬(TopologicalSpace.NoetherianSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZOGNR5AVZE3R («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factNJZXULEXKFRD : ¬(ZeroDimensionalSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZUZWRFWZMAVL («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factTJS3ESIEBYMM : ¬(Finite (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAVUVDOCLHPQH («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factQLJQMAPZJ6PS : Countable (spOY5S2HNTWTDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPTULVT4EMLJ2 Shared01.factO2MN7VIQCGSB («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factL5P5PUXBVKOZ : ¬(FirstCountableTopology (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNFOQXKE4ASK5 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factC3ERT4ORLDAJ : ¬(SecondCountableTopology (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZMMNNP6ZJCRX («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6JST5HA544HI : ¬(BaireSpace (spOY5S2HNTWTDD)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXQKF7IISA7CJ («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factMIV77OTSIYDR : T0Space (spOY5S2HNTWTDD) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factIOM4M4HLG6WU Shared01.fact2FAUQPLTYRQ5 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factK7QLNWCOUXNH : TopologyByExample.TDSpace (spJJ4H2XPLXMLB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factP5ILIGMY4DN2 Shared01.factLHEQIMVJ6WC5 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factANT7B3JHY34Z : ¬(T1Space (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEEKDNIVHPYVJ («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact3HEQKEURX6WO : ¬(TopologyByExample.KCSpace (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUG7JHNOK6HWE («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factOIG6YGEJWP5T : ¬(T2Space (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVJY6II5PMJP5 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factEHY376AQZV4E : ¬(TopologyByExample.DSpace (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAIOI5P4YWEAC («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factXCJ3EQBJ5HIL : ¬(TopologyByExample.WellFilteredSpace (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factK5LQYKNMGYGJ («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factZWSRTIQPPENN : ¬(TopologyByExample.SoberSpace (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXDTMJWGRKPOM («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factLQW4YJZ4S5FM : ¬(AlexandrovDiscrete (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factB2RW5KYU4OSA («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5MK743GR5UO4 : ¬(TopologyByExample.ScottTopologySpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factILOFPHO6EVXG («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact26E23GSWYWNN : ¬(TopologyByExample.BSpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factY2KGBNULW4XP («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factILFTTGWP5MVC : ¬(TopologyByExample.CSpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7EREKU2FL6BP («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factRHJTMTCB6OCS : ¬(TopologyByExample.CoreCompactSpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCU3YW45ZSSAT («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factTWYXDFYVRJ5V : CompactSpace (spJJ4H2XPLXMLB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factWMPNRVXQ2UIL Shared01.factHDVEPTKJKDBU («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factPTQSEK3O2MJL : ¬(LocallyCompactSpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVZUAOLK3TOHR («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factZDK62EVC24JC : ¬(PrespectralSpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factL4XMFCOLWMIS («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factPU5CANBO4BEN : TopologyByExample.CoherentSpace (spJJ4H2XPLXMLB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNAJ63754SJRP Shared01.factA4WRATUOMDMO («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factR2G65J4FKZGV : ¬(TopologicalSpace.NoetherianSpace (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factX3R7QZK4ZB6S («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factGYQDEY6OQTI4 : ¬(ZeroDimensionalSpace (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact545QWWRG42EY («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact4HXAYD37IZUQ : ¬(Finite (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factH3WVP4FM6NDB («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5B3YTAK5DEKX : Countable (spJJ4H2XPLXMLB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZSGIJLDOI3WY Shared01.factOTF7NLU7NVZM («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact4JQ7TT6LG2FK : ¬(FirstCountableTopology (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ2IVBOZXM2NC («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factS6KKGJDPSXGR : ¬(SecondCountableTopology (spJJ4H2XPLXMLB)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGHA7ET4UIUHM («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factGM5EAJPYK2NV : ¬(BaireSpace (spJJ4H2XPLXMLB)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTZUWRASEX667 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact2WGUZN3ZQIBZ : T0Space (spJJ4H2XPLXMLB) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factD4M6I247HR47 Shared01.factEQDQLJCEMTLY («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factCH6HXGX6SOYN : ¬(TopologyByExample.KCSpace (spKODCLQPGA2MY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factY2ZUTD3H6MUB : ¬(T2Space (spKODCLQPGA2MY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factTE3MADE5L4QH : ¬(TopologyByExample.WellFilteredSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSD4RMO4SWOEC («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factVOAELD4TDRLX : ¬(TopologyByExample.SoberSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGEUHI2SICZHW («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factXJV3SSN2SDZQ : ¬(AlexandrovDiscrete (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWUOLNIS6LNIY («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factW7FXVIF43T7N : ¬(TopologyByExample.ScottTopologySpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVNOIUM4FYW6I («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factNVRLHAMWWWEB : ¬(TopologyByExample.BSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFXH22HTEL6SB («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factO7QLHWJP7DLC : ¬(TopologyByExample.CSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJZR4YNKXV43N («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factLS5XA2BCA2LU : LocallyCompactSpace (spKODCLQPGA2MY) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factYH73LJHLKHMN («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factIRQ36ZXZIBG6 : ¬(PrespectralSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMSOCGYF3S2ZN («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factMCRWRS7R74HR : ¬(TopologyByExample.CoherentSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact24TUDY2FHCG5 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factLINFPNDZVGOT : ¬(TopologicalSpace.NoetherianSpace (spKODCLQPGA2MY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3QHQ3TIL2ZFY : ¬(ZeroDimensionalSpace (spKODCLQPGA2MY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factE5R7B5MRZB2E («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factAQ4YTXY3GMDY : ¬(Finite (spKODCLQPGA2MY)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEJZIEGPAZNFU («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factM4QTTKUZA4E2 : ¬(BaireSpace (spKODCLQPGA2MY)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOJX7EJ6SQVUQ («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem factHJJUKC5ROQAA : ¬(TopologyByExample.TDSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factLQXCVHV34QKT («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact5FIGBEHG6UEA : ¬(T1Space (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3ABJP7LXBL3J («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factPHT6ILBBAZSH : ¬(TopologyByExample.KCSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factXKAJAKQCG5QU («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factMJUYSUISMWCI : ¬(T2Space (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factJLB2L43RNLFC («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factYDNOHBJQ2H4P : ¬(TopologyByExample.DSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact2LLYHUU4SCPR («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factIGPP63QC2SNJ : ¬(TopologyByExample.WellFilteredSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factIBCGKMFCGINW («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factEFTFW3ZFJZ3J : ¬(TopologyByExample.SoberSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact25I6CBOLRQW3 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact4I42BOVUZNRM : ¬(AlexandrovDiscrete (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOI4UOGAK7OQB («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factWRKIQRSTDWL7 : ¬(TopologyByExample.ScottTopologySpace (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6MHNDSQAWLDB («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factKCXQL4KBT2ZI : ¬(TopologyByExample.BSpace (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTIOTT2R6ZGWP («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact6EVY6IRW2HWQ : ¬(TopologyByExample.CSpace (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQ5WRR5GNUW52 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact6U3SZFLWTUFJ : TopologyByExample.CoreCompactSpace (spFEYCWTWKBCIV) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factPAAJQWDLLI5H Shared01.factOZJZM33CWZZJ («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factJCXNQRCUBGHZ : ¬(CompactSpace (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factFFB4FLLUSQ2K («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factQJFGITBYUTE4 : LocallyCompactSpace (spFEYCWTWKBCIV) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO2WBQ3CKJSPA Shared01.factOD2FYB34WN6G («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factU2JY2WE5RFLM : PrespectralSpace (spFEYCWTWKBCIV) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYWDJMWQ3VXYU Shared01.factVZ63HJIFYW3Z («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factIU4YFXXH6U7L : ¬(TopologyByExample.CoherentSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factHSJPISYNX4PI («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factTWAKTCZLRJNG : ¬(TopologicalSpace.NoetherianSpace (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEBKJZ2W3V2GL («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factBLVDATCBO5H3 : ¬(ZeroDimensionalSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factA2VHWJ6ECERR («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact2YJBAKG3YAU3 : ¬(Finite (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3PCI24ENLMYF («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factE5T36TLMD4YB : ¬(Countable (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZB6ASR4NVNGO («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact5GEX3YHSXK4C : FirstCountableTopology (spFEYCWTWKBCIV) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factPFVCTJAWE3TN Shared01.factRZV72BNWDASJ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact4V4URJ5EPVZ5 : ¬(SecondCountableTopology (spFEYCWTWKBCIV)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factBLEV3TTQIFFU («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factU2PQHTE7NNHV : ¬(BaireSpace (spFEYCWTWKBCIV)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact7OB3LI47JDUI («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factTFI5TSAVUEBT : T0Space (spFEYCWTWKBCIV) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factTY6IFWITBTK2 Shared01.factLJJCL35JYVO4 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factGE3LAHOASF4P : ¬(TopologyByExample.TDSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factHJJUKC5ROQAA («conditional_rule.open-extension-t-d» (X := (spFEYCWTWKBCIV)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionCXVJ5ZM27YQC : Nonempty TopologyByExample.OmegaOne := by
  have h609 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionP2P3BYJY76LR : Nonempty (spFEYCWTWKBCIV) := by
  have h610 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  let : Nonempty TopologyByExample.OmegaOne := h610
  have h608 : Nonempty (spFEYCWTWKBCIV) := inferInstance
  exact h608
private theorem fact7JGVCGXSLVGY : ¬(T1Space (sp77JL6COMWQHT)) :=
  have _h611 : Nonempty (spFEYCWTWKBCIV) := conditionP2P3BYJY76LR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (spFEYCWTWKBCIV)))
private theorem factHWEORNN2F5W4 : ¬(TopologyByExample.KCSpace (sp77JL6COMWQHT)) :=
  have _h614 : Nonempty (spFEYCWTWKBCIV) := conditionP2P3BYJY76LR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := (spFEYCWTWKBCIV)))
private theorem factCYGPIASMQIMJ : ¬(T2Space (sp77JL6COMWQHT)) :=
  have _h617 : Nonempty (spFEYCWTWKBCIV) := conditionP2P3BYJY76LR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (spFEYCWTWKBCIV)))
private theorem factP22QBNNGHEBU : ¬(TopologyByExample.DSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factYDNOHBJQ2H4P («conditional_rule.open-extension-d-space» (X := (spFEYCWTWKBCIV)))
private theorem factJQ43IX72LITW : ¬(TopologyByExample.WellFilteredSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factIGPP63QC2SNJ («conditional_rule.open-extension-well-filtered» (X := (spFEYCWTWKBCIV)))
private theorem fact73YVHQWT66HE : ¬(TopologyByExample.SoberSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factEFTFW3ZFJZ3J («conditional_rule.open-extension-sober» (X := (spFEYCWTWKBCIV)))
private theorem factRQ5YJWAIZNPA : ¬(AlexandrovDiscrete (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ fact4I42BOVUZNRM («conditional_rule.open-extension-alexandrov» (X := (spFEYCWTWKBCIV)))
private theorem factJA7HUL4DO6D4 : ¬(TopologyByExample.ScottTopologySpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factWRKIQRSTDWL7 («conditional_rule.open-extension-scott» (X := (spFEYCWTWKBCIV)))
private theorem factBUQESHVDB6XT : ¬(TopologyByExample.BSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factKCXQL4KBT2ZI («conditional_rule.open-extension-b-space» (X := (spFEYCWTWKBCIV)))
private theorem fact24G3L6OOE6QV : ¬(TopologyByExample.CSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ fact6EVY6IRW2HWQ («conditional_rule.open-extension-c-space» (X := (spFEYCWTWKBCIV)))
private theorem factL7ICDBDRGJLC : TopologyByExample.CoreCompactSpace (sp77JL6COMWQHT) :=
  propLogic4PMWLDHUWOJX _ _ fact6U3SZFLWTUFJ («conditional_rule.open-extension-core-compact» (X := (spFEYCWTWKBCIV)))
private theorem factJOAF5FP3YJRN : CompactSpace (sp77JL6COMWQHT) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (spFEYCWTWKBCIV)))
private theorem factUNZIGQGXQVWM : LocallyCompactSpace (sp77JL6COMWQHT) :=
  propLogic4PMWLDHUWOJX _ _ factQJFGITBYUTE4 («conditional_rule.open-extension-locally-compact» (X := (spFEYCWTWKBCIV)))
private theorem factI3KA7BL4IJII : PrespectralSpace (sp77JL6COMWQHT) :=
  propLogic4PMWLDHUWOJX _ _ factU2JY2WE5RFLM («conditional_rule.open-extension-compact-open-basis» (X := (spFEYCWTWKBCIV)))
private theorem factHPIB3JONBBOA : ¬(TopologyByExample.CoherentSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factIU4YFXXH6U7L («conditional_rule.open-extension-coherent» (X := (spFEYCWTWKBCIV)))
private theorem fact3AZOAZTRIPIA : ¬(TopologicalSpace.NoetherianSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factTWAKTCZLRJNG («conditional_rule.open-extension-noetherian» (X := (spFEYCWTWKBCIV)))
private theorem factV2MKHF2BCVDY : ¬(ZeroDimensionalSpace (sp77JL6COMWQHT)) :=
  have _h646 : Nonempty (spFEYCWTWKBCIV) := conditionP2P3BYJY76LR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (spFEYCWTWKBCIV)))
private theorem factNRA7KZYAS2BE : ¬(Finite (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ fact2YJBAKG3YAU3 («conditional_rule.open-extension-finite» (X := (spFEYCWTWKBCIV)))
private theorem factERXMHA6TTE7Z : ¬(Countable (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factE5T36TLMD4YB («conditional_rule.open-extension-countable» (X := (spFEYCWTWKBCIV)))
private theorem factW36ESTNWU4FN : FirstCountableTopology (sp77JL6COMWQHT) :=
  propLogic4PMWLDHUWOJX _ _ fact5GEX3YHSXK4C («conditional_rule.open-extension-first-countable» (X := (spFEYCWTWKBCIV)))
private theorem factKMUZTVBUVTTA : ¬(SecondCountableTopology (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ fact4V4URJ5EPVZ5 («conditional_rule.open-extension-second-countable» (X := (spFEYCWTWKBCIV)))
private theorem factZTIUCYZZ7BCH : ¬(BaireSpace (sp77JL6COMWQHT)) :=
  propLogicNKU4AAMQSKQG _ _ factU2PQHTE7NNHV («conditional_rule.open-extension-baire» (X := (spFEYCWTWKBCIV)))
private theorem factBHZ7BGKMETSR : T0Space (sp77JL6COMWQHT) :=
  propLogic4PMWLDHUWOJX _ _ factTFI5TSAVUEBT («conditional_rule.open-extension-t0» (X := (spFEYCWTWKBCIV)))
private theorem factN5BZUHMAKYH6 : ¬(TopologyByExample.TDSpace (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factLQXCVHV34QKT («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factCRQVBIHPU3QX : ¬(T1Space (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factUPCZNMHID32E : ¬(TopologyByExample.KCSpace (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factIZ5MJR2RRYRF : ¬(T2Space (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factA4VMRKL5SYEN : ¬(TopologyByExample.DSpace (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact2LLYHUU4SCPR («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factVO4GMTX2GDGR : ¬(TopologyByExample.WellFilteredSpace (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factIBCGKMFCGINW («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factSB4GZ4ZH4PXZ : ¬(TopologyByExample.SoberSpace (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact25I6CBOLRQW3 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factBMEERF2ZZB4X : ¬(AlexandrovDiscrete (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factDM6OEUGMT7EK («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factGBW2ZWIXMVGN : TopologyByExample.ScottTopologySpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSG5BPCZS42BX Shared01.factRCGNWUMSB2CJ («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factB6A5UCLKVDC5 : TopologyByExample.BSpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factG5ADTQPA5MSN Shared01.factKVQV7VY2FXO6 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factC3ZALOTBJ7L4 : TopologyByExample.CSpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factEJ5RTKBDAWXR Shared01.factV2PBNTHNOXLS («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factJOH4ZJCSKFOK : TopologyByExample.CoreCompactSpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSQ3G2DPH4GBJ Shared01.factOZJZM33CWZZJ («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factEBRLPHAY2YWR : CompactSpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factCWQN66X35RGP Shared01.factKIRDDNH2N7VS («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factPKNG2DEPW3GD : LocallyCompactSpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factOD2FYB34WN6G («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factB26AXJTDNDPN : PrespectralSpace (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSHB2EJER23AF Shared01.factVZ63HJIFYW3Z («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factAZ646EP6KQD6 : ¬(TopologyByExample.CoherentSpace (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factHSJPISYNX4PI («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factN7CMV3SUVWOS : ¬(TopologicalSpace.NoetherianSpace (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact63EYV7LA7R2H : ¬(ZeroDimensionalSpace (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factE5R7B5MRZB2E («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factXZWHI3IRHFEC : ¬(Finite (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEJZIEGPAZNFU («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact4XT6Y24OLXPE : ¬(Countable (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factADWRJF3PAVUS («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factIHLONTJAQXE4 : FirstCountableTopology (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO6DBYFBTQIVR Shared01.factRZV72BNWDASJ («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factFBMGXQ2BHDTA : ¬(SecondCountableTopology (spVWS6VGSI46OT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact24FFZST22NSC («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact2EELFZFXZENZ : ¬(BaireSpace (spVWS6VGSI46OT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact7OB3LI47JDUI («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact3XFORNDFI45D : T0Space (spVWS6VGSI46OT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.factLJJCL35JYVO4 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factW4P7MW67YTP7 : ¬(TopologyByExample.TDSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factP35IATEOFKZ4 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factLMFPDULP4OT6 : ¬(T1Space (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factLT2RHRR3UZ6N («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem fact2GT5OE5SLNUA : ¬(TopologyByExample.KCSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factN5RRKMNKVNC2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factQCZGXHD7VG6J : ¬(T2Space (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPP4DCR6JVPTU («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem fact6KM4HLLIPETM : ¬(TopologyByExample.DSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact27TDNXPPR4MO («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factHSGFSSEG3NPB : ¬(TopologyByExample.WellFilteredSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factMB6ZOLBFEHP5 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factZWMPZVVVWDPU : ¬(TopologyByExample.SoberSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPKHYLA6FDYVU («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factN6EZXD52DFSH : ¬(AlexandrovDiscrete (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOI4UOGAK7OQB («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factXPBTCNZYTAGH : ¬(TopologyByExample.ScottTopologySpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact6MHNDSQAWLDB («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem fact5L2IFYIPKEPU : ¬(TopologyByExample.BSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTIOTT2R6ZGWP («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factT7R3SI5KFTHF : ¬(TopologyByExample.CSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQ5WRR5GNUW52 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factBYQIL6FAB2W5 : TopologyByExample.CoreCompactSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factFX44AZGZRC3D Shared01.factKT6GV5TMA3MQ («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factTFRJKNGQ6W4M : TopologyByExample.CoreCompactSpace (sp3WI7RAI7Z6ZJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factPAAJQWDLLI5H factBYQIL6FAB2W5 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factY3SSRDY5HALE : ¬(CompactSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factFFB4FLLUSQ2K («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factAZ4V2I76WQUY : LocallyCompactSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factC6EDI6ZOXDDB Shared01.factXIA5COMCQEQC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5CRLLX5XFAQ5 : LocallyCompactSpace (sp3WI7RAI7Z6ZJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO2WBQ3CKJSPA factAZ4V2I76WQUY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factS4WG2KMU2GX3 : PrespectralSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact6K5GXVBL2ABJ Shared01.factEP5AN2U7PLTF («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factISY52RTBE5D3 : PrespectralSpace (sp3WI7RAI7Z6ZJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factYWDJMWQ3VXYU factS4WG2KMU2GX3 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factEKWPE4OPQ26X : TopologyByExample.CoherentSpace (sp3WI7RAI7Z6ZJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact6K26B2NAWL3K Shared01.fact3IB6TK5RS2WB («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factYT6GNUL65OYO : ¬(TopologicalSpace.NoetherianSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEBKJZ2W3V2GL («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factBRYQE3SYNOZ6 : ¬(ZeroDimensionalSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factULSZPPR6MMVE («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factSBUIR6VMLQ5K : ¬(Finite (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact3PCI24ENLMYF («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factASZV7WIXULLV : ¬(Countable (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factZB6ASR4NVNGO («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factPIBK6RW7EITU : FirstCountableTopology (sp3WI7RAI7Z6ZJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factPFVCTJAWE3TN Shared01.factAG73E2CFQWVI («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factER7NLYN446V5 : ¬(SecondCountableTopology (sp3WI7RAI7Z6ZJ)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factBLEV3TTQIFFU («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factYT75OQXDJE66 : ¬(BaireSpace (spFFZ4APT2HCDD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTZUWRASEX667 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factHWDNVA7QCANV : ¬(BaireSpace (sp3WI7RAI7Z6ZJ)) :=
  propLogicAHF5TYLWUN4T _ _ _ factYT75OQXDJE66 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem factRS7X4TVJPD2F : T0Space (sp3WI7RAI7Z6ZJ) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factTY6IFWITBTK2 Shared01.factVHPWYY3JSZ6I («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (spFFZ4APT2HCDD)))
private theorem fact4I5XKHI7JYTB : ¬(TopologyByExample.TDSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factW4P7MW67YTP7 («conditional_rule.open-extension-t-d» (X := (sp3WI7RAI7Z6ZJ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVZPUUVAC3EVO : Nonempty (sp3WI7RAI7Z6ZJ) := by
  have h768 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  let : Nonempty TopologyByExample.OmegaOne := h768
  have h767 : Nonempty (sp3WI7RAI7Z6ZJ) := inferInstance
  exact h767
private theorem factXEH6S3D5CLEO : ¬(T1Space (sp22PVN24BXDSU)) :=
  have _h769 : Nonempty (sp3WI7RAI7Z6ZJ) := conditionVZPUUVAC3EVO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factFYXZBLH2QAWV : ¬(TopologyByExample.KCSpace (sp22PVN24BXDSU)) :=
  have _h772 : Nonempty (sp3WI7RAI7Z6ZJ) := conditionVZPUUVAC3EVO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factEZMSBYSIPWQY : ¬(T2Space (sp22PVN24BXDSU)) :=
  have _h775 : Nonempty (sp3WI7RAI7Z6ZJ) := conditionVZPUUVAC3EVO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factQ3VOOYGEPACH : ¬(TopologyByExample.DSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ fact6KM4HLLIPETM («conditional_rule.open-extension-d-space» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factSDVLWC3KFZ4K : ¬(TopologyByExample.WellFilteredSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factHSGFSSEG3NPB («conditional_rule.open-extension-well-filtered» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factPN7NI726WNRZ : ¬(TopologyByExample.SoberSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factZWMPZVVVWDPU («conditional_rule.open-extension-sober» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factNKZ5VH2DOXWS : ¬(AlexandrovDiscrete (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factN6EZXD52DFSH («conditional_rule.open-extension-alexandrov» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factBPCJFP6RXK2C : ¬(TopologyByExample.ScottTopologySpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factXPBTCNZYTAGH («conditional_rule.open-extension-scott» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factWMPWLS7L2UV2 : ¬(TopologyByExample.BSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ fact5L2IFYIPKEPU («conditional_rule.open-extension-b-space» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factFVLPLPE7ZS5M : ¬(TopologyByExample.CSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factT7R3SI5KFTHF («conditional_rule.open-extension-c-space» (X := (sp3WI7RAI7Z6ZJ)))
private theorem fact7CWIP2UEWC3F : TopologyByExample.CoreCompactSpace (sp22PVN24BXDSU) :=
  propLogic4PMWLDHUWOJX _ _ factTFRJKNGQ6W4M («conditional_rule.open-extension-core-compact» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factJX7YNPB6ZVD6 : CompactSpace (sp22PVN24BXDSU) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factQGXXQSZJR5HF : LocallyCompactSpace (sp22PVN24BXDSU) :=
  propLogic4PMWLDHUWOJX _ _ fact5CRLLX5XFAQ5 («conditional_rule.open-extension-locally-compact» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factR7BNIRT3LW4A : PrespectralSpace (sp22PVN24BXDSU) :=
  propLogic4PMWLDHUWOJX _ _ factISY52RTBE5D3 («conditional_rule.open-extension-compact-open-basis» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factR77YCAXCUCSO : TopologyByExample.CoherentSpace (sp22PVN24BXDSU) :=
  propLogic4PMWLDHUWOJX _ _ factEKWPE4OPQ26X («conditional_rule.open-extension-coherent» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factGTYJVYDAOKYJ : ¬(TopologicalSpace.NoetherianSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factYT6GNUL65OYO («conditional_rule.open-extension-noetherian» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factMKQ4RATDPHJM : ¬(ZeroDimensionalSpace (sp22PVN24BXDSU)) :=
  have _h804 : Nonempty (sp3WI7RAI7Z6ZJ) := conditionVZPUUVAC3EVO
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factBJDHDYLTOY7E : ¬(Finite (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factSBUIR6VMLQ5K («conditional_rule.open-extension-finite» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factSKA3KXZHU34G : ¬(Countable (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factASZV7WIXULLV («conditional_rule.open-extension-countable» (X := (sp3WI7RAI7Z6ZJ)))
private theorem fact3R4F6D4EQFJE : FirstCountableTopology (sp22PVN24BXDSU) :=
  propLogic4PMWLDHUWOJX _ _ factPIBK6RW7EITU («conditional_rule.open-extension-first-countable» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factYB4VPFBCTHIW : ¬(SecondCountableTopology (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factER7NLYN446V5 («conditional_rule.open-extension-second-countable» (X := (sp3WI7RAI7Z6ZJ)))
private theorem fact2CZRFLJASW5A : ¬(BaireSpace (sp22PVN24BXDSU)) :=
  propLogicNKU4AAMQSKQG _ _ factHWDNVA7QCANV («conditional_rule.open-extension-baire» (X := (sp3WI7RAI7Z6ZJ)))
private theorem factIKNIIIZ2V5PB : T0Space (sp22PVN24BXDSU) :=
  propLogic4PMWLDHUWOJX _ _ factRS7X4TVJPD2F («conditional_rule.open-extension-t0» (X := (sp3WI7RAI7Z6ZJ)))
private theorem fact646E3RHMCH3T : TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHLMBJWUVYDD2 Shared01.factLHEQIMVJ6WC5 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factXQIPEDPE7YS2 : TopologyByExample.TDSpace (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ fact646E3RHMCH3T («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7I7SDF3LLMXR : Nonempty ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) := by
  have h824 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  let : Nonempty TopologyByExample.OmegaOne := h824
  have h823 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h823
private theorem factRDJ2E6YMTCYW : ¬(T1Space (spQH72NFMXEN5H)) :=
  have _h825 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) := condition7I7SDF3LLMXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factDRAJ5ZEY6PMY : ¬(TopologyByExample.KCSpace (spQH72NFMXEN5H)) :=
  have _h828 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) := condition7I7SDF3LLMXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factMBS7YS6XIOP2 : ¬(T2Space (spQH72NFMXEN5H)) :=
  have _h831 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) := condition7I7SDF3LLMXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact7RYPPXAQ5LEG : ¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAIOI5P4YWEAC («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact77I4DDWZBD3K : ¬(TopologyByExample.DSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ fact7RYPPXAQ5LEG («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factWFCQYSYWKSJM : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factK5LQYKNMGYGJ («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factQSF3LWDY34B5 : ¬(TopologyByExample.WellFilteredSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factWFCQYSYWKSJM («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact5R7Y5CCJLLMY : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXDTMJWGRKPOM («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact3Q5D2CL3I33U : ¬(TopologyByExample.SoberSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ fact5R7Y5CCJLLMY («conditional_rule.open-extension-sober» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factZCIN2VFPXKY7 : ¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOI4UOGAK7OQB («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact77242VCEIBOW : ¬(AlexandrovDiscrete (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factZCIN2VFPXKY7 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factWKWXOVF4PNB5 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6MHNDSQAWLDB («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factVWRLT5N3AJGW : ¬(TopologyByExample.ScottTopologySpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factWKWXOVF4PNB5 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factGRQUAOJQBMPS : ¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTIOTT2R6ZGWP («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factAJFIB4XCT5HJ : ¬(TopologyByExample.BSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factGRQUAOJQBMPS («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factKCQWSX4SS2UU : ¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ5WRR5GNUW52 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact2CJPMRRAMY5B : ¬(TopologyByExample.CSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factKCQWSX4SS2UU («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factNKBSU2YLJAMJ : TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPAAJQWDLLI5H Shared01.factKT6GV5TMA3MQ («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact2OQNDSMOXHGQ : TopologyByExample.CoreCompactSpace (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ factNKBSU2YLJAMJ («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factEVLUODX43LVS : CompactSpace (spQH72NFMXEN5H) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factF6VCQQIXVEWR : LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO2WBQ3CKJSPA Shared01.factXIA5COMCQEQC («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact6FASWJDGSOFE : LocallyCompactSpace (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ factF6VCQQIXVEWR («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factRYGLTYOETVRN : PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYWDJMWQ3VXYU Shared01.factEP5AN2U7PLTF («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factCPJFL6E2YVZL : PrespectralSpace (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ factRYGLTYOETVRN («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factW6LUFRV5BW4N : TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6K26B2NAWL3K Shared01.factA4WRATUOMDMO («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5L43B3T7TIN6 : TopologyByExample.CoherentSpace (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ factW6LUFRV5BW4N («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factKNYHBRPCITAP : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEBKJZ2W3V2GL («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factHNIJTNXJTFKV : ¬(TopologicalSpace.NoetherianSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factKNYHBRPCITAP («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factGZUKK45GIEJE : ¬(ZeroDimensionalSpace (spQH72NFMXEN5H)) :=
  have _h884 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) := condition7I7SDF3LLMXR
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factWBPC75ZGFRLU : ¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factH3WVP4FM6NDB («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factGCEZTQUIVLAB : ¬(Finite (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factWBPC75ZGFRLU («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factJ7BALIRUI3ZF : ¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZB6ASR4NVNGO («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factRQVLLZNN7FYA : ¬(Countable (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factJ7BALIRUI3ZF («conditional_rule.open-extension-countable» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factTDAYBPX5BVDT : FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPFVCTJAWE3TN Shared01.factBDTKBEUNK3GM («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factXZE7MJPNYE3R : FirstCountableTopology (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ factTDAYBPX5BVDT («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factRDPTGWHUP6TZ : ¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBLEV3TTQIFFU («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact4PBTIAIDBOBQ : ¬(SecondCountableTopology (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factRDPTGWHUP6TZ («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factTUOL5AMR4IX7 : ¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTZUWRASEX667 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact55HFBRTPTQCS : ¬(BaireSpace (spQH72NFMXEN5H)) :=
  propLogicNKU4AAMQSKQG _ _ factTUOL5AMR4IX7 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factQ7XNVV5I7HOY : T0Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTY6IFWITBTK2 Shared01.factEQDQLJCEMTLY («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factKDY4HMCPBKMS : T0Space (spQH72NFMXEN5H) :=
  propLogic4PMWLDHUWOJX _ _ factQ7XNVV5I7HOY («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact6F6J6JZSVZNJ : ¬(TopologyByExample.TDSpace (spGL52WIWBKNWU)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factP35IATEOFKZ4 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factEGWM5H3CQ7XQ : ¬(T1Space (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factCJJRREHAMV2K : ¬(TopologyByExample.KCSpace (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem fact56K77NZ5TWXH : ¬(T2Space (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factDS6WN7KDY6BW : ¬(TopologyByExample.DSpace (spGL52WIWBKNWU)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact27TDNXPPR4MO («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factRWL4HVB5C7LN : ¬(TopologyByExample.WellFilteredSpace (spGL52WIWBKNWU)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factMB6ZOLBFEHP5 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factFJ7NPNTTFHMO : ¬(TopologyByExample.SoberSpace (spGL52WIWBKNWU)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPKHYLA6FDYVU («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factIVG27VEAHYGL : ¬(AlexandrovDiscrete (spFFZ4APT2HCDD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5UM4TTQW5FL6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factJ4HFL6TPUYJF : ¬(AlexandrovDiscrete (spGL52WIWBKNWU)) :=
  propLogicAHF5TYLWUN4T _ _ _ factIVG27VEAHYGL («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factLMUEYF3PJ7TK : TopologyByExample.ScottTopologySpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factOEZZWKPIXIZM Shared01.factUVWV67TTQJJ7 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factOMFZJ7V2IPG6 : TopologyByExample.ScottTopologySpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSG5BPCZS42BX factLMUEYF3PJ7TK («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factNCOZONTJGHMU : TopologyByExample.BSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factALZV6OB27M36 Shared01.factTUXARH3HBWSN («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57RGLBL4UHIQ : TopologyByExample.BSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factG5ADTQPA5MSN factNCOZONTJGHMU («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factEAZVWD64WIA5 : TopologyByExample.CSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZXJUV5CLLBTX Shared01.factX3C6G6LOH6C6 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factDCKJNHGJ4DPY : TopologyByExample.CSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factEJ5RTKBDAWXR factEAZVWD64WIA5 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factLQPO6PW5G652 : TopologyByExample.CoreCompactSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSQ3G2DPH4GBJ factBYQIL6FAB2W5 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factXS4EHDVPACVB : CompactSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAAAFGIPYQYHS Shared01.factHDVEPTKJKDBU («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factZNJLN2USSUQ6 : CompactSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factCWQN66X35RGP factXS4EHDVPACVB («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factGUAF5TM4ODYQ : LocallyCompactSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factBZMFL7VBRMKF factAZ4V2I76WQUY («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factDLX2VYLSP63D : PrespectralSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factSHB2EJER23AF factS4WG2KMU2GX3 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factEGHTWY4GJQLO : TopologyByExample.CoherentSpace (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factFH7UPCXXE4IB Shared01.fact3IB6TK5RS2WB («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factWFT7I75AKPNB : ¬(TopologicalSpace.NoetherianSpace (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factQZHWN34JATVB : ¬(ZeroDimensionalSpace (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factE5R7B5MRZB2E («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factK5ODA5QPYDOQ : ¬(Finite (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factEJZIEGPAZNFU («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factO44UQDQHC2VT : ¬(Countable (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factADWRJF3PAVUS («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem fact5WPCONXWW4GT : FirstCountableTopology (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factO6DBYFBTQIVR Shared01.factAG73E2CFQWVI («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factDNF5CXUYJYG2 : ¬(SecondCountableTopology (spGL52WIWBKNWU)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact24FFZST22NSC («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factVHKVIMWVGPCG : ¬(BaireSpace (spGL52WIWBKNWU)) :=
  propLogicAHF5TYLWUN4T _ _ _ factYT75OQXDJE66 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem fact44XHDKJNMJFA : T0Space (spGL52WIWBKNWU) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.factVHPWYY3JSZ6I («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (spFFZ4APT2HCDD)))
private theorem factIISJKHH6G5NM : ¬(T1Space (spEAIYCUDFJXGZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEEKDNIVHPYVJ («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact6EKGK7HT7UXJ : ¬(TopologyByExample.KCSpace (spEAIYCUDFJXGZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUG7JHNOK6HWE («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factSSI6FGLDTK7C : ¬(T2Space (spEAIYCUDFJXGZ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVJY6II5PMJP5 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact2LFJVXARXPNP : ¬(CompactSpace (spEAIYCUDFJXGZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUP33CJPWTQMB («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factUN4QBLDWO2JA : ¬(ZeroDimensionalSpace (spEAIYCUDFJXGZ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact36XB3JK4JKV2 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact5UNIZDAK3V6J : ¬(T1Space (spHNCZPGD4RQGM)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factHCX4CUHFM24X («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factVYDHQF7KH4ZZ : ¬(TopologyByExample.KCSpace (spHNCZPGD4RQGM)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factC7WM3UPDBCER («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factWYLUWEFBYH2P : ¬(T2Space (spHNCZPGD4RQGM)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factZHFQ6KCPJYIA («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factXTUSTECLPFN4 : ¬(CompactSpace (spHNCZPGD4RQGM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factUP33CJPWTQMB («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3ZEG4FQVX2TU : ¬(ZeroDimensionalSpace (spHNCZPGD4RQGM)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact36XB3JK4JKV2 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factMX2MQXQ7OT7Y : TopologyByExample.TDSpace (sp6QEBINTKVZKT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3GCCZO5ZIVJM Shared01.factJ7VNFSP7MZZ4 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact3TQZKCRIER32 : ¬(T1Space (sp6QEBINTKVZKT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2FAYZSKBKWQI («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factAXPD66M3MTU5 : ¬(TopologyByExample.KCSpace (sp6QEBINTKVZKT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factD3HPC4JWWPO5 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factFA3ZLNH7QXPJ : ¬(T2Space (sp6QEBINTKVZKT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3LB3KRO6J4MV («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factO2IMV2LO7WFD : TopologyByExample.DSpace (sp6QEBINTKVZKT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factUCVUKE6HUYY3 Shared01.factJGL7DJXA7Q52 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact4H4MWDJMSO3A : ¬(TopologyByExample.WellFilteredSpace (sp6QEBINTKVZKT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factKA5E7KEYEJJG («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factXBCDSVD5627A : ¬(TopologyByExample.SoberSpace (sp6QEBINTKVZKT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact42FI3SLLWZMT («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact3N7BTMY46OLT : ¬(AlexandrovDiscrete (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPRYLEUSDEGRT («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factLMWBSL2TOMIV : ¬(TopologyByExample.ScottTopologySpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact73DMTEOWDKX6 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factM26BAS5QGR3H : ¬(TopologyByExample.BSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJGIGR2NCHQ73 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact4SHQA3ZWK4LX : ¬(TopologyByExample.CSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRQN5V4CIQWCM («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factSCR4AMKVQBRK : ¬(TopologyByExample.CoreCompactSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXGS7AD7TLEZI («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factYJUU3RYU5ICO : ¬(CompactSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUP33CJPWTQMB («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact2GEYYVYNCEWR : ¬(LocallyCompactSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMTZKSVC4I65X («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factI7D6JEZYTVWP : ¬(PrespectralSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factV64KGGWDINHS («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factZ6ZPDQIVVYML : TopologyByExample.CoherentSpace (sp6QEBINTKVZKT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3ANM5EVTUOQR Shared01.factQPMDKG3EVMYS («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factQ5ZCHA7LANDK : ¬(TopologicalSpace.NoetherianSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPMO66NZO3QNG («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factXS7BXAGV3Z5A : ¬(ZeroDimensionalSpace (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact36XB3JK4JKV2 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factMTEURDZRZOGB : ¬(Finite (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTFAQMYOMKIHI («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factXIFTNFH4OSUF : ¬(Countable (sp6QEBINTKVZKT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6BWYIK7V7KTA («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factBJPKA2WDVSNP : FirstCountableTopology (sp6QEBINTKVZKT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZTEDEN2QCOBF Shared01.factUF3ANMUFPCIV («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact4VZQNMPNADHB : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact4P6RP6FBJUFD («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
private theorem fact4LXYJMNBNAUK : SecondCountableTopology (sp6QEBINTKVZKT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7U7FZLLGY5WS fact4VZQNMPNADHB («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factNHKN7BVCA3VY : ¬(BaireSpace (sp6QEBINTKVZKT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPH25VSRCHTZ5 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factQH6HZHBNLGG4 : T0Space (sp6QEBINTKVZKT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact75JSLC3QYYE4 Shared01.fact55QNYQDV6BTH («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem factBRALFAG7TJZ3 : T1Space (sp6JK4HGFHLZU7) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factLOHJGZYP3XMQ Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem factY3DITNJXP25S : ¬(TopologyByExample.KCSpace (sp6JK4HGFHLZU7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem factYFA55ARMZUD5 : ¬(T2Space (sp6JK4HGFHLZU7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact3D4QMRODYNA3 : ¬(CompactSpace (sp6JK4HGFHLZU7)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUP33CJPWTQMB («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact2NBOZ6YNINIW : ¬(ZeroDimensionalSpace (sp6JK4HGFHLZU7)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJSWYPT4YJMWV («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem factBQRRUQ65RSH3 : TopologyByExample.TDSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factICZGWEBFLQDJ Shared01.factFAYQ5LY2GB6I («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factRHGV2KES6T5D : T1Space (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZYUIJW5DLJU4 Shared01.fact3VXDTSFHJJO3 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact4H222NM3XUWS : ¬(TopologyByExample.KCSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factFZBLDKHZNPSN : ¬(T2Space (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact3ECBEKYBYJKU : TopologyByExample.DSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCIEOI36UW57O Shared01.factR3VZA34DUXVI («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact3US5H2JG7U6J : ¬(TopologyByExample.WellFilteredSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRDLYFJWASDVR («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factW7QOIWTHB6F3 : ¬(TopologyByExample.SoberSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPTMRBMHEAB2K («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factYWQIMJXUSQ3Y : ¬(AlexandrovDiscrete (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factF7U4TIN7NXS6 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factWV7WUOMVWQNM : ¬(TopologyByExample.ScottTopologySpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factECOILH6G4XGO («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factUSZVL337QQCW : ¬(TopologyByExample.BSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factETMB6X3V2AFG («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factTEZIR5PPQXJU : ¬(TopologyByExample.CSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factU4DREDVSXQND («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factRDVG5QSJAP3N : TopologyByExample.CoreCompactSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZ26TMH7ILWQM Shared01.factTVW4ARWIQNX4 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factKVY5QBYSXIUF : ¬(CompactSpace (spJT7L57JDYDFU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factHKZSSVAMQ2O7 : LocallyCompactSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKNL3O56T6ZYZ Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factTE2PGVPGESCD : ¬(PrespectralSpace (spJT7L57JDYDFU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR5DFXHIJOIF3 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factXQH52SUI4CSW : TopologyByExample.CoherentSpace (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6VLD7ODSNID2 Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factCRYBGPDLO6WH : ¬(TopologicalSpace.NoetherianSpace (spJT7L57JDYDFU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNRXVRVMF7TP («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factQJG5D5ECIECV : ¬(ZeroDimensionalSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJSWYPT4YJMWV («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factBMDFLXHPK7VX : ¬(Finite (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factDG5UEV5DQSC7 : ¬(Countable (spJT7L57JDYDFU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6OV5A7YBMQYM («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factBSZUF44F3JVG : FirstCountableTopology (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact52SMZN62O4WC Shared01.factJ476K57ZPHUB («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factLF36VIMH25IY : SecondCountableTopology (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKJFJWXQXGZPF Shared01.fact4P6RP6FBJUFD («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factRATVGOHHUVT5 : ¬(BaireSpace (spJT7L57JDYDFU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAAA7HVBEQ3IS («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factMWZOY7MFKFRE : T0Space (spJT7L57JDYDFU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATKWYG6JBMUQ Shared01.factPB6WJRHL67RS («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem factU52DZ3NTEDQ5 : ¬(T1Space (sp7JTLAWC6IK4Q)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact3ABJP7LXBL3J («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factYFMXSQUSZKZH : ¬(TopologyByExample.KCSpace (sp7JTLAWC6IK4Q)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factXKAJAKQCG5QU («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact6SJ4PEZHUG2H : ¬(T2Space (sp7JTLAWC6IK4Q)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factJLB2L43RNLFC («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact73DTAU5NNIE2 : ¬(CompactSpace (sp7JTLAWC6IK4Q)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factTHHTKWQCMWS4 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factHE43PBOHDDGV : ¬(ZeroDimensionalSpace (sp7JTLAWC6IK4Q)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factA2VHWJ6ECERR («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem factQHTLDD7WUFNN : ¬(T1Space (spS666RV3ODQ2E)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHCX4CUHFM24X («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factGLMZVZQ32D54 : ¬(TopologyByExample.KCSpace (spS666RV3ODQ2E)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factC7WM3UPDBCER («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factKTLRBTMKW7OF : ¬(T2Space (spS666RV3ODQ2E)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZHFQ6KCPJYIA («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact2LXG5B7KQXIN : ¬(CompactSpace (spS666RV3ODQ2E)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZ7AAQOU6DHV2 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5Q2DFNWNDVIY : ¬(ZeroDimensionalSpace (spS666RV3ODQ2E)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factD23XLZZHORSK («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factATXVSYWW2BBS : ¬(BaireSpace (spS666RV3ODQ2E)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factF3XJ3VFVJ6FX («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (ℚ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factLWE4MQSDAFIH : ¬(TopologyByExample.TDSpace (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOKJUHPZIUWTR («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factZKNP547HV23W : ¬(T1Space (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQD4DD52PRMTR («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact65P3U6FD4TYF : ¬(TopologyByExample.KCSpace (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAVLKAHSJ3CPE («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factGZGT5DYFW5BG : ¬(T2Space (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXITP4BSNYBRS («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factHCD6F7HNO55X : ¬(TopologyByExample.DSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUDBE6KXBLOKE («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factPAS242XDSQVE : ¬(TopologyByExample.WellFilteredSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ6L4BIUCEFB5 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factSASITDJP73UD : ¬(TopologyByExample.SoberSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWYKRPBNJNKYO («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact2ZFB3HZAHOSQ : ¬(AlexandrovDiscrete (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5UM4TTQW5FL6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factTYN3RBBHZ7DS : ¬(TopologyByExample.ScottTopologySpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIVKD5T7FJG2E («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factICCLXWFUB3TY : ¬(TopologyByExample.BSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factF22OZIL335DS («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factRCZMAC5O6UX7 : ¬(TopologyByExample.CSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLVWXNTBETPTW («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factLZS62VIOCHBZ : TopologyByExample.CoreCompactSpace (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFX44AZGZRC3D Shared01.factBNUYGUKBH5DE («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factAJXRKS2ID524 : CompactSpace (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAAAFGIPYQYHS Shared01.factW2EV2W3W6RIH («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factDG5MKA6REXXI : LocallyCompactSpace (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factC6EDI6ZOXDDB Shared01.fact325GCEDZSTBE («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact2VQYM7JLJ6DF : PrespectralSpace (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6K5GXVBL2ABJ Shared01.factYTQ6NYJZTHJY («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact6TBFTWYCDLOD : ¬(TopologyByExample.CoherentSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWPYAUVNOHJ5U («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factWWO2IBT25BWA : ¬(TopologicalSpace.NoetherianSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVRLRGDWS4JXB («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factSQTSF7RDG2B4 : ¬(ZeroDimensionalSpace (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7QQHVJKBGLVD («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factTBC5BFR4U4MJ : ¬(Finite (spEYAZRMDUC5SX)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPY63BF6HWITM («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factEZHCXHM6QW5I : Countable (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXE5CXQ56HP4I Shared01.factKOH7EDVGF5II («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factIAEJFX7YA4VY : FirstCountableTopology (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factXV6B2QFI6RBE Shared01.factDRF7HBD5LNTN («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factGG6CXAAAV7KE : SecondCountableTopology (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact46I3YX5YSTQR Shared01.factRTHRDUQ6JRAF («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factRO77JZIVLVMP : ¬(BaireSpace (spEYAZRMDUC5SX)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUOA33YHRIMGH («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factGOES6LZKXDPN : T0Space (spEYAZRMDUC5SX) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact3LZTLRILLSOZ Shared01.factZZZCVQI35C5E («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact4RCEPCACMG3W : ¬(TopologyByExample.TDSpace (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factOKJUHPZIUWTR («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factQQZ7KDCWGRY6 : ¬(T1Space (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factQD4DD52PRMTR («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factQDX7Q2VB62OR : ¬(TopologyByExample.KCSpace (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factAVLKAHSJ3CPE («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factOLDVAMSVTENR : ¬(T2Space (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factXITP4BSNYBRS («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact5N47WBZS7ECS : ¬(TopologyByExample.DSpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factGQAO6YLR3ZFT («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factWC64HWMGPJNX : ¬(TopologyByExample.WellFilteredSpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact6SKAPINY4UMN («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact2QNR4GGNNEMA : ¬(TopologyByExample.SoberSpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factS2HKVUDAMCEA («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact7DO5GQQ4JLSI : ¬(AlexandrovDiscrete (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact5UM4TTQW5FL6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factSYMP3QPFBNMA : ¬(TopologyByExample.ScottTopologySpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact2JLX44M2EVJL («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factYGJPJOSBQEXP : ¬(TopologyByExample.BSpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factF67DREM5X4M4 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factNMML3ZYUYJEH : ¬(TopologyByExample.CSpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factSGOEP2XUCD46 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factSOREJMHKFLPE : TopologyByExample.CoreCompactSpace (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factFX44AZGZRC3D Shared01.factBDXI5BJBABEV («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factKZWLBFZIEDQ4 : CompactSpace (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factAAAFGIPYQYHS Shared01.factCWXITZPUB3AI («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factWX3DHYMTXFYZ : LocallyCompactSpace (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factC6EDI6ZOXDDB Shared01.factPPEGGTX3NZF2 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factUSLCFZFDEQW6 : PrespectralSpace (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact6K5GXVBL2ABJ Shared01.factZR6XIF7NW63P («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factMMF4NNWLWGQG : TopologyByExample.CoherentSpace (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factVLO7RM7YHXUQ Shared01.factKP3AQVFCDPPV («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factXXGEHEOR5SCG : TopologicalSpace.NoetherianSpace (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact2VK2RF4USP5R Shared01.fact2G7BBGXICV4R («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factP7IBBQD7KYV6 : ¬(ZeroDimensionalSpace (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact7QQHVJKBGLVD («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factNBUNIBC3MM6T : ¬(Finite (spYZDIWQMGK5BT)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factPY63BF6HWITM («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factYE6S2A2ZLKCF : Countable (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factXE5CXQ56HP4I Shared01.factIY3EWOSYHJ2C («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factCDFXRWEC4L7P : FirstCountableTopology (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factXV6B2QFI6RBE Shared01.fact7SKGLAQKSY5I («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factQFCLECQMJXM7 : SecondCountableTopology (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact46I3YX5YSTQR Shared01.factYJGY3C5SNWUJ («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact7EE7IOGWKGLD : ¬(BaireSpace (spYZDIWQMGK5BT)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factWZJVBH7HEID4 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact7E7O2WKNC7EC : T0Space (spYZDIWQMGK5BT) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact3LZTLRILLSOZ Shared01.factNJFRJUKAOKFA («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem factY3MKSFYZXSZT : TopologicalSpace.NoetherianSpace (spFFZ4APT2HCDD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2VK2RF4USP5R Shared01.factEJJZLRK2G5EH («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factUPZV6KDKFOVW : ¬(Finite (spFFZ4APT2HCDD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPY63BF6HWITM («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factZ63PGNWUFEM7 : T1Space (spN5F2YSCV3GXZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7Q57PEG23H5F Shared01.factSLNXFEIEW5TO («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factSVSMST3U2EMB : ¬(TopologyByExample.KCSpace (spN5F2YSCV3GXZ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAEWOEGVFGEJU («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factBLY4LO4QNVRE : ¬(T2Space (spN5F2YSCV3GXZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5UOXRVU5EYUJ («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factY6NRXILVDMSN : ¬(ZeroDimensionalSpace (spN5F2YSCV3GXZ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKK2KANF6RTMC («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factUX7SXTSDD7XZ : BaireSpace (spN5F2YSCV3GXZ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTYLQSJ5SQG5N Shared01.factODVVCW3BNPLU («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem factFHDIQ327DCKL : ¬(TopologyByExample.TDSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVGP5XTZ37T3J («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34TI6M2XTMHS : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h1233 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1233
  have h1232 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1233
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAYGR3QESLYNK : Nonempty ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := by
  have h1234 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition34TI6M2XTMHS
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h1234
  have h1231 : Nonempty ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := inferInstance
  exact h1231
private theorem factN2XN6ZII3T4K : ¬(T1Space (sp32DYYMGRXJ4D)) :=
  have _h1235 : Nonempty ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := conditionAYGR3QESLYNK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factT5TAPHHZGP4X : ¬(TopologyByExample.KCSpace (sp32DYYMGRXJ4D)) :=
  have _h1238 : Nonempty ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := conditionAYGR3QESLYNK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factBU63RB4AXXHM : ¬(T2Space (sp32DYYMGRXJ4D)) :=
  have _h1241 : Nonempty ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := conditionAYGR3QESLYNK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factK7DFGIA3SFWU : TopologyByExample.DSpace (sp32DYYMGRXJ4D) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factSO3HQWW73OHQ («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact7CM7CLXC6ZIG : TopologyByExample.WellFilteredSpace (sp32DYYMGRXJ4D) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factY32YOUO2XFZY («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factOHARB6Q3Q6BW : ¬(TopologyByExample.SoberSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCI43H7AJW47I («conditional_rule.open-extension-sober» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factG3MHYZBSPGU2 : ¬(AlexandrovDiscrete (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact65LCNAOVPCDP («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact2T3X4AMWTZ4B : ¬(TopologyByExample.ScottTopologySpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factC5NFGGCEBG37 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factMX2ILYSOV2HQ : ¬(TopologyByExample.BSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factSAQETAEKE6O2 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factVOAW3VQJQ3YW : ¬(TopologyByExample.CSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factULGQ6LBUICQ5 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factB2QP3ZVT3CXP : ¬(TopologyByExample.CoreCompactSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factBXL2XW4J66RC («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factZJWPFP5R7GL4 : CompactSpace (sp32DYYMGRXJ4D) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factF5PMBO6RCLOA : ¬(LocallyCompactSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factGVBWYCHCQWNQ («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factIWJK427C7IE7 : ¬(PrespectralSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact7Z4IOFFKCOMM («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact6CUYTDFY7D2J : ¬(TopologyByExample.CoherentSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCVRT5L63UBUZ («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factCS4QUELN636I : ¬(TopologicalSpace.NoetherianSpace (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factW7USCABVY362 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factKX2Q5R3NFODS : ¬(ZeroDimensionalSpace (sp32DYYMGRXJ4D)) :=
  have _h1270 : Nonempty ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := conditionAYGR3QESLYNK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factBDQDHYOFAVCI : ¬(Finite (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factSBS3O6E4WYQV («conditional_rule.open-extension-finite» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factOBCWBCWX42WZ : ¬(Countable (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact33625M3KUB3M («conditional_rule.open-extension-countable» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact5SHZCZSTBKMP : ¬(FirstCountableTopology (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factRO3DY2APPFO7 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factNIASEO22RUSH : ¬(SecondCountableTopology (sp32DYYMGRXJ4D)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3M2CXCKXRDYY («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem fact5EGN5MN2CXYB : BaireSpace (sp32DYYMGRXJ4D) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact3AHRCDGCELQX («conditional_rule.open-extension-baire» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factTYWLHY2CW555 : T0Space (sp32DYYMGRXJ4D) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factOQF2OLJR3T4P («conditional_rule.open-extension-t0» (X := ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))
private theorem factLZXNGZIDYCQH : TopologyByExample.TDSpace (spOBFYKM3DRQRH) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factRVIXAB7E52IA («conditional_rule.open-extension-t-d» (X := (spN5F2YSCV3GXZ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionPWVNCKLMD3EJ : Nonempty TopologyByExample.Telophase := by
  have h1288 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2NX7UJN7B32D : Nonempty (spN5F2YSCV3GXZ) := by
  have h1289 : Nonempty TopologyByExample.Telophase := conditionPWVNCKLMD3EJ
  let : Nonempty TopologyByExample.Telophase := h1289
  have h1287 : Nonempty (spN5F2YSCV3GXZ) := inferInstance
  exact h1287
private theorem factJ3AY2G6W7AQA : ¬(T1Space (spOBFYKM3DRQRH)) :=
  have _h1290 : Nonempty (spN5F2YSCV3GXZ) := condition2NX7UJN7B32D
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (spN5F2YSCV3GXZ)))
private theorem factUVKO5ZGE35X4 : ¬(TopologyByExample.KCSpace (spOBFYKM3DRQRH)) :=
  have _h1293 : Nonempty (spN5F2YSCV3GXZ) := condition2NX7UJN7B32D
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := (spN5F2YSCV3GXZ)))
private theorem factPWZQDHX5IAY5 : ¬(T2Space (spOBFYKM3DRQRH)) :=
  have _h1296 : Nonempty (spN5F2YSCV3GXZ) := condition2NX7UJN7B32D
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (spN5F2YSCV3GXZ)))
private theorem factMJEUSPIH4WC7 : TopologyByExample.DSpace (spOBFYKM3DRQRH) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factBT3FACMDXMZG («conditional_rule.open-extension-d-space» (X := (spN5F2YSCV3GXZ)))
private theorem factSNU66P2K4TW3 : TopologyByExample.WellFilteredSpace (spOBFYKM3DRQRH) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact4INRMMQHL2ZY («conditional_rule.open-extension-well-filtered» (X := (spN5F2YSCV3GXZ)))
private theorem factSPAC3266ZVEP : ¬(TopologyByExample.SoberSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVZPLFPDUJGWW («conditional_rule.open-extension-sober» (X := (spN5F2YSCV3GXZ)))
private theorem factNCYETWNJ435Q : ¬(AlexandrovDiscrete (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factILON4MALWME2 («conditional_rule.open-extension-alexandrov» (X := (spN5F2YSCV3GXZ)))
private theorem factSRJW63IGVGPZ : ¬(TopologyByExample.ScottTopologySpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factYQP7NWIIGY2E («conditional_rule.open-extension-scott» (X := (spN5F2YSCV3GXZ)))
private theorem factU4HILU23S4AO : ¬(TopologyByExample.BSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factQ5MW3EW6SHY3 («conditional_rule.open-extension-b-space» (X := (spN5F2YSCV3GXZ)))
private theorem factHMOAQLTKZ6VE : ¬(TopologyByExample.CSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact5YUXD6D3YJ2V («conditional_rule.open-extension-c-space» (X := (spN5F2YSCV3GXZ)))
private theorem factFB3OTKDBC2ZX : ¬(TopologyByExample.CoreCompactSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3I74XNB4WKHB («conditional_rule.open-extension-core-compact» (X := (spN5F2YSCV3GXZ)))
private theorem factWLA25DZA5DKI : CompactSpace (spOBFYKM3DRQRH) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (spN5F2YSCV3GXZ)))
private theorem factU6VBHYBS6O3A : ¬(LocallyCompactSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZRXMGGHXAQXV («conditional_rule.open-extension-locally-compact» (X := (spN5F2YSCV3GXZ)))
private theorem factVCMJPLZ2NOOC : ¬(PrespectralSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factV3QEXNXTCQJ5 («conditional_rule.open-extension-compact-open-basis» (X := (spN5F2YSCV3GXZ)))
private theorem factY3VUYFQUPWPV : ¬(TopologyByExample.CoherentSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factGLR4UR2JVF4T («conditional_rule.open-extension-coherent» (X := (spN5F2YSCV3GXZ)))
private theorem fact66NXERCZWLKK : ¬(TopologicalSpace.NoetherianSpace (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factOPBZWJVVHPRK («conditional_rule.open-extension-noetherian» (X := (spN5F2YSCV3GXZ)))
private theorem factEUUV7E4M5QEY : ¬(ZeroDimensionalSpace (spOBFYKM3DRQRH)) :=
  have _h1325 : Nonempty (spN5F2YSCV3GXZ) := condition2NX7UJN7B32D
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (spN5F2YSCV3GXZ)))
private theorem factX75PNTLO4LKB : ¬(Finite (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factD2ORY6UDLR3R («conditional_rule.open-extension-finite» (X := (spN5F2YSCV3GXZ)))
private theorem factEXB446Y3QQ3T : ¬(Countable (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factBA6DCXIX4CTX («conditional_rule.open-extension-countable» (X := (spN5F2YSCV3GXZ)))
private theorem factP3S6GTFDB6RT : ¬(FirstCountableTopology (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factSVUZURJPP246 («conditional_rule.open-extension-first-countable» (X := (spN5F2YSCV3GXZ)))
private theorem factKUD33HGIYS6Y : ¬(SecondCountableTopology (spOBFYKM3DRQRH)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factFLWNQSGI4SUJ («conditional_rule.open-extension-second-countable» (X := (spN5F2YSCV3GXZ)))
private theorem factMW3733AIL53O : BaireSpace (spOBFYKM3DRQRH) :=
  propLogic4PMWLDHUWOJX _ _ factUX7SXTSDD7XZ («conditional_rule.open-extension-baire» (X := (spN5F2YSCV3GXZ)))
private theorem factPD63BEBGNKJG : T0Space (spOBFYKM3DRQRH) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factXSDLMWECETYK («conditional_rule.open-extension-t0» (X := (spN5F2YSCV3GXZ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDW2T4QC2A2FD : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1341 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionKQUCQARY2LQ3 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1343 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1343
private theorem factBVO5L7Y7DVIK : ¬(TopologyByExample.TDSpace (spYCT3WJEVH4HP)) :=
  have _h1342 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1344 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXV75FOY7FAAF («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factDRXFQ5TFNZRS : ¬(TopologyByExample.TDSpace (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factBVO5L7Y7DVIK («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factLKAVCJOBOBVA : ¬(T1Space (spYCT3WJEVH4HP)) :=
  have _h1349 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1350 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factMAZTAQ4RJZOK : ¬(T1Space (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factLKAVCJOBOBVA («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factC5WTJQAYTK4G : ¬(TopologyByExample.KCSpace (spYCT3WJEVH4HP)) :=
  have _h1355 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1356 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicNACS6WE5I6RT _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factOZ62FN3LTRV5 : ¬(TopologyByExample.KCSpace (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factC5WTJQAYTK4G («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factP3VZ3EK5IEPA : ¬(T2Space (spYCT3WJEVH4HP)) :=
  have _h1361 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1362 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factLOPATHO2KURM : ¬(T2Space (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factP3VZ3EK5IEPA («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factJ5F6RR7IG3NU : TopologyByExample.DSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factU7Q5LW7FPYKQ Shared01.factZBCN2FOLQC7Q (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factHBKKFXMBILBI : TopologyByExample.DSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBSC3R53MWY6E factJ5F6RR7IG3NU («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factNBAE3ZHOMWPF : TopologyByExample.WellFilteredSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factEYACZHWSLLXW Shared01.factK6MBXUHPPWB4 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factELI2B36NXYLS : TopologyByExample.WellFilteredSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJS4IPISVKA4T factNBAE3ZHOMWPF («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factXXRMSB2XMJL5 : TopologyByExample.SoberSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVLB7YIJUDSJI Shared01.factT35I5C24B42X (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact5HA2AKFAVJGR : TopologyByExample.SoberSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact33LKSYVXYCTJ factXXRMSB2XMJL5 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factYA36LMQGTXEG : ¬(AlexandrovDiscrete (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOI4UOGAK7OQB («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem fact7LTUA5LEUEVO : ¬(TopologyByExample.ScottTopologySpace (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6MHNDSQAWLDB («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factY7YSJM445MHG : ¬(TopologyByExample.BSpace (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTIOTT2R6ZGWP («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factNPADB22AEYNV : ¬(TopologyByExample.CSpace (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ5WRR5GNUW52 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factY4CPWBPTKIZZ : TopologyByExample.CoreCompactSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factDF6EJUBPUCLW Shared01.factKB2NIGSH2ORA (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factOUOSERUX3WOI : TopologyByExample.CoreCompactSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPAAJQWDLLI5H factY4CPWBPTKIZZ («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factNMAA3UXIJWG2 : ¬(CompactSpace (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFFB4FLLUSQ2K («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem fact3OTLBGTPPYVH : LocallyCompactSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7WYZTZZPIAH3 Shared01.factOPA3HETLKDZU (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact7ZNHKCPFLT4G : LocallyCompactSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO2WBQ3CKJSPA fact3OTLBGTPPYVH («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factKGFT7CK6BA7P : PrespectralSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact7Q4LNRCFKGKB Shared01.fact4UYE6JOIFZSE (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factD2R6SCH77PG7 : PrespectralSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYWDJMWQ3VXYU factKGFT7CK6BA7P («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factXRJNZTMDJJ74 : ¬(TopologyByExample.CoherentSpace (spYCT3WJEVH4HP)) :=
  have _h1401 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1402 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicKPOH44IQ3XXS _ _ _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factSUHXGC5AE2SL : ¬(TopologyByExample.CoherentSpace (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factXRJNZTMDJJ74 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factZF5U66QY4AJL : ¬(TopologicalSpace.NoetherianSpace (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEBKJZ2W3V2GL («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factH62PY2ATLJFQ : ¬(ZeroDimensionalSpace (spYCT3WJEVH4HP)) :=
  have _h1409 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1410 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7WL4Y7ERKLNI («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factIH4XTQXC54Q2 : ¬(ZeroDimensionalSpace (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factH62PY2ATLJFQ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem fact6Y5A5IVI6LST : ¬(Finite (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3PCI24ENLMYF («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factPNCEABAOORKU : ¬(Countable (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZB6ASR4NVNGO («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factP6C4UDYAT5XM : ¬(FirstCountableTopology (spYCT3WJEVH4HP)) :=
  have _h1419 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  propLogicFMFBO3QBI4TO _ _ Shared01.factSX2XHMKG3KGF («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factJIE2CE4RDRGI : ¬(FirstCountableTopology (spY6ASGP4FDPCL)) :=
  propLogicEORSNBC7IGRK _ _ _ factP6C4UDYAT5XM («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factBSEYZA3AEDW2 : ¬(SecondCountableTopology (spY6ASGP4FDPCL)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBLEV3TTQIFFU («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factR2EGI5BWFMBT : BaireSpace (spYCT3WJEVH4HP) :=
  have _h1426 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1427 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicRZXETQMVSWNK _ _ _ _ _ _ _ Shared01.fact63EHWCN3C2NX Shared01.factOPA3HETLKDZU Shared01.factK6MBXUHPPWB4 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factHHUCZVBKVWD3 : BaireSpace (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQZKKNW75IDNL factR2EGI5BWFMBT («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factDAHLO225WCCP : T0Space (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factTNFIAOS2JDZE Shared01.factQY6YSGLNMH5W (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factIGCW7KAQCZZS : T0Space (spY6ASGP4FDPCL) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTY6IFWITBTK2 factDAHLO225WCCP («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (spYCT3WJEVH4HP)))
private theorem factPEHJ5SWAY525 : ¬(AlexandrovDiscrete (spYCT3WJEVH4HP)) :=
  have _h1435 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1436 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRJX43LQVLHQW («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factF2ZHXLNLNGVN : ¬(TopologyByExample.ScottTopologySpace (spYCT3WJEVH4HP)) :=
  have _h1439 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1440 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicCPFNERVZF2OG _ _ _ _ _ Shared01.factYJN4VKIAFWZ4 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factHONX4WCZWKAB : ¬(TopologyByExample.BSpace (spYCT3WJEVH4HP)) :=
  have _h1443 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1444 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSHNFTS5HYYDX («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factAVEJL2MAMC2B : ¬(TopologyByExample.CSpace (spYCT3WJEVH4HP)) :=
  have _h1447 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1448 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factV4G4432ARJ2A («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factCV5UUWKQBCYN : CompactSpace (spYCT3WJEVH4HP) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factENO5UV6IIRBU Shared01.factFWWFP6NJHDSG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factSET4M4V3R47F : ¬(TopologicalSpace.NoetherianSpace (spYCT3WJEVH4HP)) :=
  have _h1453 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1454 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factXHNYZJV2DMDN («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factJTQYGEFKZLKQ : ¬(Finite (spYCT3WJEVH4HP)) :=
  have _h1457 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1458 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact4YI5YFGDNS54 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factOYBFLGDDTK43 : ¬(Countable (spYCT3WJEVH4HP)) :=
  have _h1461 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  have _h1462 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5MCYWBU4YPBZ («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factKQJKYDQ55XM4 : ¬(SecondCountableTopology (spYCT3WJEVH4HP)) :=
  have _h1465 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  propLogicFMFBO3QBI4TO _ _ Shared01.fact65VI6WBZBTBW («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factMD7ZIK22ZZ3U : ¬(TopologyByExample.TDSpace (spMUAH474TCIG5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPRRAUNYALXZU («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factBPBSSMFQAVHW : ¬(T1Space (spMUAH474TCIG5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factARZSMQVGU44G : ¬(TopologyByExample.KCSpace (spMUAH474TCIG5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factEPDMIDG6TJKO : ¬(T2Space (spMUAH474TCIG5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factQJ4QHMEBV4TK : ¬(TopologyByExample.DSpace (spMUAH474TCIG5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factTCABCDOCKBEN («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factEF6255P2LLA4 : ¬(TopologyByExample.WellFilteredSpace (spMUAH474TCIG5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact2HGQ6IIYNSKP («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factH7N5MV4GLVRU : ¬(TopologyByExample.SoberSpace (spMUAH474TCIG5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact5RNLOPPKLQVS («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact3DXK3X5JTA2W : ¬(AlexandrovDiscrete (spMUAH474TCIG5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factIJGHGIBJYUS7 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factKUCCGYAQQIIG : TopologyByExample.BSpace (spMUAH474TCIG5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factBEGEPKX3RZYS Shared01.factZ2ZLJQLYIE2C («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factQYHLNI5PZJNV : CompactSpace (spMUAH474TCIG5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factENO5UV6IIRBU Shared01.factG55GBQPJYSZK («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factJQQTBK2BFIZD : PrespectralSpace (spMUAH474TCIG5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact7Q4LNRCFKGKB Shared01.factHO372FY2332T («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factISIARLK545VU : ¬(TopologicalSpace.NoetherianSpace (spMUAH474TCIG5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.factXHNYZJV2DMDN («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact37CUN5VS4P4Z : ¬(ZeroDimensionalSpace (spMUAH474TCIG5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact7WL4Y7ERKLNI («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factHPPP7JOPDZ5Y : ¬(Finite (spMUAH474TCIG5)) :=
  propLogicWFCSY5LTMVY4 _ _ _ Shared01.fact4YI5YFGDNS54 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factNF5RO7LCUYVF : ¬(Countable (spMUAH474TCIG5)) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factBA7LNW6NQBBQ («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factZTDBZ2QX6YVX : BaireSpace (spMUAH474TCIG5) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.fact63EHWCN3C2NX Shared01.factBCCKBU6PCXDJ («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem factYXKODF564CKQ : ¬(TopologyByExample.TDSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factXL67QNYHV3QU («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLSVZUOZRIE44 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) := by
  have h1503 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  let : Nonempty TopologyByExample.SpecRealSpace := h1503
  have h1502 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) := inferInstance
  exact h1502
private theorem fact3QZYAW7K4ZS5 : ¬(T1Space (sp7C6BUNL5JIST)) :=
  have _h1504 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) := conditionLSVZUOZRIE44
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factJ24F467IYFIF : ¬(TopologyByExample.KCSpace (sp7C6BUNL5JIST)) :=
  have _h1507 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) := conditionLSVZUOZRIE44
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factDCVFUW62DDKQ : ¬(T2Space (sp7C6BUNL5JIST)) :=
  have _h1510 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) := conditionLSVZUOZRIE44
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factO347LDC7PCKB : TopologyByExample.DSpace (sp7C6BUNL5JIST) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factUWOIH3XC5DEI («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factUNUJASQYWRIU : TopologyByExample.WellFilteredSpace (sp7C6BUNL5JIST) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factLJ3BLXCA5RJR («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factKPANGSAHYMVD : ¬(TopologyByExample.SoberSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factG7QQD4QD2FUP («conditional_rule.open-extension-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact26XQYB6DM7UN : ¬(AlexandrovDiscrete (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factQTPSWGJJM63Q («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factYYIWKRWMAL4P : ¬(TopologyByExample.ScottTopologySpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factA2UQYBMF2M5J («conditional_rule.open-extension-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factZUHI3TM4VAB2 : ¬(TopologyByExample.BSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact7UJOLKVRYEOY («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factM65OLJXEYSKO : ¬(TopologyByExample.CSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact4FNJI2EH3EXT («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact44UCLQA7LMIX : ¬(TopologyByExample.CoreCompactSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVK76CKUAGZAT («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact6GSJEGCVR3TH : CompactSpace (sp7C6BUNL5JIST) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact2U3XMUFEEZ22 : ¬(LocallyCompactSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factTZMDS7YK742B («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factECDVAK5B4FCF : ¬(PrespectralSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factK3LRSFAMKASP («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact7HUGEOOFZTUU : TopologyByExample.CoherentSpace (sp7C6BUNL5JIST) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factVTOOP5NOZRO4 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact6KF232HALYG2 : ¬(TopologicalSpace.NoetherianSpace (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factENIUHZ5Z4PUF («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factFDV5SUGVIADN : ¬(ZeroDimensionalSpace (sp7C6BUNL5JIST)) :=
  have _h1539 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) := conditionLSVZUOZRIE44
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factBUHALLBCWI63 : ¬(Finite (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factUEVFTN4J5SMR («conditional_rule.open-extension-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factJA6J4OAIICXQ : ¬(Countable (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factP7UBWV376BWJ («conditional_rule.open-extension-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact2OL7HKZKPLYY : ¬(FirstCountableTopology (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factPQQZMPAQA6UN («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem fact44PUJ4B53XBO : ¬(SecondCountableTopology (sp7C6BUNL5JIST)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factOYFLXKFV7GNY («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factELZPZ5PMQ4GG : BaireSpace (sp7C6BUNL5JIST) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact3NR34GGUOZIL («conditional_rule.open-extension-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factFDPZJR27AQEQ : T0Space (sp7C6BUNL5JIST) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factPSDUPDXHNFDP («conditional_rule.open-extension-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))
private theorem factDHZ4I6JNCZET : TopologyByExample.TDSpace (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factICZGWEBFLQDJ Shared01.factQBE7FCTFFC43 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factSW3WBTEWKCSG : ¬(T1Space (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact26WC4332DYCK («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact4HTIUXPBPANN : ¬(TopologyByExample.KCSpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZJ3OROQWCLAB («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact33BP5QACHLFG : ¬(T2Space (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQZFLFCUIZ473 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact4VRQI4INECB7 : TopologyByExample.DSpace (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCIEOI36UW57O Shared01.factBYEWITSN3HOE («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact5W7IFTUMCUJA : ¬(TopologyByExample.WellFilteredSpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7UKENNDWKLGF («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factKVI5ILGT3B4A : ¬(TopologyByExample.SoberSpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGGUNOJ7S2BYD («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factXO26F4USL24K : ¬(AlexandrovDiscrete (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUUE6PM4X5CYO («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factPSRHT6R63PWZ : ¬(TopologyByExample.ScottTopologySpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factETC6WPCXX22N («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact5ULLBXNPHBMP : ¬(TopologyByExample.BSpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAV4LL7ZZOPMO («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factHHTHVMCPQT3E : ¬(TopologyByExample.CSpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3RK4JSOH6P4Y («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factWJ2L4V6MZ7LZ : TopologyByExample.CoreCompactSpace (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZ26TMH7ILWQM Shared01.factG7AVQSIITBY7 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factJOYI2PU27B7P : ¬(CompactSpace (sp3RSEPPQWCEZP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact6BZEZ435ZJPK : LocallyCompactSpace (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKNL3O56T6ZYZ Shared01.factP5AV2QSTOLCS («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factCJYJ2EF5ILFE : ¬(PrespectralSpace (sp3RSEPPQWCEZP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR5DFXHIJOIF3 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact5ZRHISZNKUVO : TopologyByExample.CoherentSpace (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6VLD7ODSNID2 Shared01.factSF3IAVICRCGR («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact34SLEQ3EX752 : ¬(TopologicalSpace.NoetherianSpace (sp3RSEPPQWCEZP)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNRXVRVMF7TP («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factBI4DX6HVWP6A : ¬(ZeroDimensionalSpace (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTEG4PFVT3THK («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factWQQJVZT5Y6KS : ¬(Finite (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZXEMQM3ZBPOQ («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factL4BW7RBFUGB2 : ¬(Countable (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ3SSVYOYNHGD («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factYBWDLTJMTHTL : ¬(FirstCountableTopology (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact6AVTM4ZGO4Y5 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factRU77FEVY5PWN : ¬(SecondCountableTopology (sp3RSEPPQWCEZP)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLFO2WFK25JV6 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factU6HN6WNSFXOM : BaireSpace (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRT56VXFRD5GT Shared01.fact5A45HYFOHOHY («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact2DWJTU4V7IW5 : T0Space (sp3RSEPPQWCEZP) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATKWYG6JBMUQ Shared01.factR46RR22AMVR4 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem factJZFXC7YMY4VO : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factICZGWEBFLQDJ Shared01.factOFMCOQPHMTPG («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factQ5TS6JWECZXM : TopologyByExample.TDSpace (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ factJZFXC7YMY4VO («conditional_rule.open-extension-t-d» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h1608 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYT6SIA4DIKZK : Nonempty (ℝ × ℝ) := by
  have h1609 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h1609
  have h1610 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h1610
  have h1607 : Nonempty (ℝ × ℝ) := inferInstance
  exact h1607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTYFSUVMHL6O6 : Nonempty ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) := by
  have h1611 : Nonempty (ℝ × ℝ) := conditionYT6SIA4DIKZK
  let : Nonempty (ℝ × ℝ) := h1611
  have h1606 : Nonempty ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) := inferInstance
  exact h1606
private theorem factVW2NGGDYGSQG : ¬(T1Space (spBLA4NZQPOMGC)) :=
  have _h1612 : Nonempty ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) := conditionTYFSUVMHL6O6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factN6VJRXFHFDWU : ¬(TopologyByExample.KCSpace (spBLA4NZQPOMGC)) :=
  have _h1615 : Nonempty ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) := conditionTYFSUVMHL6O6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factGO4SY6OQZPH4 : ¬(T2Space (spBLA4NZQPOMGC)) :=
  have _h1618 : Nonempty ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) := conditionTYFSUVMHL6O6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factXGIZKNTXTA6R : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCIEOI36UW57O Shared01.factRL3XYXYEPBOL («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factYUMBIMUH2Y2U : TopologyByExample.DSpace (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ factXGIZKNTXTA6R («conditional_rule.open-extension-d-space» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factQKND6ZLHHYDI : ¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factT5DVO3OVF7M4 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factEO47VHJ67Z7L : ¬(TopologyByExample.WellFilteredSpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factQKND6ZLHHYDI («conditional_rule.open-extension-well-filtered» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factQU6ATQBTG7FI : ¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTUFFOFJB7CXT («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factBURC4A7WEVMR : ¬(TopologyByExample.SoberSpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factQU6ATQBTG7FI («conditional_rule.open-extension-sober» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem fact7V3WYDOGOJJR : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNQBWYHHTSVBQ («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factCJ7NJQGR5GRP : ¬(AlexandrovDiscrete (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ fact7V3WYDOGOJJR («conditional_rule.open-extension-alexandrov» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factPUFBJ2W3VAVN : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3UAXX4XRSDPF («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factOYVADHZKUOKX : ¬(TopologyByExample.ScottTopologySpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factPUFBJ2W3VAVN («conditional_rule.open-extension-scott» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem fact52OMTSRMYC7A : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHUVENWHFW7UQ («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factUBAZL5EC4XXR : ¬(TopologyByExample.BSpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ fact52OMTSRMYC7A («conditional_rule.open-extension-b-space» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factPZJIXFYGFZ3C : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVL7PHSZY4BLX («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factELFUGMP4RWQB : ¬(TopologyByExample.CSpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factPZJIXFYGFZ3C («conditional_rule.open-extension-c-space» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factRDSETR6IOUHP : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZ26TMH7ILWQM Shared01.factT55DLE7VLAF2 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factEJ2X5WGXQCAU : TopologyByExample.CoreCompactSpace (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ factRDSETR6IOUHP («conditional_rule.open-extension-core-compact» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factIGSTC4UDIMQS : CompactSpace (spBLA4NZQPOMGC) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factUQEZIFAJW4RW : LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKNL3O56T6ZYZ Shared01.fact7AJGR2RT5ZTI («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factFLVXYQSTRLUU : LocallyCompactSpace (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ factUQEZIFAJW4RW («conditional_rule.open-extension-locally-compact» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factF46KHXA3CSSC : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR5DFXHIJOIF3 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factN4GEDB4HP2B6 : ¬(PrespectralSpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factF46KHXA3CSSC («conditional_rule.open-extension-compact-open-basis» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem fact37DKBQLBDH3M : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6VLD7ODSNID2 Shared01.factQMMKKF7XW2XW («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact7XOL423EYSJ2 : TopologyByExample.CoherentSpace (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ fact37DKBQLBDH3M («conditional_rule.open-extension-coherent» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factHICHT3IQTCPY : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNRXVRVMF7TP («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact2YC7MSC5O5LL : ¬(TopologicalSpace.NoetherianSpace (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factHICHT3IQTCPY («conditional_rule.open-extension-noetherian» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factADEQ4AILEFCB : ¬(ZeroDimensionalSpace (spBLA4NZQPOMGC)) :=
  have _h1671 : Nonempty ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) := conditionTYFSUVMHL6O6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factZZKC3WQCSSBV : ¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact52LEVCWZUQGS («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factY7AUZHKBPEGN : ¬(Finite (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factZZKC3WQCSSBV («conditional_rule.open-extension-finite» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factEHJBWDL4CM6C : ¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factD5QXEU3T5P4D («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factQYSSD2BQ4XH3 : ¬(Countable (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factEHJBWDL4CM6C («conditional_rule.open-extension-countable» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factYFXKZ73DKKHL : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEJIVU3FKXHPN («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factA4P5ULNOYSFX : ¬(FirstCountableTopology (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factYFXKZ73DKKHL («conditional_rule.open-extension-first-countable» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factOJ3SKQESUQXG : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP7O7QYAIMTCT («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factSHPQRLAFR2GQ : ¬(SecondCountableTopology (spBLA4NZQPOMGC)) :=
  propLogicNKU4AAMQSKQG _ _ factOJ3SKQESUQXG («conditional_rule.open-extension-second-countable» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factC4MKSLMQ7ODY : BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRT56VXFRD5GT Shared01.fact3A7PB7R6OCRU («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factVFGV2YGB2LHU : BaireSpace (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ factC4MKSLMQ7ODY («conditional_rule.open-extension-baire» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem factTCT6GZPKBHOK : T0Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATKWYG6JBMUQ Shared01.fact4P3HD6SKOWSZ («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem factSR4WMM57OKDS : T0Space (spBLA4NZQPOMGC) :=
  propLogic4PMWLDHUWOJX _ _ factTCT6GZPKBHOK («conditional_rule.open-extension-t0» (X := ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))
private theorem fact3TPLGA2RICC3 : TopologyByExample.TDSpace (spWP7XHFPYJ6G2) :=
  propLogic4PMWLDHUWOJX _ _ factDGCTSIWGEA4E («conditional_rule.closed-extension-t-d» (X := (sp2LZKQ4G6XSGC)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionE7SUGDHMFGIT : Nonempty (sp2LZKQ4G6XSGC) := by
  have h1701 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  let : Nonempty TopologyByExample.OmegaOne := h1701
  have h1700 : Nonempty (sp2LZKQ4G6XSGC) := inferInstance
  exact h1700
private theorem factFBYAPGPCVL3X : ¬(T1Space (spWP7XHFPYJ6G2)) :=
  have _h1702 : Nonempty (sp2LZKQ4G6XSGC) := conditionE7SUGDHMFGIT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (sp2LZKQ4G6XSGC)))
private theorem factNHIQX5VSMKDJ : ¬(TopologyByExample.KCSpace (spWP7XHFPYJ6G2)) :=
  have _h1705 : Nonempty (sp2LZKQ4G6XSGC) := conditionE7SUGDHMFGIT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (sp2LZKQ4G6XSGC)))
private theorem factI4DPVBZGMQ2L : ¬(T2Space (spWP7XHFPYJ6G2)) :=
  have _h1708 : Nonempty (sp2LZKQ4G6XSGC) := conditionE7SUGDHMFGIT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (sp2LZKQ4G6XSGC)))
private theorem fact6GTDXVZI3VEN : ¬(TopologyByExample.DSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factKWF7JCJMXXN4 («conditional_rule.closed-extension-d-space» (X := (sp2LZKQ4G6XSGC)))
private theorem factWNCWTTTDJ2YH : ¬(TopologyByExample.WellFilteredSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factDDYWI7LMK64P («conditional_rule.closed-extension-well-filtered» (X := (sp2LZKQ4G6XSGC)))
private theorem factCIH6LYNKNDBS : ¬(TopologyByExample.SoberSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factUUK2PZDQF3YI («conditional_rule.closed-extension-sober» (X := (sp2LZKQ4G6XSGC)))
private theorem factQLNKTAZZIHHF : ¬(AlexandrovDiscrete (spWP7XHFPYJ6G2)) :=
  propLogicAHLBXSEGHYIE _ _ factLK5MPXVLS4L7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp2LZKQ4G6XSGC)))
private theorem fact64VOWR3BFBBQ : ¬(TopologyByExample.ScottTopologySpace (spWP7XHFPYJ6G2)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ factWWLOYHLE6XA7 («conditional_rule.closed-extension-scott» (X := (sp2LZKQ4G6XSGC)))
private theorem factDUZA72BWHQLU : ¬(TopologyByExample.BSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factF6QH3HYNS3JB («conditional_rule.closed-extension-b-space» (X := (sp2LZKQ4G6XSGC)))
private theorem fact5ILMWYQMODS3 : ¬(TopologyByExample.CSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factY7WPYBU3QBPG («conditional_rule.closed-extension-c-space» (X := (sp2LZKQ4G6XSGC)))
private theorem factCTXBRHHXW32Q : TopologyByExample.CoreCompactSpace (spWP7XHFPYJ6G2) :=
  propLogic4PMWLDHUWOJX _ _ factLZYMKD2M5SHA («conditional_rule.closed-extension-core-compact» (X := (sp2LZKQ4G6XSGC)))
private theorem factOWUGMBU4KYQ2 : ¬(CompactSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factVG7KNUF3L6X5 («conditional_rule.closed-extension-compact» (X := (sp2LZKQ4G6XSGC)))
private theorem factGIEPZF3AAC5Q : LocallyCompactSpace (spWP7XHFPYJ6G2) :=
  propLogic4PMWLDHUWOJX _ _ factPZ2ANQMAMMAU («conditional_rule.closed-extension-locally-compact» (X := (sp2LZKQ4G6XSGC)))
private theorem factU5MD2B5LEJYS : PrespectralSpace (spWP7XHFPYJ6G2) :=
  propLogic4PMWLDHUWOJX _ _ factBGXFTUZTLKZV («conditional_rule.closed-extension-compact-open-basis» (X := (sp2LZKQ4G6XSGC)))
private theorem fact33CQKRNZTOIF : TopologyByExample.CoherentSpace (spWP7XHFPYJ6G2) :=
  propLogic4PMWLDHUWOJX _ _ factJTPYUCI7UPYB («conditional_rule.closed-extension-coherent» (X := (sp2LZKQ4G6XSGC)))
private theorem factWEE26PHCFVWF : ¬(TopologicalSpace.NoetherianSpace (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ fact3PW76J6BT6WM («conditional_rule.closed-extension-noetherian» (X := (sp2LZKQ4G6XSGC)))
private theorem factO7YIZGHIHHFV : ¬(ZeroDimensionalSpace (spWP7XHFPYJ6G2)) :=
  have _h1737 : Nonempty (sp2LZKQ4G6XSGC) := conditionE7SUGDHMFGIT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp2LZKQ4G6XSGC)))
private theorem factVQ5G4WFKUFTL : ¬(Finite (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factMAZWKERJE5HW («conditional_rule.closed-extension-finite» (X := (sp2LZKQ4G6XSGC)))
private theorem factTQII664633UK : ¬(Countable (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factG63AJMKSYAJ5 («conditional_rule.closed-extension-countable» (X := (sp2LZKQ4G6XSGC)))
private theorem factFGKYS5426JSP : ¬(FirstCountableTopology (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ factNEJOSM4ARCLS («conditional_rule.closed-extension-first-countable» (X := (sp2LZKQ4G6XSGC)))
private theorem factJVSHRC557HV7 : ¬(SecondCountableTopology (spWP7XHFPYJ6G2)) :=
  propLogicNKU4AAMQSKQG _ _ fact5EQ7SJRIXYCZ («conditional_rule.closed-extension-second-countable» (X := (sp2LZKQ4G6XSGC)))
private theorem fact4KJTOYEZ64QZ : BaireSpace (spWP7XHFPYJ6G2) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (sp2LZKQ4G6XSGC)))
private theorem factZ5QD6TMQLH3F : T0Space (spWP7XHFPYJ6G2) :=
  propLogic4PMWLDHUWOJX _ _ factIT6EESUP5MS4 («conditional_rule.closed-extension-t0» (X := (sp2LZKQ4G6XSGC)))
private theorem fact2FP4UNZ427UY : TopologyByExample.TDSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAQMXVUCTY65Q Shared01.factOFMCOQPHMTPG («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factQGUPAUYCMVKN : ¬(T1Space (spGTAL5TJWY34W)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factCUEFBV5TGJVL : ¬(TopologyByExample.KCSpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7WIVE6SV73OV («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factCAITKUW2PA37 : ¬(T2Space (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJH2IRJFI3NPV («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factBXDKR2SXT5EN : TopologyByExample.DSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQPFDDR2SWVNB Shared01.factRL3XYXYEPBOL («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factEZQ6PMQ5P4RY : ¬(TopologyByExample.WellFilteredSpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factT5DVO3OVF7M4 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factIADILBPKTJH3 : ¬(TopologyByExample.SoberSpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factTUFFOFJB7CXT («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factZAPIAUF7JWPC : ¬(AlexandrovDiscrete (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNQBWYHHTSVBQ («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact54MQPDNIAO5B : ¬(TopologyByExample.ScottTopologySpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3UAXX4XRSDPF («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact5ZYIL6CXZQ3I : ¬(TopologyByExample.BSpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factHUVENWHFW7UQ («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factOA5FHBXC3JDI : ¬(TopologyByExample.CSpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factVL7PHSZY4BLX («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factXDTP3LHK3H4A : TopologyByExample.CoreCompactSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSQ3G2DPH4GBJ Shared01.factT55DLE7VLAF2 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factBXR6GJULUMEZ : CompactSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.factLMWUQUC5OOCE («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factKAEDYFYSFT3J : LocallyCompactSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.fact7AJGR2RT5ZTI («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factTYW5A2FDEXVQ : PrespectralSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSHB2EJER23AF Shared01.factER2PXIF6IJ5V («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factV7SSU4IOOPR3 : TopologyByExample.CoherentSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFH7UPCXXE4IB Shared01.factQMMKKF7XW2XW («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factOI7KF242DSH7 : ¬(TopologicalSpace.NoetherianSpace (spGTAL5TJWY34W)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factHLV4CYPY5HMI : ¬(ZeroDimensionalSpace (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP2P6YZEYTMIX («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact4Q35PZ7HSTVQ : ¬(Finite (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact52LEVCWZUQGS («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factYDTJMYNSJ5ZA : ¬(Countable (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factD5QXEU3T5P4D («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factFU5TYCDZ62XL : ¬(FirstCountableTopology (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factEJIVU3FKXHPN («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact6J2PRF736LZW : ¬(SecondCountableTopology (spGTAL5TJWY34W)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factP7O7QYAIMTCT («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem fact7HNPANYK5QQW : BaireSpace (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY57HRSFX363T Shared01.fact3A7PB7R6OCRU («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factPCG5WFFDS6IB : T0Space (spGTAL5TJWY34W) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.fact4P3HD6SKOWSZ («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (CofiniteTopology ℝ)))
private theorem factBI6WDPV5ZVSE : ¬(TopologyByExample.TDSpace (spLS6UTWIKGRKT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIADBFH4KNYFQ («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factQWCB3Q6OKEYL : ¬(T1Space (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factYK77G4LJVF5E : ¬(TopologyByExample.KCSpace (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factSMRNVG2YGIVH : ¬(T2Space (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factE7KHHPYTVMBO : TopologyByExample.DSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQPFDDR2SWVNB Shared01.factV26BJIACU5Q7 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factVO4FOI3SSTQA : TopologyByExample.WellFilteredSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVFKZ2LYJVVX3 Shared01.factDU3LC6MTU67D («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factRQGRENONTZ5U : TopologyByExample.SoberSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7YNNRCMPJAAE Shared01.factZI4AYHJNAGK3 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factFXZ4XIJHLKSS : ¬(AlexandrovDiscrete (spLS6UTWIKGRKT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWWNP6OCSWJ6F («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factCIKFJ72CDGAQ : TopologyByExample.ScottTopologySpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSG5BPCZS42BX Shared01.factJCPSVG26M2JZ («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factGYGW4A3P2XP5 : TopologyByExample.BSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factG5ADTQPA5MSN Shared01.factF6SRADO2PJY3 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factIO7HYMVI2BUG : TopologyByExample.CSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEJ5RTKBDAWXR Shared01.factGDXMTAJJZ2IF («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factGTI4ZIDXGNGY : TopologyByExample.CoreCompactSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSQ3G2DPH4GBJ Shared01.factQJBAHQDCDB4B («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factCSNGWKM5I3CV : CompactSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.fact5IWS5DFLNLF4 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factV6JRSIAJ2675 : LocallyCompactSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factJNUZP42WPYJS («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact4CYJFPLCU2XV : PrespectralSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSHB2EJER23AF Shared01.factO2RYBHANFIDX («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factJ6MOYPF2I3Q2 : TopologyByExample.CoherentSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFH7UPCXXE4IB Shared01.factP4NWIFHPFA5D («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact2PM24RCF7A3J : ¬(TopologicalSpace.NoetherianSpace (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factPFMH3WCGSVP5 : ¬(ZeroDimensionalSpace (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factE5R7B5MRZB2E («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factOVG2O4ZWQEUA : ¬(Finite (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEJZIEGPAZNFU («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factS56VWOKXRGQF : ¬(Countable (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factADWRJF3PAVUS («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factEFN3WNIVVOLF : ¬(FirstCountableTopology (spLS6UTWIKGRKT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factRCIEZZUAW2QP («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factACHYHL42SBFL : ¬(SecondCountableTopology (spLS6UTWIKGRKT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact24FFZST22NSC («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factCS7GM6FBYARS : BaireSpace (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY57HRSFX363T Shared01.factAGRSEHOJEHSK («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factYUQSVGLMLYUE : T0Space (spLS6UTWIKGRKT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.factWAXYIRWCNHDA («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem factAIKYGL5V2BA2 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogicKYWSBY647C7G _ _ Shared01.factZ76HRL5PD2RQ («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem factYOIRKUVFPGLS : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factV62LQ3GD4ZBL («conditional_rule.open-extension-t-d» (X := (spOY5S2HNTWTDD)))
private theorem fact5IMHNUGRW7U4 : ¬(TopologyByExample.TDSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factYOIRKUVFPGLS («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factRACQPZ57J74J : ¬(T1Space (spYMBEUQGPIYJN)) :=
  propLogicBTI3WTX5LYSO _ _ fact5IMHNUGRW7U4 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (spYMBEUQGPIYJN)))
private theorem factOZ4QSXBT5Y3A : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factFW3OGWOTZGZZ («conditional_rule.open-extension-well-filtered» (X := (spOY5S2HNTWTDD)))
private theorem factGFKR37NPUOLX : ¬(TopologyByExample.WellFilteredSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factOZ4QSXBT5Y3A («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factU4V7AKAGH2T5 : ¬(TopologyByExample.KCSpace (spYMBEUQGPIYJN)) :=
  propLogicHSOW4744KAQM _ _ factGFKR37NPUOLX (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (spYMBEUQGPIYJN)))
private theorem factV7N7TTASYUEH : TopologyByExample.PathPreconnectedSpace (spYMBEUQGPIYJN) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h1867 : Nonempty ℚ := inferInstance
  exact h1867
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOP4FUN3DOIKL : Nonempty (spOY5S2HNTWTDD) := by
  have h1868 : Nonempty ℚ := conditionAP6WOTVCTF3J
  let : Nonempty ℚ := h1868
  have h1866 : Nonempty (spOY5S2HNTWTDD) := inferInstance
  exact h1866
private theorem fact6W25MJK4DA77 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  have _h1869 : Nonempty (spOY5S2HNTWTDD) := conditionOP4FUN3DOIKL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (spOY5S2HNTWTDD)))
private theorem factNQQ66NK7OUVF : ¬(TopologyByExample.ArcConnectedSpace (spYMBEUQGPIYJN)) :=
  propLogicFMFBO3QBI4TO _ _ fact6W25MJK4DA77 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem fact3JFNZSULHJH6 : ¬(T2Space (spYMBEUQGPIYJN)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factV7N7TTASYUEH factNQQ66NK7OUVF (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (spYMBEUQGPIYJN)))
private theorem factDE6GQFXRVSLV : TopologyByExample.DSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD)) :=
  propLogic4PMWLDHUWOJX _ _ factL4LYEKSIK4N3 («conditional_rule.open-extension-d-space» (X := (spOY5S2HNTWTDD)))
private theorem factOZBTKEMU5XK3 : TopologyByExample.DSpace (spYMBEUQGPIYJN) :=
  propLogicKYWSBY647C7G _ _ factDE6GQFXRVSLV («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factEJPTO4J7HN22 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factQ5ZLSJB45646 («conditional_rule.open-extension-sober» (X := (spOY5S2HNTWTDD)))
private theorem factQIK2DVAH54KC : ¬(TopologyByExample.SoberSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factEJPTO4J7HN22 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factOU6FE3AIMLZB : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factEKKW5BI6X3FF («conditional_rule.open-extension-alexandrov» (X := (spOY5S2HNTWTDD)))
private theorem factJ4ZCQJBTTG42 : ¬(AlexandrovDiscrete (spYMBEUQGPIYJN)) :=
  propLogicFMFBO3QBI4TO _ _ factOU6FE3AIMLZB («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factEKFE7RNW44XT : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factQJ4WRT5IELQT («conditional_rule.open-extension-scott» (X := (spOY5S2HNTWTDD)))
private theorem factNNYTJ5PNPNX4 : ¬(TopologyByExample.ScottTopologySpace (spYMBEUQGPIYJN)) :=
  propLogicP5W7WD3R6557 _ _ _ factEKFE7RNW44XT («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem fact4H35KYNOCG5L : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factFM6UWRJAYTLK («conditional_rule.open-extension-b-space» (X := (spOY5S2HNTWTDD)))
private theorem factX26AZTJMXBJ3 : ¬(TopologyByExample.BSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ fact4H35KYNOCG5L («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem fact5R6B764UYDJR : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factAX2JXIIYL6QA («conditional_rule.open-extension-c-space» (X := (spOY5S2HNTWTDD)))
private theorem fact72IAZPOPF3WC : ¬(TopologyByExample.CSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ fact5R6B764UYDJR («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factSCRPOF3UH4Y7 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factBEJOHGQLMDG7 («conditional_rule.open-extension-core-compact» (X := (spOY5S2HNTWTDD)))
private theorem factYOHVC5UX6SWB : ¬(TopologyByExample.CoreCompactSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factSCRPOF3UH4Y7 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factTNZTK3EVXMQG : CompactSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (spOY5S2HNTWTDD)))
private theorem fact7TE6ANZGBGTV : CompactSpace (spYMBEUQGPIYJN) :=
  propLogicKYWSBY647C7G _ _ factTNZTK3EVXMQG («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factRRYCHHE7UNBI : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factN7L4EPFLQXJE («conditional_rule.open-extension-locally-compact» (X := (spOY5S2HNTWTDD)))
private theorem factRWYJ3B7ATQVF : ¬(LocallyCompactSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factRRYCHHE7UNBI («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factM3J3TBXBXXF4 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factZUHLWBUMKKNK («conditional_rule.open-extension-compact-open-basis» (X := (spOY5S2HNTWTDD)))
private theorem factSYSL6R4OXOZO : ¬(PrespectralSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factM3J3TBXBXXF4 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factHGTGM5ACRC6D : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD)) :=
  propLogic4PMWLDHUWOJX _ _ factGLVUVPGQC4IR («conditional_rule.open-extension-coherent» (X := (spOY5S2HNTWTDD)))
private theorem fact2T2IR3HDETHE : TopologyByExample.CoherentSpace (spYMBEUQGPIYJN) :=
  propLogicKYWSBY647C7G _ _ factHGTGM5ACRC6D («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factVHL6U4QFVLPX : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factCE53KHXT3VAU («conditional_rule.open-extension-noetherian» (X := (spOY5S2HNTWTDD)))
private theorem factBPT5HVKIBER2 : ¬(TopologicalSpace.NoetherianSpace (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factVHL6U4QFVLPX («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factGCQFRNYG2PKF : LocallyPathConnectedSpace (spYMBEUQGPIYJN) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem fact5JGMTO3NILEV : LocallyConnectedSpace (spYMBEUQGPIYJN) :=
  propLogicOVQ5B3QYRHE2 _ _ factGCQFRNYG2PKF (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (spYMBEUQGPIYJN)))
private theorem factL5QAZPLEHVTG : CountablyCompactSpace (TopologyByExample.OpenExtension (spOY5S2HNTWTDD)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-compact» (X := (spOY5S2HNTWTDD)))
private theorem fact26NWWL7JOCQF : CountablyCompactSpace (spYMBEUQGPIYJN) :=
  propLogicKYWSBY647C7G _ _ factL5QAZPLEHVTG («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factNVJFNNYF7U4F : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factL5P5PUXBVKOZ («conditional_rule.open-extension-first-countable» (X := (spOY5S2HNTWTDD)))
private theorem factVBOAUVSCXKMR : ¬(FirstCountableTopology (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factNVJFNNYF7U4F («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem fact5P3FJ4INMMT4 : ¬(PerfectlyNormalSpace (spYMBEUQGPIYJN)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact26NWWL7JOCQF factVBOAUVSCXKMR (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (spYMBEUQGPIYJN)))
private theorem factUOPRAU477YRH : ¬(ZeroDimensionalSpace (spYMBEUQGPIYJN)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact5JGMTO3NILEV fact5P3FJ4INMMT4 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (spYMBEUQGPIYJN)))
private theorem factYWYFWG6RTL7E : ¬(Finite (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factTJS3ESIEBYMM («conditional_rule.open-extension-finite» (X := (spOY5S2HNTWTDD)))
private theorem factGMVTD52HBQMB : ¬(Finite (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factYWYFWG6RTL7E («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem fact3GT3HADZE7JD : Countable (TopologyByExample.OpenExtension (spOY5S2HNTWTDD)) :=
  propLogic4PMWLDHUWOJX _ _ factQLJQMAPZJ6PS («conditional_rule.open-extension-countable» (X := (spOY5S2HNTWTDD)))
private theorem factDUMKRBFVWUV6 : Countable (spYMBEUQGPIYJN) :=
  propLogicKYWSBY647C7G _ _ fact3GT3HADZE7JD («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factUEMAGIHTFOQD : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))) :=
  propLogicNKU4AAMQSKQG _ _ factC3ERT4ORLDAJ («conditional_rule.open-extension-second-countable» (X := (spOY5S2HNTWTDD)))
private theorem factVTOKKGIKT7HK : ¬(SecondCountableTopology (spYMBEUQGPIYJN)) :=
  propLogic65OWCPMFE6TS _ _ factUEMAGIHTFOQD («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factQ3PULHJIXF3E : BaireSpace (spYMBEUQGPIYJN) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factODJ3VDE7KWGC : T0Space (TopologyByExample.OpenExtension (spOY5S2HNTWTDD)) :=
  propLogic4PMWLDHUWOJX _ _ factMIV77OTSIYDR («conditional_rule.open-extension-t0» (X := (spOY5S2HNTWTDD)))
private theorem factTTLQRJ5XAUGN : T0Space (spYMBEUQGPIYJN) :=
  propLogicKYWSBY647C7G _ _ factODJ3VDE7KWGC («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (spOY5S2HNTWTDD))))
private theorem factJOSB324WSKN3 : ¬(TopologyByExample.TDSpace (spYPAE4NDJPU6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factATJC3U6CALZT («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factNWOPNH43YAWX : ¬(T1Space (spYPAE4NDJPU6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSH7FCRXYQDRH («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factYO2CHR4QLA4E : ¬(TopologyByExample.KCSpace (spYPAE4NDJPU6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2YIC73DEOAQ2 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact4LUL6EWZ6UJE : ¬(T2Space (spYPAE4NDJPU6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact65XTY2UBPA3B («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factPFKOGD7OTP5W : TopologyByExample.DSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBSC3R53MWY6E Shared01.factMF5LL46HOPED («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factORPMM7LJU6YK : TopologyByExample.WellFilteredSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJS4IPISVKA4T Shared01.factQMF5RNFQFJ36 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factWQSWKQTQ3XIV : TopologyByExample.SoberSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact33LKSYVXYCTJ Shared01.fact7JIH7H5BBIAP («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factJ3F7VHNKQLDS : ¬(AlexandrovDiscrete (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factOI4UOGAK7OQB («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3EJ2KXD4TXO2 : ¬(TopologyByExample.ScottTopologySpace (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6MHNDSQAWLDB («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factC5VAHINIWFOF : ¬(TopologyByExample.BSpace (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTIOTT2R6ZGWP («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3FCKBC5BVVXP : ¬(TopologyByExample.CSpace (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQ5WRR5GNUW52 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factZN5JAP42VMWV : TopologyByExample.CoreCompactSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPAAJQWDLLI5H Shared01.fact5NHF7NUSJMRE («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factSCEUYVLSPAUK : ¬(CompactSpace (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factFFB4FLLUSQ2K («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factVWK2OBQK7ZYX : LocallyCompactSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO2WBQ3CKJSPA Shared01.factT4G5Y7I4ZI2E («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factNBRZC6TPUQ3L : PrespectralSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factYWDJMWQ3VXYU Shared01.factOPV2UTYV2PW7 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factE5ZXSI6DDOE6 : ¬(TopologyByExample.CoherentSpace (spYPAE4NDJPU6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWP4VBXH6ZG4N («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factJT4V3XMITLFY : ¬(TopologicalSpace.NoetherianSpace (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEBKJZ2W3V2GL («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factIMCTDBIZF5I2 : ¬(ZeroDimensionalSpace (spYPAE4NDJPU6Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5KS5D2TEOAT6 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact43FTT3MENB2Z : ¬(Finite (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact3PCI24ENLMYF («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factAQQQBPCA74BT : ¬(Countable (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factZB6ASR4NVNGO («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factKLGJQE5L2PZ5 : FirstCountableTopology (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPFVCTJAWE3TN Shared01.factJ4GGSQETSVOR («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factOX7H6VH4MWCV : ¬(SecondCountableTopology (spYPAE4NDJPU6Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBLEV3TTQIFFU («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact25VEQGXZGBQ2 : BaireSpace (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQZKKNW75IDNL Shared01.factYZPPLTXXIOLH («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factSMRGI3IOYZU5 : T0Space (spYPAE4NDJPU6Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factTY6IFWITBTK2 Shared01.factYVKMTKNENK5W («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact7W6U2SU3G4VM : ¬(TopologyByExample.TDSpace (spSRT6I5F6POHI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factATJC3U6CALZT («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factYUSRXRNCZBYX : ¬(T1Space (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factBHNYYG5N7UCP («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact7IFGTSRDX4N4 : ¬(TopologyByExample.KCSpace (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factURANLNUFDOJQ («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factNRM4QXTEDNZC : ¬(T2Space (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQU4HUOPJXPIE («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factYDGQJVQCGJY5 : TopologyByExample.DSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factQPFDDR2SWVNB Shared01.factMF5LL46HOPED («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factSBCXAZFNDCVG : TopologyByExample.WellFilteredSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVFKZ2LYJVVX3 Shared01.factQMF5RNFQFJ36 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factXJAGYSA6IFEM : TopologyByExample.SoberSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7YNNRCMPJAAE Shared01.fact7JIH7H5BBIAP («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factOQESNSG6E5I7 : ¬(AlexandrovDiscrete (spSRT6I5F6POHI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factYY6ZM25AMNLV («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factKK3H5W3XBIRF : TopologyByExample.ScottTopologySpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSG5BPCZS42BX Shared01.fact3V4N4KKKKVY4 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factPRWX3I4BBNQE : TopologyByExample.BSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factG5ADTQPA5MSN Shared01.factGZQUKMYNOSZ7 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factYTYRUAOURMNR : TopologyByExample.CSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEJ5RTKBDAWXR Shared01.factS4TLXBQ5SNXL («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factY45CDIMSEVGA : TopologyByExample.CoreCompactSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSQ3G2DPH4GBJ Shared01.fact5NHF7NUSJMRE («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factZGNVQ5JQGIM2 : CompactSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.factUU3FLP4I53FZ («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact6VXNNWA7SXCS : LocallyCompactSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factT4G5Y7I4ZI2E («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factSLXSQSFG4P27 : PrespectralSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSHB2EJER23AF Shared01.factOPV2UTYV2PW7 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factO7C7NMLNHLZC : ¬(TopologyByExample.CoherentSpace (spSRT6I5F6POHI)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factWP4VBXH6ZG4N («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact2TFH2YP27S3L : ¬(TopologicalSpace.NoetherianSpace (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factBZYIDRZSSN2I : ¬(ZeroDimensionalSpace (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factE5R7B5MRZB2E («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factHGUH2V6L74JR : ¬(Finite (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factEJZIEGPAZNFU («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factL5YEBYZLSLTT : ¬(Countable (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factADWRJF3PAVUS («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact25X3CNFEC2RX : FirstCountableTopology (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO6DBYFBTQIVR Shared01.factJ4GGSQETSVOR («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factV4WZBWO6ATUT : ¬(SecondCountableTopology (spSRT6I5F6POHI)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact24FFZST22NSC («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factW2SBRJZQ5YMK : BaireSpace (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY57HRSFX363T Shared01.factYZPPLTXXIOLH («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factLTT3FVBKPR7B : T0Space (spSRT6I5F6POHI) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.factYVKMTKNENK5W («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem factUW3CSDG75DFZ : TopologyByExample.TDSpace (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factICZGWEBFLQDJ Shared01.factYF2I6FUY5YA7 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factQUD2YYUSI3MJ : ¬(T1Space (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2RVA4GC5M6QG («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factXPTXRAHBJ2HT : ¬(TopologyByExample.KCSpace (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5CV75XJYFYTD («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factO577AELHTYML : ¬(T2Space (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXKDB7GT5325K («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factPUIY4TUS3UFU : ¬(TopologyByExample.DSpace (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factB4XWXWW4KVOV («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factV6HIN7YIRIC5 : ¬(TopologyByExample.WellFilteredSpace (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZUIZW7UAU7B7 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factVUMPN4NJBRPS : ¬(TopologyByExample.SoberSpace (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIZIUDYJPBZSN («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factOBMOHKLU5EWZ : ¬(AlexandrovDiscrete (sp5UFK7CUXYIRR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factN4K6OLFRWBK5 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factXIHRDGBBS24I : ¬(TopologyByExample.ScottTopologySpace (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGMPPYVUBMK4I («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factO7R3NG3WMHKK : ¬(TopologyByExample.BSpace (sp5UFK7CUXYIRR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSQDMUQM3IWTY («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factZHWBQHIWCCGP : ¬(TopologyByExample.CSpace (sp5UFK7CUXYIRR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCUOBU7ZAJIFA («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factBT5GDYQ4RU3R : TopologyByExample.CoreCompactSpace (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZ26TMH7ILWQM Shared01.fact7LVQ3RLGEAWL («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact6IX33Q424O62 : ¬(CompactSpace (sp5UFK7CUXYIRR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factWNG4EI44ISMV («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact4WMFAEZRL2WD : LocallyCompactSpace (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factKNL3O56T6ZYZ Shared01.factWZOTP7OOOZNP («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factVWN32YFURDXU : ¬(PrespectralSpace (sp5UFK7CUXYIRR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factR5DFXHIJOIF3 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factIEXYJS34MLAY : TopologyByExample.CoherentSpace (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact6VLD7ODSNID2 Shared01.fact6FMJA64IMSNC («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factXLYR73AWY5MO : ¬(TopologicalSpace.NoetherianSpace (sp5UFK7CUXYIRR)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factNNRXVRVMF7TP («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factKTPAPVZ232HG : ¬(ZeroDimensionalSpace (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMMHNYG2QSFHJ («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factYXHPUGM56X5X : ¬(Finite (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact45S6WUOGXS6J («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factEXKTUV3R5VBH : ¬(Countable (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIAWLDDGR4IE2 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact3RAPTR34TPE3 : FirstCountableTopology (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact52SMZN62O4WC Shared01.factB5DTMOGAE7HB («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact5ORVZDKWUHXY : ¬(SecondCountableTopology (sp5UFK7CUXYIRR)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJTN5C2HJHP3V («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factLLUVVCNMNRZE : BaireSpace (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRT56VXFRD5GT Shared01.fact44Z6CEXXS5DC («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factJ3FFPARU557N : T0Space (sp5UFK7CUXYIRR) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factATKWYG6JBMUQ Shared01.factFJ5BOVTOV5LY («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact7UHZ4WZTJUNX : TopologyByExample.TDSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factAIBMV3K7GTOC («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionQIJZHSDOWJ73 : Nonempty TopologyByExample.LongRay := by
  have h2102 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h2102
private theorem fact3HUB55NV4R6P : ¬(T1Space (spFOBMJMHY2ZET)) :=
  have _h2103 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem factKMVSSW4MEIKW : ¬(TopologyByExample.KCSpace (spFOBMJMHY2ZET)) :=
  have _h2106 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem factSHWEAG3FNH6G : ¬(T2Space (spFOBMJMHY2ZET)) :=
  have _h2109 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem factOI7BXKBU7YS5 : TopologyByExample.DSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factJL4TND3JOZQT («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem factNN6T6H5IAE2S : TopologyByExample.WellFilteredSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factQ2J6BAN3XZ3T («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact6GZQ2NOQMKB3 : TopologyByExample.SoberSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factCYAFBB556335 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact7SJ24F66JQQ5 : ¬(AlexandrovDiscrete (spFOBMJMHY2ZET)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.fact2U7LW4LFWOE4 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem factGTVMIDVNBH3Y : ¬(TopologyByExample.ScottTopologySpace (spFOBMJMHY2ZET)) :=
  propLogicP5W7WD3R6557 _ _ _ Shared01.fact3RQXXTOL3XD3 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem factN53HTMHKCT7U : ¬(TopologyByExample.BSpace (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factUWNGKZIPRFL7 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem factPWTIFSMMQHXX : ¬(TopologyByExample.CSpace (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact6JMIUOCQX5JR («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem factDGTEZ434DQ2F : TopologyByExample.CoreCompactSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factKAYJZIUORJF3 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact35CH6ENZMFDF : ¬(CompactSpace (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factJQVBATZEF2AA («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem factGN3B4KULTT3H : LocallyCompactSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factAMM3WOYIQXUO («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem factI7CDETF2NOKZ : ¬(PrespectralSpace (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factUENED6KZ6TNZ («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem factH7KPLQZZQMAZ : TopologyByExample.CoherentSpace (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factYEZA6BJT2KIO («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem factGJN4UQSKPP5H : ¬(TopologicalSpace.NoetherianSpace (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factDTNFICSYYAHP («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem factUITVNZCEKN2R : ¬(ZeroDimensionalSpace (spFOBMJMHY2ZET)) :=
  have _h2138 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem factNARF2GQDHLKU : ¬(Finite (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factTBLMNH7WPGHU («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem factI4ZIAIMEADHD : ¬(Countable (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factCONA65RM6AD3 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem factFBGKRMLIXRI3 : FirstCountableTopology (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.fact2ML4HJ65INST («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact3FCNGMDZRKXP : ¬(SecondCountableTopology (spFOBMJMHY2ZET)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factDKAI2MBPOCCE («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem factE6LHTFGZZUAK : BaireSpace (spFOBMJMHY2ZET) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem factKAYRZZBC53TZ : T0Space (spFOBMJMHY2ZET) :=
  propLogicKYWSBY647C7G _ _ Shared01.factKXOCPLFND4EQ («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact6L4W33OSCQNR : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
private theorem factK2T3II4KLMAN : ¬(TopologyByExample.TDSpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factNHXY3K2UWPEY («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factCJK3MFLGTXFU : ¬(T1Space (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLH3GNG3222VC («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factCOQICNUWGRFX : ¬(TopologyByExample.KCSpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPPV47MMGBP6F («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factCIDMMQVUDF34 : ¬(T2Space (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factYWZDPAOP4RYH («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factOGFQIHF5JE32 : ¬(TopologyByExample.DSpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factUXMEJEFN7UIG («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factD7ZPSJNWFFVG : ¬(TopologyByExample.WellFilteredSpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factCPDJ57JVVP6V («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factIQUEJGVZOENR : ¬(TopologyByExample.SoberSpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7H6HD7JPGNAY («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factBB3SJKOPQAAT : ¬(AlexandrovDiscrete (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZ3HS4SNVY22H («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factBAZUTZHJPRA2 : ¬(TopologyByExample.ScottTopologySpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factYGTJYT5ZVNX4 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact7BQM4RVXOT6S : ¬(TopologyByExample.BSpace (spUCJFLYV7VTSQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factYWA4Y4D3BPLT («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact7MNGSTKXWFZV : ¬(TopologyByExample.CSpace (spUCJFLYV7VTSQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factS2OX3QPJU4IJ («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factOCBN4HHXVO6P : TopologyByExample.CoreCompactSpace (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factT5S5MJKZUBSK Shared01.fact2Y4DCIH6UIJW («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factDCEVIGBE3ZWZ : CompactSpace (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV64C2AT5MJKR Shared01.factP22KRDQNQVMH («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5ZLCJUBZ3ETF : LocallyCompactSpace (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7QQ5HK5UAZSX Shared01.fact3ZBTL4NJUGWM («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factTOMZKOAXNJL3 : ¬(PrespectralSpace (spUCJFLYV7VTSQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7VCDXKBQGPVT («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factNWDQJRVLKJUV : TopologyByExample.CoherentSpace (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factI3BSUZY7OBM2 Shared01.factQVG575CSLB6E («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factZPUPT3AY7VTD : ¬(TopologicalSpace.NoetherianSpace (spUCJFLYV7VTSQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact5EAOOHWUMPJH («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factHOS4Z3N2BVTH : ¬(ZeroDimensionalSpace (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3MNMNQCYUZV3 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factOAQLPUZ3247D : ¬(Finite (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factBURPFCGL4HPT («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factLBV65RXJTSOO : ¬(Countable (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factLXV5TYAJ3UQ4 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factBTSVWXIUCP6Y : FirstCountableTopology (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factA6JNWXPNA5SC Shared01.fact26NPPED34URH («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factZJG4MNUXQXA5 : ¬(SecondCountableTopology (spUCJFLYV7VTSQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factYKVFCP32KEJ7 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3CY3MPPMX2LE : BaireSpace (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factJKWRCGBXEL4D Shared01.fact5M3M7ADVWDYK («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factGJ64XP3Q4VKV : T0Space (spUCJFLYV7VTSQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factN2PE2U6DLKCN Shared01.factFVALFIQRQCO2 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem factBTIB3DRUYN2W : TopologyByExample.TDSpace (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact4Q3HHXWAJIQP Shared01.factYF2I6FUY5YA7 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factHK4TGXCNHWWH : ¬(T1Space (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2RVA4GC5M6QG («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact365BFVWD7Q3Z : ¬(TopologyByExample.KCSpace (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5CV75XJYFYTD («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact6ZGCMPWTRGCB : ¬(T2Space (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXKDB7GT5325K («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact6OKWOIJKGRX3 : ¬(TopologyByExample.DSpace (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factB4XWXWW4KVOV («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factPQAPXMSGANLN : ¬(TopologyByExample.WellFilteredSpace (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZUIZW7UAU7B7 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact54BAQ6PXDNO2 : ¬(TopologyByExample.SoberSpace (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIZIUDYJPBZSN («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factYIGRSIUN3ZCM : ¬(AlexandrovDiscrete (spRQGYVLHG5QWD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHWRV3X5UYANB («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factWRVXNFZM7QS3 : ¬(TopologyByExample.ScottTopologySpace (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGMPPYVUBMK4I («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factRFC3OBXEFZQC : ¬(TopologyByExample.BSpace (spRQGYVLHG5QWD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYWA4Y4D3BPLT («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factS2NKAJOSBOLY : ¬(TopologyByExample.CSpace (spRQGYVLHG5QWD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS2OX3QPJU4IJ («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factBS3OE5PTPYTI : TopologyByExample.CoreCompactSpace (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factT5S5MJKZUBSK Shared01.fact7LVQ3RLGEAWL («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factMNQRPVBZO7MI : CompactSpace (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV64C2AT5MJKR Shared01.fact7B627SWUKM4W («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factBG3KWNCFE2PC : LocallyCompactSpace (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact7QQ5HK5UAZSX Shared01.factWZOTP7OOOZNP («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factGPKQDGPFBINR : ¬(PrespectralSpace (spRQGYVLHG5QWD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact7VCDXKBQGPVT («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact5CO5PIGKANJL : TopologyByExample.CoherentSpace (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factI3BSUZY7OBM2 Shared01.fact6FMJA64IMSNC («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factYTVT3MPIEYYM : ¬(TopologicalSpace.NoetherianSpace (spRQGYVLHG5QWD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5EAOOHWUMPJH («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factBA6HUCECOND5 : ¬(ZeroDimensionalSpace (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMMHNYG2QSFHJ («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factC5WSIWLE4JHU : ¬(Finite (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact45S6WUOGXS6J («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factZ5SRGTYMKBPR : ¬(Countable (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factIAWLDDGR4IE2 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factWORILHJDHVRZ : FirstCountableTopology (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factA6JNWXPNA5SC Shared01.factB5DTMOGAE7HB («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factKWVQNE5NILMZ : ¬(SecondCountableTopology (spRQGYVLHG5QWD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJTN5C2HJHP3V («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact6NCXZETLHCO3 : BaireSpace (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJKWRCGBXEL4D Shared01.fact44Z6CEXXS5DC («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factCPW3JZXQRM4Z : T0Space (spRQGYVLHG5QWD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factN2PE2U6DLKCN Shared01.factFJ5BOVTOV5LY («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factMGJEYJTYBLE5 : TopologyByExample.TDSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factAIBMV3K7GTOC («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact4FUD4GCSRRBR : ¬(T1Space (spCI724N5EOOGB)) :=
  have _h2253 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem factIBESOLNDNPKH : ¬(TopologyByExample.KCSpace (spCI724N5EOOGB)) :=
  have _h2256 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem factNHM4FA36DTYT : ¬(T2Space (spCI724N5EOOGB)) :=
  have _h2259 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem factIXZTBB6Y3UE3 : TopologyByExample.DSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factJL4TND3JOZQT («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem factRAXTOUE454I6 : TopologyByExample.WellFilteredSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factQ2J6BAN3XZ3T («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem factOIQGMV4VZCPI : TopologyByExample.SoberSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factCYAFBB556335 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem factKOKBASLACXNQ : ¬(AlexandrovDiscrete (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact2U7LW4LFWOE4 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem factKTJX6AYVVLPM : ¬(TopologyByExample.ScottTopologySpace (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3RQXXTOL3XD3 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem factGFHNGZZR3662 : ¬(TopologyByExample.BSpace (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factUWNGKZIPRFL7 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem factTMFCELHTWRIG : ¬(TopologyByExample.CSpace (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact6JMIUOCQX5JR («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem factLPHJ4CNILFKL : TopologyByExample.CoreCompactSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factKAYJZIUORJF3 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem factI4SH5EDFEUBM : CompactSpace (spCI724N5EOOGB) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem factBBP4SODLXFWH : LocallyCompactSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factAMM3WOYIQXUO («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem factARA4HPGFAX6V : ¬(PrespectralSpace (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factUENED6KZ6TNZ («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact4UXAFCX4EPZA : TopologyByExample.CoherentSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factYEZA6BJT2KIO («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem factB3IA7FV4FF7S : ¬(TopologicalSpace.NoetherianSpace (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factDTNFICSYYAHP («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact2VQOCU2T7ACW : ¬(ZeroDimensionalSpace (spCI724N5EOOGB)) :=
  have _h2288 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem factCV2VKKUIUNTQ : ¬(Finite (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factTBLMNH7WPGHU («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem factAOKOYYBFG5KJ : ¬(Countable (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCONA65RM6AD3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem factF5FXHHJVIWBK : FirstCountableTopology (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact2ML4HJ65INST («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem factTHMJVQHCZZ77 : ¬(SecondCountableTopology (spCI724N5EOOGB)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factDKAI2MBPOCCE («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem factDATPM2DF2JDV : BaireSpace (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factNJF3NMJSYVSJ («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem factGMQFKJVELXOG : T0Space (spCI724N5EOOGB) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factKXOCPLFND4EQ («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem factFUMYL27MMJVO : TopologyByExample.TDSpace (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factRQCDTEEPTLB3 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionI6QITFX54D2P : Nonempty ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) := by
  have h2306 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  let : Nonempty TopologyByExample.OmegaOne := h2306
  have h2305 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) := inferInstance
  exact h2305
private theorem factRN7QMLI4A3MC : ¬(T1Space (spT3TMZEL2VCUC)) :=
  have _h2307 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) := conditionI6QITFX54D2P
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factZUA52IMIDI6E : ¬(TopologyByExample.KCSpace (spT3TMZEL2VCUC)) :=
  have _h2310 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) := conditionI6QITFX54D2P
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factRTZUK5DO3IU7 : ¬(T2Space (spT3TMZEL2VCUC)) :=
  have _h2313 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) := conditionI6QITFX54D2P
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factSTOXX2P7K5KL : ¬(TopologyByExample.DSpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factXYZG56DSY4C6 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factHCVWWVIP3QQE : ¬(TopologyByExample.WellFilteredSpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact4O5J4BP5KSOP («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem fact6YXBIJBNJUIV : ¬(TopologyByExample.SoberSpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factIUYCEOFZCEIC («conditional_rule.open-extension-sober» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factFPKUKDW4EMX2 : ¬(AlexandrovDiscrete (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factNTIIE7I3VCG7 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factFXM3J3FPB7JL : ¬(TopologyByExample.ScottTopologySpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factPYZOTSYLKVHY («conditional_rule.open-extension-scott» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factFCTTPZOALPH6 : ¬(TopologyByExample.BSpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact5ZKUCCYW4YLC («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factUDJ4IYFGTCM7 : ¬(TopologyByExample.CSpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factTJRUYPQ4MBBR («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factSKBDFXPMTUMD : TopologyByExample.CoreCompactSpace (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factOAD7LDOF3YH2 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factTGCFYMGABS5J : CompactSpace (spT3TMZEL2VCUC) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factYUXZO5R6KEYX : LocallyCompactSpace (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factUPSCXHTG33CK («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factNFYF4RLRW3S2 : PrespectralSpace (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factGE3F5CE2CH5M («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factQMNBLPLNH65A : TopologyByExample.CoherentSpace (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact6GPRYZEM53W5 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factGYXPSOATMKSA : ¬(TopologicalSpace.NoetherianSpace (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factQLXXPXRKUVS6 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factJHSA3ENPD2YF : ¬(ZeroDimensionalSpace (spT3TMZEL2VCUC)) :=
  have _h2342 : Nonempty ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) := conditionI6QITFX54D2P
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem fact7VKNPDPF4YH3 : ¬(Finite (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factXZN6F4O4GQ2W («conditional_rule.open-extension-finite» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factYGE5TFT2HQAF : ¬(Countable (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factYROZQLDKY7ZE («conditional_rule.open-extension-countable» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factGWJERTMLJUXE : FirstCountableTopology (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factADW3HIHIAPEC («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem fact4L5KX2AIBMVP : ¬(SecondCountableTopology (spT3TMZEL2VCUC)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factT3OBOXNQC2KJ («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem fact2LVYSYIZMXVV : BaireSpace (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factUOCCDYEBCXPJ («conditional_rule.open-extension-baire» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factMWGH2F6IRE2O : T0Space (spT3TMZEL2VCUC) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factGZGPLQA7UYRA («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))
private theorem factYJBZAZEYXSMX : TopologyByExample.TDSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAQMXVUCTY65Q Shared01.factYF2I6FUY5YA7 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factROTKAAYVVNNJ : ¬(T1Space (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact2RVA4GC5M6QG («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factQEEDG7OPTWFH : ¬(TopologyByExample.KCSpace (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5CV75XJYFYTD («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact6ZIMNM2FH4WJ : ¬(T2Space (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXKDB7GT5325K («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact4WN3BNFD4FSU : ¬(TopologyByExample.DSpace (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factB4XWXWW4KVOV («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factNB7EGB5BJKEQ : ¬(TopologyByExample.WellFilteredSpace (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factZUIZW7UAU7B7 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact3QOBSBM23INT : ¬(TopologyByExample.SoberSpace (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIZIUDYJPBZSN («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factUQ7JP5M6YF4Q : AlexandrovDiscrete (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRJREO24OXKUT Shared01.factRPFVMMARHR2T («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factHO2W3M74OYUS : ¬(TopologyByExample.ScottTopologySpace (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factGMPPYVUBMK4I («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factBZUEOQ22ONYF : TopologyByExample.BSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factG5ADTQPA5MSN Shared01.factFFSAK64KR2OR («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factXO7WPYXDMUK5 : TopologyByExample.CSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEJ5RTKBDAWXR Shared01.fact7FHXB5CTJFSJ («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factUL7IA2DII55J : TopologyByExample.CoreCompactSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSQ3G2DPH4GBJ Shared01.fact7LVQ3RLGEAWL («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factLD5M3PA4MDZB : CompactSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factCWQN66X35RGP Shared01.fact7B627SWUKM4W («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factJ4C6JJLGRR6K : LocallyCompactSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factBZMFL7VBRMKF Shared01.factWZOTP7OOOZNP («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact426RN7TLM2IP : PrespectralSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factSHB2EJER23AF Shared01.factJPCA6P6DW2QD («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factMASVKFCBBKA2 : TopologyByExample.CoherentSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factFH7UPCXXE4IB Shared01.fact6FMJA64IMSNC («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factDZ27KMWOIOI6 : ¬(TopologicalSpace.NoetherianSpace (spQOF244KE7AQU)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSTFMB2KJLGKX («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factGRNNYFQQXYFF : ¬(ZeroDimensionalSpace (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factMMHNYG2QSFHJ («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact7DNA6ZTYMYDH : ¬(Finite (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact45S6WUOGXS6J («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factBCFWM4ZXQR3V : ¬(Countable (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factIAWLDDGR4IE2 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factMZU7QSBQKJDM : FirstCountableTopology (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factO6DBYFBTQIVR Shared01.factB5DTMOGAE7HB («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factAFNEU6VOAX5D : ¬(SecondCountableTopology (spQOF244KE7AQU)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factJTN5C2HJHP3V («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factZ4AVFJUU2ARS : BaireSpace (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factY57HRSFX363T Shared01.fact44Z6CEXXS5DC («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factY3N7APJJNLFT : T0Space (spQOF244KE7AQU) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5LFXM3YWVLXG Shared01.factFJ5BOVTOV5LY («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem factV63AFNVLNOYE : ¬(TopologyByExample.TDSpace (spMCVZY4EKJK2Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5R63UYGBL4TP («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factTB7EPTYFTY2P : ¬(T1Space (spMCVZY4EKJK2Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact3LXD4TW5DLOT («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factLPJ7OPNESDSU : ¬(TopologyByExample.KCSpace (spMCVZY4EKJK2Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKGBFH4ANLADF («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factW52DRQ3JJO7R : ¬(T2Space (spMCVZY4EKJK2Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5SKFDHWK5B2K («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factXWF4ROHSGFMM : TopologyByExample.DSpace (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factUCVUKE6HUYY3 Shared01.factQTVE5VRNWGZL («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factKSF4BEQXND6R : TopologyByExample.WellFilteredSpace (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factMWHHKUWZ57AF Shared01.factRFVNWXC4Q365 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factMRUBUBGTYDRR : TopologyByExample.SoberSpace (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factAQRPPVYE3HQC Shared01.factRPYFXC4FRCL2 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factWKPMLCNKUAMJ : ¬(AlexandrovDiscrete (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPRYLEUSDEGRT («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factC5ZXQPEJETKM : ¬(TopologyByExample.ScottTopologySpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact73DMTEOWDKX6 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factINQRI6HQJHVA : ¬(TopologyByExample.BSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJGIGR2NCHQ73 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factOGXMM34XWWY5 : ¬(TopologyByExample.CSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factRQN5V4CIQWCM («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factB4TTMZHG7YWL : ¬(TopologyByExample.CoreCompactSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factXGS7AD7TLEZI («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact6K2F56HX7XAG : ¬(CompactSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factUP33CJPWTQMB («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factCQBPDWGBPN77 : ¬(LocallyCompactSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMTZKSVC4I65X («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factBUBLQ2IYEQZS : ¬(PrespectralSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factV64KGGWDINHS («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factCZAUGIWATHAR : ¬(TopologyByExample.CoherentSpace (spMCVZY4EKJK2Z)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factSAPPWNSIEJSO («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534KTTCTEIM7 : ¬(TopologicalSpace.NoetherianSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factPMO66NZO3QNG («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact7BMNWXIQFD3T : ¬(ZeroDimensionalSpace (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact36XB3JK4JKV2 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factPTNBYA3LLLI2 : ¬(Finite (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factTFAQMYOMKIHI («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factA2YNS6UABAIE : ¬(Countable (spMCVZY4EKJK2Z)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact6BWYIK7V7KTA («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factMUHG4IZJGK4G : FirstCountableTopology (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZTEDEN2QCOBF Shared01.factNRLX5VRICAZF («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factNZR33B7X2WBM : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factAPZA6JVM3FJ3 Shared01.fact46I3YX5YSTQR (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factHTWAD5TLDBDS : SecondCountableTopology (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact7U7FZLLGY5WS factNZR33B7X2WBM («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factOD6UF25A647D : BaireSpace (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factRANZK7PK7J6P Shared01.fact6NBA2GXDVLNH («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factLHVNFXTETY2Y : T0Space (spMCVZY4EKJK2Z) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact75JSLC3QYYE4 Shared01.factFWR5Q3RTGDGW («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem factUTMB2UYX22V6 : ¬(TopologyByExample.TDSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factV63AFNVLNOYE («conditional_rule.open-extension-t-d» (X := (spMCVZY4EKJK2Z)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYK4DNEL4UDOM : Nonempty TopologyByExample.KTopology := by
  have h2458 : Nonempty TopologyByExample.KTopology := inferInstance
  exact h2458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNGVKQJMFLUEB : Nonempty (spMCVZY4EKJK2Z) := by
  have h2459 : Nonempty TopologyByExample.KTopology := conditionYK4DNEL4UDOM
  let : Nonempty TopologyByExample.KTopology := h2459
  have h2457 : Nonempty (spMCVZY4EKJK2Z) := inferInstance
  exact h2457
private theorem factO3GOTZFBVKDU : ¬(T1Space (spSMGLIYFBCWQT)) :=
  have _h2460 : Nonempty (spMCVZY4EKJK2Z) := conditionNGVKQJMFLUEB
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (spMCVZY4EKJK2Z)))
private theorem fact4YYMYII4VCN2 : ¬(TopologyByExample.KCSpace (spSMGLIYFBCWQT)) :=
  have _h2463 : Nonempty (spMCVZY4EKJK2Z) := conditionNGVKQJMFLUEB
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-kc-space» (X := (spMCVZY4EKJK2Z)))
private theorem factQJBBIGDQ6PYU : ¬(T2Space (spSMGLIYFBCWQT)) :=
  have _h2466 : Nonempty (spMCVZY4EKJK2Z) := conditionNGVKQJMFLUEB
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (spMCVZY4EKJK2Z)))
private theorem factV6KDA63F4WYN : TopologyByExample.DSpace (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factXWF4ROHSGFMM («conditional_rule.open-extension-d-space» (X := (spMCVZY4EKJK2Z)))
private theorem fact67C4GPHN2YM4 : TopologyByExample.WellFilteredSpace (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factKSF4BEQXND6R («conditional_rule.open-extension-well-filtered» (X := (spMCVZY4EKJK2Z)))
private theorem factTT7H2E6HG7ZY : TopologyByExample.SoberSpace (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factMRUBUBGTYDRR («conditional_rule.open-extension-sober» (X := (spMCVZY4EKJK2Z)))
private theorem factWTOP33JWIYI7 : ¬(AlexandrovDiscrete (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factWKPMLCNKUAMJ («conditional_rule.open-extension-alexandrov» (X := (spMCVZY4EKJK2Z)))
private theorem factB6JNFCFIGEC6 : ¬(TopologyByExample.ScottTopologySpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factC5ZXQPEJETKM («conditional_rule.open-extension-scott» (X := (spMCVZY4EKJK2Z)))
private theorem factKOLLFBQ4EWJB : ¬(TopologyByExample.BSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factINQRI6HQJHVA («conditional_rule.open-extension-b-space» (X := (spMCVZY4EKJK2Z)))
private theorem factRTLTN7RD5ZLO : ¬(TopologyByExample.CSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factOGXMM34XWWY5 («conditional_rule.open-extension-c-space» (X := (spMCVZY4EKJK2Z)))
private theorem factW4V2S6APJ2GC : ¬(TopologyByExample.CoreCompactSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factB4TTMZHG7YWL («conditional_rule.open-extension-core-compact» (X := (spMCVZY4EKJK2Z)))
private theorem fact4AYCLZLCK4IK : CompactSpace (spSMGLIYFBCWQT) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (spMCVZY4EKJK2Z)))
private theorem factDU67Z37EP267 : ¬(LocallyCompactSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factCQBPDWGBPN77 («conditional_rule.open-extension-locally-compact» (X := (spMCVZY4EKJK2Z)))
private theorem factKYQMF2IOBJ2C : ¬(PrespectralSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factBUBLQ2IYEQZS («conditional_rule.open-extension-compact-open-basis» (X := (spMCVZY4EKJK2Z)))
private theorem factGAWAH6LPUYR7 : ¬(TopologyByExample.CoherentSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factCZAUGIWATHAR («conditional_rule.open-extension-coherent» (X := (spMCVZY4EKJK2Z)))
private theorem factEX4KNUQ6F2TP : ¬(TopologicalSpace.NoetherianSpace (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ fact534KTTCTEIM7 («conditional_rule.open-extension-noetherian» (X := (spMCVZY4EKJK2Z)))
private theorem factVFETYM5YWY7K : ¬(ZeroDimensionalSpace (spSMGLIYFBCWQT)) :=
  have _h2495 : Nonempty (spMCVZY4EKJK2Z) := conditionNGVKQJMFLUEB
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (spMCVZY4EKJK2Z)))
private theorem factWZCU5HBY44L4 : ¬(Finite (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factPTNBYA3LLLI2 («conditional_rule.open-extension-finite» (X := (spMCVZY4EKJK2Z)))
private theorem factAUKZ2T5GZSU4 : ¬(Countable (spSMGLIYFBCWQT)) :=
  propLogicNKU4AAMQSKQG _ _ factA2YNS6UABAIE («conditional_rule.open-extension-countable» (X := (spMCVZY4EKJK2Z)))
private theorem factPGW5TBCXX5P5 : FirstCountableTopology (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factMUHG4IZJGK4G («conditional_rule.open-extension-first-countable» (X := (spMCVZY4EKJK2Z)))
private theorem fact6IGFCB4GGGAN : SecondCountableTopology (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factHTWAD5TLDBDS («conditional_rule.open-extension-second-countable» (X := (spMCVZY4EKJK2Z)))
private theorem factCLOZTWGQVQSL : BaireSpace (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factOD6UF25A647D («conditional_rule.open-extension-baire» (X := (spMCVZY4EKJK2Z)))
private theorem fact5BKQBVS2UGIG : T0Space (spSMGLIYFBCWQT) :=
  propLogic4PMWLDHUWOJX _ _ factLHVNFXTETY2Y («conditional_rule.open-extension-t0» (X := (spMCVZY4EKJK2Z)))
private theorem factVHLY5S3VUMXE : ¬(TopologyByExample.TDSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact7TGEBXJHSUTJ («conditional_rule.closed-extension-t-d» (X := (spHNCZPGD4RQGM)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionDL3H4A47P6E3 : Nonempty (spHNCZPGD4RQGM) := by
  have h2513 : Nonempty TopologyByExample.KTopology := conditionYK4DNEL4UDOM
  let : Nonempty TopologyByExample.KTopology := h2513
  have h2512 : Nonempty (spHNCZPGD4RQGM) := inferInstance
  exact h2512
private theorem factZY6ZBU5OEUSE : ¬(T1Space (spLE2ATMIAF2G3)) :=
  have _h2514 : Nonempty (spHNCZPGD4RQGM) := conditionDL3H4A47P6E3
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (spHNCZPGD4RQGM)))
private theorem factBDE26X5KOVQH : ¬(TopologyByExample.KCSpace (spLE2ATMIAF2G3)) :=
  have _h2517 : Nonempty (spHNCZPGD4RQGM) := conditionDL3H4A47P6E3
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (spHNCZPGD4RQGM)))
private theorem factLX5M4XJEN37F : ¬(T2Space (spLE2ATMIAF2G3)) :=
  have _h2520 : Nonempty (spHNCZPGD4RQGM) := conditionDL3H4A47P6E3
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (spHNCZPGD4RQGM)))
private theorem factS2T2HYIARG66 : TopologyByExample.DSpace (spLE2ATMIAF2G3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factWP3YOW3RQF76 («conditional_rule.closed-extension-d-space» (X := (spHNCZPGD4RQGM)))
private theorem factVVD3NUK4XHBA : ¬(TopologyByExample.WellFilteredSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact6V55XE56SQDR («conditional_rule.closed-extension-well-filtered» (X := (spHNCZPGD4RQGM)))
private theorem factWGGFKUDI5EIJ : ¬(TopologyByExample.SoberSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3QTKQLUIMRZD («conditional_rule.closed-extension-sober» (X := (spHNCZPGD4RQGM)))
private theorem fact4VFCO626FSPT : ¬(AlexandrovDiscrete (spLE2ATMIAF2G3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factS2XMUNSUPY63 («conditional_rule.closed-extension-alexandrov-reflection» (X := (spHNCZPGD4RQGM)))
private theorem fact5GXUWFJTDSB7 : ¬(TopologyByExample.ScottTopologySpace (spLE2ATMIAF2G3)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ Shared01.factEABLZUX7JIBW («conditional_rule.closed-extension-scott» (X := (spHNCZPGD4RQGM)))
private theorem factEDIOOEUSLYHF : ¬(TopologyByExample.BSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factUXN4GDJCNTNT («conditional_rule.closed-extension-b-space» (X := (spHNCZPGD4RQGM)))
private theorem factCYG773Z4V7P5 : ¬(TopologyByExample.CSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact67347AAINI2V («conditional_rule.closed-extension-c-space» (X := (spHNCZPGD4RQGM)))
private theorem factNOIAUS2WLHKR : ¬(TopologyByExample.CoreCompactSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVOL5HTOIENZK («conditional_rule.closed-extension-core-compact» (X := (spHNCZPGD4RQGM)))
private theorem factVHLYPP7OKUCQ : ¬(CompactSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ factXTUSTECLPFN4 («conditional_rule.closed-extension-compact» (X := (spHNCZPGD4RQGM)))
private theorem factIJEMOECHUFNY : ¬(LocallyCompactSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factGZTJADG2JWUC («conditional_rule.closed-extension-locally-compact» (X := (spHNCZPGD4RQGM)))
private theorem factS6INUZO77LUH : ¬(PrespectralSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factLD54NEYZ3DRA («conditional_rule.closed-extension-compact-open-basis» (X := (spHNCZPGD4RQGM)))
private theorem factIJGL7RZANAEG : TopologyByExample.CoherentSpace (spLE2ATMIAF2G3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factRQSZOFVPM6KQ («conditional_rule.closed-extension-coherent» (X := (spHNCZPGD4RQGM)))
private theorem factQCBI347D5YTV : ¬(TopologicalSpace.NoetherianSpace (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factMVJKWVTNU7JM («conditional_rule.closed-extension-noetherian» (X := (spHNCZPGD4RQGM)))
private theorem factCTGX3ZCMMI3N : ¬(ZeroDimensionalSpace (spLE2ATMIAF2G3)) :=
  have _h2549 : Nonempty (spHNCZPGD4RQGM) := conditionDL3H4A47P6E3
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (spHNCZPGD4RQGM)))
private theorem factGPUPOZB4UQ4B : ¬(Finite (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact7B4YRMKL26SK («conditional_rule.closed-extension-finite» (X := (spHNCZPGD4RQGM)))
private theorem factXNE2H3CL5ESY : ¬(Countable (spLE2ATMIAF2G3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factXLMXYN5FH5TD («conditional_rule.closed-extension-countable» (X := (spHNCZPGD4RQGM)))
private theorem factT5RBXFR62LUB : FirstCountableTopology (spLE2ATMIAF2G3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact63LQWO463SS5 («conditional_rule.closed-extension-first-countable» (X := (spHNCZPGD4RQGM)))
private theorem factZ4WWRREEGBFU : SecondCountableTopology (spLE2ATMIAF2G3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factUTSI7DBDWSO7 («conditional_rule.closed-extension-second-countable» (X := (spHNCZPGD4RQGM)))
private theorem factUTJHV4YATDI6 : BaireSpace (spLE2ATMIAF2G3) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (spHNCZPGD4RQGM)))
private theorem factIU5LNXLGGUJJ : T0Space (spLE2ATMIAF2G3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factIFLZBYXGCCXU («conditional_rule.closed-extension-t0» (X := (spHNCZPGD4RQGM)))
private theorem factCZR4FUANKA5H : TopologyByExample.TDSpace (spP2JZK7RJRKQ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factBMFZXTJTM7ZI («conditional_rule.closed-extension-t-d» (X := (sp6JK4HGFHLZU7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27DA7RZXT3MK : Nonempty (sp6JK4HGFHLZU7) := by
  have h2567 : Nonempty TopologyByExample.KTopology := conditionYK4DNEL4UDOM
  let : Nonempty TopologyByExample.KTopology := h2567
  have h2566 : Nonempty (sp6JK4HGFHLZU7) := inferInstance
  exact h2566
private theorem fact3EEKZ5IV3ZEH : ¬(T1Space (spP2JZK7RJRKQ3)) :=
  have _h2568 : Nonempty (sp6JK4HGFHLZU7) := condition27DA7RZXT3MK
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (sp6JK4HGFHLZU7)))
private theorem factKAJJ4YLWCDV2 : ¬(TopologyByExample.KCSpace (spP2JZK7RJRKQ3)) :=
  have _h2571 : Nonempty (sp6JK4HGFHLZU7) := condition27DA7RZXT3MK
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6JK4HGFHLZU7)))
private theorem factRGZPIYU3R5KJ : ¬(T2Space (spP2JZK7RJRKQ3)) :=
  have _h2574 : Nonempty (sp6JK4HGFHLZU7) := condition27DA7RZXT3MK
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (sp6JK4HGFHLZU7)))
private theorem factOZBNL6SGJ7PP : TopologyByExample.DSpace (spP2JZK7RJRKQ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factN75U4AZUOX33 («conditional_rule.closed-extension-d-space» (X := (sp6JK4HGFHLZU7)))
private theorem factQTU6DM24HK5V : ¬(TopologyByExample.WellFilteredSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factHDXP76TVWTPD («conditional_rule.closed-extension-well-filtered» (X := (sp6JK4HGFHLZU7)))
private theorem fact4ZGVMRGN5CRR : ¬(TopologyByExample.SoberSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factMXUGZYXKTHNW («conditional_rule.closed-extension-sober» (X := (sp6JK4HGFHLZU7)))
private theorem factS7U6AVMDPILW : ¬(AlexandrovDiscrete (spP2JZK7RJRKQ3)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factYN6UMZEJR62F («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6JK4HGFHLZU7)))
private theorem fact3IEOJZIBTXTQ : ¬(TopologyByExample.ScottTopologySpace (spP2JZK7RJRKQ3)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ Shared01.fact6OF7UUE4C7VZ («conditional_rule.closed-extension-scott» (X := (sp6JK4HGFHLZU7)))
private theorem factPG6FFHE4VEVP : ¬(TopologyByExample.BSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact6BWDOTBEVYTT («conditional_rule.closed-extension-b-space» (X := (sp6JK4HGFHLZU7)))
private theorem factOJLPVGX2AYKZ : ¬(TopologyByExample.CSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factWF7EFJXODDFG («conditional_rule.closed-extension-c-space» (X := (sp6JK4HGFHLZU7)))
private theorem fact4B4VHQ3QXV2G : ¬(TopologyByExample.CoreCompactSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact5PENWMA2KCLR («conditional_rule.closed-extension-core-compact» (X := (sp6JK4HGFHLZU7)))
private theorem factCE7O2V5O2KHH : ¬(CompactSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ fact3D4QMRODYNA3 («conditional_rule.closed-extension-compact» (X := (sp6JK4HGFHLZU7)))
private theorem factIEYF6XY72ANU : ¬(LocallyCompactSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factKNGXHQFABUX6 («conditional_rule.closed-extension-locally-compact» (X := (sp6JK4HGFHLZU7)))
private theorem fact6LHASMGPKUAX : ¬(PrespectralSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact5QGQJ62LWKRK («conditional_rule.closed-extension-compact-open-basis» (X := (sp6JK4HGFHLZU7)))
private theorem factRXGO5APQYGS3 : TopologyByExample.CoherentSpace (spP2JZK7RJRKQ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factSKS4INATYGNT («conditional_rule.closed-extension-coherent» (X := (sp6JK4HGFHLZU7)))
private theorem factVREZKLJBHDD5 : ¬(TopologicalSpace.NoetherianSpace (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factPJ4TB5NXSXKX («conditional_rule.closed-extension-noetherian» (X := (sp6JK4HGFHLZU7)))
private theorem factP7ZDOAXTOEZA : ¬(ZeroDimensionalSpace (spP2JZK7RJRKQ3)) :=
  have _h2603 : Nonempty (sp6JK4HGFHLZU7) := condition27DA7RZXT3MK
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6JK4HGFHLZU7)))
private theorem factSYGUMR5SU2XI : ¬(Finite (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factRNS32D3DZ42S («conditional_rule.closed-extension-finite» (X := (sp6JK4HGFHLZU7)))
private theorem factRQ562ZZAZHPR : ¬(Countable (spP2JZK7RJRKQ3)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact5OL4WL3DPFB5 («conditional_rule.closed-extension-countable» (X := (sp6JK4HGFHLZU7)))
private theorem factQ5WHGK63IIRV : FirstCountableTopology (spP2JZK7RJRKQ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact55YIGDAAVM4G («conditional_rule.closed-extension-first-countable» (X := (sp6JK4HGFHLZU7)))
private theorem fact6DPGNBGAGEDJ : SecondCountableTopology (spP2JZK7RJRKQ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factNLNXV7FQAWI7 («conditional_rule.closed-extension-second-countable» (X := (sp6JK4HGFHLZU7)))
private theorem factWGK24ANVARUB : BaireSpace (spP2JZK7RJRKQ3) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (sp6JK4HGFHLZU7)))
private theorem factIVCLFU7F2KDN : T0Space (spP2JZK7RJRKQ3) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factB2DFZNCDBHDP («conditional_rule.closed-extension-t0» (X := (sp6JK4HGFHLZU7)))
private theorem fact23B73BUBNS44 : TopologyByExample.TDSpace (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factKR5GRZ27FSLX («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factOYCAUDEPEK4T : FirstCountableTopology (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factPKN3YSUM7GML («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factF6VXCVA6WCBQ : TopologyByExample.CoherentSpace (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factYQA3DJ5K5P7Q («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factM5LAYLE24LXR : BaireSpace (spAJBABZ44556A) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factCYKNWRIHBOE5 : TopologyByExample.PathPreconnectedSpace (spAJBABZ44556A) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem fact5QE4GH3FWWWZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))) :=
  have _h2631 : Nonempty (sp6JK4HGFHLZU7) := condition27DA7RZXT3MK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp6JK4HGFHLZU7)))
private theorem fact3A7WNL5QJLEW : ¬(TopologyByExample.ArcConnectedSpace (spAJBABZ44556A)) :=
  propLogicFMFBO3QBI4TO _ _ fact5QE4GH3FWWWZ («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factEYWXUBWKRMK3 : ¬(T2Space (spAJBABZ44556A)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factCYKNWRIHBOE5 fact3A7WNL5QJLEW (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (spAJBABZ44556A)))
private theorem fact6P76KAKQAODX : ¬(T1Space (spAJBABZ44556A)) :=
  propLogicIPO7HJRHSK25 _ _ _ _ _ factOYCAUDEPEK4T factF6VXCVA6WCBQ factM5LAYLE24LXR factEYWXUBWKRMK3 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (spAJBABZ44556A)))
private theorem fact4G5N52ERVQ65 : ¬(TopologyByExample.WellFilteredSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factPVG5ZUPKNIAI («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem fact42CCFTOCUPO3 : ¬(TopologyByExample.KCSpace (spAJBABZ44556A)) :=
  propLogicHSOW4744KAQM _ _ fact4G5N52ERVQ65 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (spAJBABZ44556A)))
private theorem fact3SRFUTABZHX5 : TopologyByExample.DSpace (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factPGF3NJX4BDPE («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factDSW5MTOJL4KC : ¬(TopologyByExample.SoberSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact6N3CJHJKV46P («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem fact67XZZ5GGZ7SD : ¬(AlexandrovDiscrete (spAJBABZ44556A)) :=
  propLogicFMFBO3QBI4TO _ _ Shared01.factECI2DEV5FWJQ («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factJQS2DNSI444I : ¬(TopologyByExample.ScottTopologySpace (spAJBABZ44556A)) :=
  propLogicP5W7WD3R6557 _ _ _ Shared01.factWHT2GHYQF2OW («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factRQOMZEM2ZDCP : ¬(TopologyByExample.BSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factEANAA2ROB6N3 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factQ4EB7Y2THS3W : ¬(TopologyByExample.CSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factXRYK5E37T6Y5 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem fact2VS2ARTSYELA : ¬(TopologyByExample.CoreCompactSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factYM2JDYD6NPVR («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factXU3H67V64W4K : CompactSpace (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factDDH7J557CPHY («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factOKETVFM4J3CS : ¬(LocallyCompactSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factQ3QLFWJW2PMU («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factLLN4BWVN7HK6 : ¬(PrespectralSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factYYD3BXDEBRFC («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factAF5DLE3QOSG4 : ¬(TopologicalSpace.NoetherianSpace (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.fact5M3KEMHOFPD5 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factRJSYR5R72USH : PreconnectedSpace (spAJBABZ44556A) :=
  propLogicOVQ5B3QYRHE2 _ _ factCYKNWRIHBOE5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spAJBABZ44556A)))
private theorem factBAWGY6CFI2D5 : ¬(IndiscreteTopology (spAJBABZ44556A)) :=
  propLogicHSOW4744KAQM _ _ factAF5DLE3QOSG4 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (spAJBABZ44556A)))
private theorem factOLDU5EUGCOZR : ¬(ZeroDimensionalSpace (spAJBABZ44556A)) :=
  propLogic35ABAMOZBBM3 _ _ _ factRJSYR5R72USH factBAWGY6CFI2D5 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (spAJBABZ44556A)))
private theorem fact763W2UIMUTUY : ¬(Finite (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factNLNDOGRWWQYB («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factSX5YFDPCLDPP : ¬(Countable (spAJBABZ44556A)) :=
  propLogic65OWCPMFE6TS _ _ Shared01.factYPGT6NCN5QO4 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factCQUJ67ZQTMJ7 : SecondCountableTopology (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factWH2WM3R6TILJ («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factFBGOXUXQU62Z : T0Space (spAJBABZ44556A) :=
  propLogicKYWSBY647C7G _ _ Shared01.factEZCFY6JHXRGF («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (sp6JK4HGFHLZU7))))
private theorem factU2JJOPUCKJM5 : ¬(TopologyByExample.TDSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact4FZSWUBISRED («conditional_rule.closed-extension-t-d» (X := (spS666RV3ODQ2E)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionEMAUNVB4IQOH : Nonempty ((TopologyByExample.PosetTwoZeros) × (ℚ)) := by
  have h2681 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  let : Nonempty TopologyByExample.PosetTwoZeros := h2681
  have h2682 : Nonempty ℚ := conditionAP6WOTVCTF3J
  let : Nonempty ℚ := h2682
  have h2680 : Nonempty ((TopologyByExample.PosetTwoZeros) × (ℚ)) := inferInstance
  exact h2680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3OT6ZK4H5RTB : Nonempty (spS666RV3ODQ2E) := by
  have h2683 : Nonempty ((TopologyByExample.PosetTwoZeros) × (ℚ)) := conditionEMAUNVB4IQOH
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (ℚ)) := h2683
  have h2679 : Nonempty (spS666RV3ODQ2E) := inferInstance
  exact h2679
private theorem factJG7LK6OHRAUY : ¬(T1Space (spAMFMVAPHQUNY)) :=
  have _h2684 : Nonempty (spS666RV3ODQ2E) := condition3OT6ZK4H5RTB
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (spS666RV3ODQ2E)))
private theorem factUV3WWUZT5XXY : ¬(TopologyByExample.KCSpace (spAMFMVAPHQUNY)) :=
  have _h2687 : Nonempty (spS666RV3ODQ2E) := condition3OT6ZK4H5RTB
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (spS666RV3ODQ2E)))
private theorem factTKSDXYJN62QC : ¬(T2Space (spAMFMVAPHQUNY)) :=
  have _h2690 : Nonempty (spS666RV3ODQ2E) := condition3OT6ZK4H5RTB
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (spS666RV3ODQ2E)))
private theorem factDO2WETPUWZJ5 : TopologyByExample.DSpace (spAMFMVAPHQUNY) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact764EJKYWNGDY («conditional_rule.closed-extension-d-space» (X := (spS666RV3ODQ2E)))
private theorem factG7TYKIPWBLEZ : ¬(TopologyByExample.WellFilteredSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factAX4WFQJ3WR57 («conditional_rule.closed-extension-well-filtered» (X := (spS666RV3ODQ2E)))
private theorem factNYZRTX4LCF2Z : ¬(TopologyByExample.SoberSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factW2SHF7BGHRWL («conditional_rule.closed-extension-sober» (X := (spS666RV3ODQ2E)))
private theorem factKOLWZLK5ZQ5Q : ¬(AlexandrovDiscrete (spAMFMVAPHQUNY)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factXLNR5QN3IO7Y («conditional_rule.closed-extension-alexandrov-reflection» (X := (spS666RV3ODQ2E)))
private theorem factDYVN3FWQ2OGZ : ¬(TopologyByExample.ScottTopologySpace (spAMFMVAPHQUNY)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ Shared01.factXRGR2VBYL56F («conditional_rule.closed-extension-scott» (X := (spS666RV3ODQ2E)))
private theorem factWBZK3FFAR6MX : ¬(TopologyByExample.BSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factBCFWFCUXNCQA («conditional_rule.closed-extension-b-space» (X := (spS666RV3ODQ2E)))
private theorem fact2YKHO3H6N7JC : ¬(TopologyByExample.CSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3SEBVG3HUCX3 («conditional_rule.closed-extension-c-space» (X := (spS666RV3ODQ2E)))
private theorem factXFCJVC3Z46Y6 : ¬(TopologyByExample.CoreCompactSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factNY7OYRZBMLVS («conditional_rule.closed-extension-core-compact» (X := (spS666RV3ODQ2E)))
private theorem factL4YHBR55TL2H : ¬(CompactSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ fact2LXG5B7KQXIN («conditional_rule.closed-extension-compact» (X := (spS666RV3ODQ2E)))
private theorem factVIDAKR4AIJLD : ¬(LocallyCompactSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factGH4LDDMNPJ4G («conditional_rule.closed-extension-locally-compact» (X := (spS666RV3ODQ2E)))
private theorem fact6UAS7WLR4G3N : ¬(PrespectralSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact2SLBKIIV6RLK («conditional_rule.closed-extension-compact-open-basis» (X := (spS666RV3ODQ2E)))
private theorem factDOTGFEOJVC6R : ¬(TopologyByExample.CoherentSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZRUEX23ZVW7R («conditional_rule.closed-extension-coherent» (X := (spS666RV3ODQ2E)))
private theorem factG3ZV2VWJZX2E : ¬(TopologicalSpace.NoetherianSpace (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factEEECCXQS4NOV («conditional_rule.closed-extension-noetherian» (X := (spS666RV3ODQ2E)))
private theorem factVR37VHOT53OJ : ¬(ZeroDimensionalSpace (spAMFMVAPHQUNY)) :=
  have _h2719 : Nonempty (spS666RV3ODQ2E) := condition3OT6ZK4H5RTB
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (spS666RV3ODQ2E)))
private theorem factR2BCT6T5L4LR : ¬(Finite (spAMFMVAPHQUNY)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact4CSSIKBAKXJJ («conditional_rule.closed-extension-finite» (X := (spS666RV3ODQ2E)))
private theorem factQJS3SVNR25ZS : Countable (spAMFMVAPHQUNY) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factCYJA6QDD5FID («conditional_rule.closed-extension-countable» (X := (spS666RV3ODQ2E)))
private theorem fact7UJB4LQ2UZ6F : FirstCountableTopology (spAMFMVAPHQUNY) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factOGFJB7NVUCOR («conditional_rule.closed-extension-first-countable» (X := (spS666RV3ODQ2E)))
private theorem factINFQ3LAFZMIT : SecondCountableTopology (spAMFMVAPHQUNY) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factIYDDENPJU656 («conditional_rule.closed-extension-second-countable» (X := (spS666RV3ODQ2E)))
private theorem factZ7TVHVBCZXN7 : BaireSpace (spAMFMVAPHQUNY) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (spS666RV3ODQ2E)))
private theorem factVMMMDSMRBS5J : T0Space (spAMFMVAPHQUNY) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factQ6GQ6CHBZ23N («conditional_rule.closed-extension-t0» (X := (spS666RV3ODQ2E)))
private theorem factYCNCYR4TDGF4 : ¬(TopologyByExample.TDSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factLWE4MQSDAFIH («conditional_rule.closed-extension-t-d» (X := (spEYAZRMDUC5SX)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6OIVDHX45RJ4 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2737 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionWJJOZOGYJUJT : Nonempty (spEYAZRMDUC5SX) := by
  have h2738 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  let : Nonempty TopologyByExample.NatTopScottSpace := h2738
  have h2736 : Nonempty (spEYAZRMDUC5SX) := inferInstance
  exact h2736
private theorem factKDTZVQAMPIOX : ¬(T1Space (spIB72SFUWYBIW)) :=
  have _h2739 : Nonempty (spEYAZRMDUC5SX) := conditionWJJOZOGYJUJT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (spEYAZRMDUC5SX)))
private theorem factJGABI574BO5N : ¬(TopologyByExample.KCSpace (spIB72SFUWYBIW)) :=
  have _h2742 : Nonempty (spEYAZRMDUC5SX) := conditionWJJOZOGYJUJT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (spEYAZRMDUC5SX)))
private theorem factON227E2TVJV5 : ¬(T2Space (spIB72SFUWYBIW)) :=
  have _h2745 : Nonempty (spEYAZRMDUC5SX) := conditionWJJOZOGYJUJT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (spEYAZRMDUC5SX)))
private theorem factS3OEHKMECPEP : ¬(TopologyByExample.DSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factHCD6F7HNO55X («conditional_rule.closed-extension-d-space» (X := (spEYAZRMDUC5SX)))
private theorem factAQ75VV7C6OQV : ¬(TopologyByExample.WellFilteredSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factPAS242XDSQVE («conditional_rule.closed-extension-well-filtered» (X := (spEYAZRMDUC5SX)))
private theorem factVM5KIKJXFJCA : ¬(TopologyByExample.SoberSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factSASITDJP73UD («conditional_rule.closed-extension-sober» (X := (spEYAZRMDUC5SX)))
private theorem factPVJJICFNBQDX : ¬(AlexandrovDiscrete (spIB72SFUWYBIW)) :=
  propLogicAHLBXSEGHYIE _ _ fact2ZFB3HZAHOSQ («conditional_rule.closed-extension-alexandrov-reflection» (X := (spEYAZRMDUC5SX)))
private theorem fact4TNXZWQOYZGY : ¬(TopologyByExample.ScottTopologySpace (spIB72SFUWYBIW)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ factTYN3RBBHZ7DS («conditional_rule.closed-extension-scott» (X := (spEYAZRMDUC5SX)))
private theorem factTXIOMYXRTPK3 : ¬(TopologyByExample.BSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factICCLXWFUB3TY («conditional_rule.closed-extension-b-space» (X := (spEYAZRMDUC5SX)))
private theorem factE526ZCFHQUQT : ¬(TopologyByExample.CSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factRCZMAC5O6UX7 («conditional_rule.closed-extension-c-space» (X := (spEYAZRMDUC5SX)))
private theorem factPZYSE4ILOBJJ : TopologyByExample.CoreCompactSpace (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factLZS62VIOCHBZ («conditional_rule.closed-extension-core-compact» (X := (spEYAZRMDUC5SX)))
private theorem factRDE4NOJ3EOPP : CompactSpace (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factAJXRKS2ID524 («conditional_rule.closed-extension-compact» (X := (spEYAZRMDUC5SX)))
private theorem factDWY6B4UJUREN : LocallyCompactSpace (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factDG5MKA6REXXI («conditional_rule.closed-extension-locally-compact» (X := (spEYAZRMDUC5SX)))
private theorem fact2LHMMYWDLNIT : PrespectralSpace (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ fact2VQYM7JLJ6DF («conditional_rule.closed-extension-compact-open-basis» (X := (spEYAZRMDUC5SX)))
private theorem factC6PVEPGFDMLG : ¬(TopologyByExample.CoherentSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ fact6TBFTWYCDLOD («conditional_rule.closed-extension-coherent» (X := (spEYAZRMDUC5SX)))
private theorem factCOYCV6L2UWFB : ¬(TopologicalSpace.NoetherianSpace (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factWWO2IBT25BWA («conditional_rule.closed-extension-noetherian» (X := (spEYAZRMDUC5SX)))
private theorem factOFXZNENKVH7E : ¬(ZeroDimensionalSpace (spIB72SFUWYBIW)) :=
  have _h2774 : Nonempty (spEYAZRMDUC5SX) := conditionWJJOZOGYJUJT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (spEYAZRMDUC5SX)))
private theorem factJIG44HV7NDPD : ¬(Finite (spIB72SFUWYBIW)) :=
  propLogicNKU4AAMQSKQG _ _ factTBC5BFR4U4MJ («conditional_rule.closed-extension-finite» (X := (spEYAZRMDUC5SX)))
private theorem factM5VARAEDYMKM : Countable (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factEZHCXHM6QW5I («conditional_rule.closed-extension-countable» (X := (spEYAZRMDUC5SX)))
private theorem factWXBANMIKCNWE : FirstCountableTopology (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factIAEJFX7YA4VY («conditional_rule.closed-extension-first-countable» (X := (spEYAZRMDUC5SX)))
private theorem factQY6J33CZRBSK : SecondCountableTopology (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factGG6CXAAAV7KE («conditional_rule.closed-extension-second-countable» (X := (spEYAZRMDUC5SX)))
private theorem factJN2DDTP7KECL : BaireSpace (spIB72SFUWYBIW) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (spEYAZRMDUC5SX)))
private theorem factPMF4BP53HPU3 : T0Space (spIB72SFUWYBIW) :=
  propLogic4PMWLDHUWOJX _ _ factGOES6LZKXDPN («conditional_rule.closed-extension-t0» (X := (spEYAZRMDUC5SX)))
private theorem factSHINBI4JQM7R : TopologyByExample.TDSpace (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factJ2OYAJWXPX2O («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGE4B7VNLQCK7 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h2792 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h2792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOB3K7BTMR4NW : Nonempty TopologyByExample.NatUpperSpace := by
  have h2794 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h2794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJS4UWG7GLUI4 : Nonempty ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) := by
  have h2793 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  let : Nonempty TopologyByExample.TwoLimitSequence := h2793
  have h2795 : Nonempty TopologyByExample.NatUpperSpace := conditionOB3K7BTMR4NW
  let : Nonempty TopologyByExample.NatUpperSpace := h2795
  have h2791 : Nonempty ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h2791
private theorem factSO2IB236VC3I : ¬(T1Space (spJXQWZVIOPSM5)) :=
  have _h2796 : Nonempty ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) := conditionJS4UWG7GLUI4
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factTERYWEF5UQGJ : ¬(TopologyByExample.KCSpace (spJXQWZVIOPSM5)) :=
  have _h2799 : Nonempty ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) := conditionJS4UWG7GLUI4
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factCN3XXR7T3Z3C : ¬(T2Space (spJXQWZVIOPSM5)) :=
  have _h2802 : Nonempty ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) := conditionJS4UWG7GLUI4
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factM6ZEQ5RJ7RAP : ¬(TopologyByExample.DSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factUDBE6KXBLOKE («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factVGBITW6UUHDU : ¬(TopologyByExample.WellFilteredSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZ6L4BIUCEFB5 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact5MVV4PFVDTEC : ¬(TopologyByExample.SoberSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factWYKRPBNJNKYO («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factRZ2NHTBYOZTA : ¬(AlexandrovDiscrete (spJXQWZVIOPSM5)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factETIPFW22KDYB («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact33LXC6A4XUDJ : ¬(TopologyByExample.ScottTopologySpace (spJXQWZVIOPSM5)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ Shared01.factIVKD5T7FJG2E («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact3KNXJIYICACI : ¬(TopologyByExample.BSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factF22OZIL335DS («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact3THVBOOELAGL : ¬(TopologyByExample.CSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factLVWXNTBETPTW («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factVFGMPZDRYWEF : TopologyByExample.CoreCompactSpace (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factBNUYGUKBH5DE («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factQ5AITKK77PQX : CompactSpace (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factW2EV2W3W6RIH («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact5LYUXGZUTLNN : LocallyCompactSpace (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact325GCEDZSTBE («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact3ITZPDW3DAYM : PrespectralSpace (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factYTQ6NYJZTHJY («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact47KDTJ3QXK4I : ¬(TopologyByExample.CoherentSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factWPYAUVNOHJ5U («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factRUHFSQGUNWRB : ¬(TopologicalSpace.NoetherianSpace (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVRLRGDWS4JXB («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factVAR4ULGMQ4HG : ¬(ZeroDimensionalSpace (spJXQWZVIOPSM5)) :=
  have _h2831 : Nonempty ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) := conditionJS4UWG7GLUI4
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factMBIQHFMDDHTG : ¬(Finite (spJXQWZVIOPSM5)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factR5P3P6YLAZGE («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factKIMAC36Q3U6Q : Countable (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factKOH7EDVGF5II («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factME4E2QFSNKTL : FirstCountableTopology (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factDRF7HBD5LNTN («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact3IWKRSSPZ27B : SecondCountableTopology (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factRTHRDUQ6JRAF («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factKCFZZG6UMWY6 : BaireSpace (spJXQWZVIOPSM5) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact4B4MT7QMDR23 : T0Space (spJXQWZVIOPSM5) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factZZZCVQI35C5E («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem factJUTQ5DHB5G6L : ¬(T1Space (sp6EUY4YXEVBO2)) :=
  have _h2846 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  have _h2847 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQD4DD52PRMTR («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factX3XYK5RSHIUW : ¬(TopologyByExample.KCSpace (sp6EUY4YXEVBO2)) :=
  have _h2850 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  have _h2851 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  propLogicYVBQRYXDBRBZ _ _ _ Shared01.factAVLKAHSJ3CPE («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factSD6BEWO57V4E : ¬(T2Space (sp6EUY4YXEVBO2)) :=
  have _h2854 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  have _h2855 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXITP4BSNYBRS («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact7TENY7D4B75Z : CompactSpace (sp6EUY4YXEVBO2) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared01.factHJTCJOBWNTJW Shared01.factAAAFGIPYQYHS (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factZXH5LCV453IK : ¬(TopologicalSpace.NoetherianSpace (sp6EUY4YXEVBO2)) :=
  have _h2860 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  have _h2861 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factJFYYLOM46UF3 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factZXKVF4V36YIG : ¬(ZeroDimensionalSpace (sp6EUY4YXEVBO2)) :=
  have _h2864 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  have _h2865 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7QQHVJKBGLVD («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factOZVTMSBCS572 : ¬(Finite (sp6EUY4YXEVBO2)) :=
  have _h2868 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  have _h2869 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPY63BF6HWITM («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factDXEUWO6RTJI2 : ¬(TopologyByExample.TDSpace (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ fact4RCEPCACMG3W («conditional_rule.closed-extension-t-d» (X := (spYZDIWQMGK5BT)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionHMJO5PWBPKXM : Nonempty (spYZDIWQMGK5BT) := by
  have h2875 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  let : Nonempty TopologyByExample.NatTopScottSpace := h2875
  have h2874 : Nonempty (spYZDIWQMGK5BT) := inferInstance
  exact h2874
private theorem factI44ZA26VRFWC : ¬(T1Space (spWJ47MYRQC7DM)) :=
  have _h2876 : Nonempty (spYZDIWQMGK5BT) := conditionHMJO5PWBPKXM
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (spYZDIWQMGK5BT)))
private theorem factSWOWTHAVRUFJ : ¬(TopologyByExample.KCSpace (spWJ47MYRQC7DM)) :=
  have _h2879 : Nonempty (spYZDIWQMGK5BT) := conditionHMJO5PWBPKXM
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := (spYZDIWQMGK5BT)))
private theorem factIBO4MM2JIIOK : ¬(T2Space (spWJ47MYRQC7DM)) :=
  have _h2882 : Nonempty (spYZDIWQMGK5BT) := conditionHMJO5PWBPKXM
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (spYZDIWQMGK5BT)))
private theorem factGS6IPZXHMW7M : ¬(TopologyByExample.DSpace (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ fact5N47WBZS7ECS («conditional_rule.closed-extension-d-space» (X := (spYZDIWQMGK5BT)))
private theorem fact5ZAHNZUWXYH6 : ¬(TopologyByExample.WellFilteredSpace (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ factWC64HWMGPJNX («conditional_rule.closed-extension-well-filtered» (X := (spYZDIWQMGK5BT)))
private theorem factQHAK3F2AQBN5 : ¬(TopologyByExample.SoberSpace (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ fact2QNR4GGNNEMA («conditional_rule.closed-extension-sober» (X := (spYZDIWQMGK5BT)))
private theorem factLD55EAFJHOLS : ¬(AlexandrovDiscrete (spWJ47MYRQC7DM)) :=
  propLogicAHLBXSEGHYIE _ _ fact7DO5GQQ4JLSI («conditional_rule.closed-extension-alexandrov-reflection» (X := (spYZDIWQMGK5BT)))
private theorem factLBVCLK6CSYL6 : ¬(TopologyByExample.ScottTopologySpace (spWJ47MYRQC7DM)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ factSYMP3QPFBNMA («conditional_rule.closed-extension-scott» (X := (spYZDIWQMGK5BT)))
private theorem factN5SE2V2FRCYX : ¬(TopologyByExample.BSpace (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ factYGJPJOSBQEXP («conditional_rule.closed-extension-b-space» (X := (spYZDIWQMGK5BT)))
private theorem factA5PX2BFZU45R : ¬(TopologyByExample.CSpace (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ factNMML3ZYUYJEH («conditional_rule.closed-extension-c-space» (X := (spYZDIWQMGK5BT)))
private theorem factBPREHDR5NITM : TopologyByExample.CoreCompactSpace (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factSOREJMHKFLPE («conditional_rule.closed-extension-core-compact» (X := (spYZDIWQMGK5BT)))
private theorem factTLH4T7WH2ADQ : CompactSpace (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factKZWLBFZIEDQ4 («conditional_rule.closed-extension-compact» (X := (spYZDIWQMGK5BT)))
private theorem factAIYSM4LUYE7F : LocallyCompactSpace (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factWX3DHYMTXFYZ («conditional_rule.closed-extension-locally-compact» (X := (spYZDIWQMGK5BT)))
private theorem fact6UVGEVYBKNXJ : PrespectralSpace (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factUSLCFZFDEQW6 («conditional_rule.closed-extension-compact-open-basis» (X := (spYZDIWQMGK5BT)))
private theorem factFMGCWO7D4ACP : TopologyByExample.CoherentSpace (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factMMF4NNWLWGQG («conditional_rule.closed-extension-coherent» (X := (spYZDIWQMGK5BT)))
private theorem factTKTO6NKD7Y5N : TopologicalSpace.NoetherianSpace (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factXXGEHEOR5SCG («conditional_rule.closed-extension-noetherian» (X := (spYZDIWQMGK5BT)))
private theorem factFGP2ADCKQX46 : ¬(ZeroDimensionalSpace (spWJ47MYRQC7DM)) :=
  have _h2911 : Nonempty (spYZDIWQMGK5BT) := conditionHMJO5PWBPKXM
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (spYZDIWQMGK5BT)))
private theorem fact2RL74GQQZCWI : ¬(Finite (spWJ47MYRQC7DM)) :=
  propLogicNKU4AAMQSKQG _ _ factNBUNIBC3MM6T («conditional_rule.closed-extension-finite» (X := (spYZDIWQMGK5BT)))
private theorem factE4LSHOKLARSK : Countable (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factYE6S2A2ZLKCF («conditional_rule.closed-extension-countable» (X := (spYZDIWQMGK5BT)))
private theorem factOBW6BH4SVJRD : FirstCountableTopology (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factCDFXRWEC4L7P («conditional_rule.closed-extension-first-countable» (X := (spYZDIWQMGK5BT)))
private theorem fact3QIXWDOAIAL3 : SecondCountableTopology (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ factQFCLECQMJXM7 («conditional_rule.closed-extension-second-countable» (X := (spYZDIWQMGK5BT)))
private theorem factKL2BRWV3K67F : BaireSpace (spWJ47MYRQC7DM) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := (spYZDIWQMGK5BT)))
private theorem factZEAEB3BBTAPE : T0Space (spWJ47MYRQC7DM) :=
  propLogic4PMWLDHUWOJX _ _ fact7E7O2WKNC7EC («conditional_rule.closed-extension-t0» (X := (spYZDIWQMGK5BT)))
private theorem fact7GGOMP4I4NU3 : ¬(TopologyByExample.TDSpace (spMW2UZ5EYIXCI)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factFRUGTKNW5CGK («conditional_rule.closed-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h2930 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2930
  have h2929 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2930
    exact (inferInstance))
  exact h2929
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionGORARZGB267N : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2931 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  let : Nonempty (CofiniteTopology ℕ) := h2931
  have h2932 : Nonempty TopologyByExample.NatTopScottSpace := condition6OIVDHX45RJ4
  let : Nonempty TopologyByExample.NatTopScottSpace := h2932
  have h2928 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2928
private theorem factHLHTZJYWJ76J : ¬(T1Space (spMW2UZ5EYIXCI)) :=
  have _h2933 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := conditionGORARZGB267N
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factZ7EHEPEJL2DT : ¬(TopologyByExample.KCSpace (spMW2UZ5EYIXCI)) :=
  have _h2936 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := conditionGORARZGB267N
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factTOLBY2OPE63W : ¬(T2Space (spMW2UZ5EYIXCI)) :=
  have _h2939 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := conditionGORARZGB267N
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factG6B5BVXD37PS : TopologyByExample.DSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factA45FLSMQGZF5 («conditional_rule.closed-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factZSNHIZ76OCNJ : ¬(TopologyByExample.WellFilteredSpace (spMW2UZ5EYIXCI)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factEM6Y5QM6Z3VG («conditional_rule.closed-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factPFHYUSW5JQIB : ¬(TopologyByExample.SoberSpace (spMW2UZ5EYIXCI)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factVGO33NFNDLIA («conditional_rule.closed-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factYT5U55PMUVGI : ¬(AlexandrovDiscrete (spMW2UZ5EYIXCI)) :=
  propLogicAHLBXSEGHYIE _ _ Shared01.factL2TDRPCPS5IC («conditional_rule.closed-extension-alexandrov-reflection» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factX2KIB7ORLTAX : ¬(TopologyByExample.ScottTopologySpace (spMW2UZ5EYIXCI)) :=
  propLogicXQOJDLPTMOJ7 _ _ _ Shared01.factDI7SL7KCD6NT («conditional_rule.closed-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factIWSC6SPYXJBM : ¬(TopologyByExample.BSpace (spMW2UZ5EYIXCI)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factZTOOY7LS7OVD («conditional_rule.closed-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factXOBB4F2ELVP4 : ¬(TopologyByExample.CSpace (spMW2UZ5EYIXCI)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact3N2B77U5CQK5 («conditional_rule.closed-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factKIE6UFOOEHBW : TopologyByExample.CoreCompactSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factE7W5UW7J6WVQ («conditional_rule.closed-extension-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factHYML4HISVTZG : CompactSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact3YXNB33HARAB («conditional_rule.closed-extension-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factWWTVFZHJJXTF : LocallyCompactSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factUYUP4EW6VP7X («conditional_rule.closed-extension-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factEXRWQLOLGBBM : PrespectralSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factTHKHBGZ25LDZ («conditional_rule.closed-extension-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factBMIUVAA7IX5U : TopologyByExample.CoherentSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factNOTERRHKZEJU («conditional_rule.closed-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factPPYBCCN3AUXS : TopologicalSpace.NoetherianSpace (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factJIYONNNBL6RL («conditional_rule.closed-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factFEMHVNKY75IW : ¬(ZeroDimensionalSpace (spMW2UZ5EYIXCI)) :=
  have _h2968 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := conditionGORARZGB267N
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factYMZKC5ZZTWVT : ¬(Finite (spMW2UZ5EYIXCI)) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factKQ7Z3GTJ5D2Q («conditional_rule.closed-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5JZQGTNJ4ZQJ : Countable (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factUQMZZOGK3NS4 («conditional_rule.closed-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factH7TFJLVR7OIJ : FirstCountableTopology (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factYJCGCAHBZVBR («conditional_rule.closed-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factLXX7OBDZHACT : SecondCountableTopology (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact5E2FVIVYJ3HC («conditional_rule.closed-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factULPXXAN5BO6Y : BaireSpace (spMW2UZ5EYIXCI) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem factAZR4NJ3LAF4T : T0Space (spMW2UZ5EYIXCI) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factII3SVTW6THNE («conditional_rule.closed-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIBV2ZUCJYXES : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2985 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2986 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2985
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2986
  have h2984 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2985
    let h_nonempty := h2986
    exact (inferInstance))
  exact h2984
private theorem factK6YAS7GG4GQG : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h2987 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h2988 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factI2B5UCXSD645 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2VQBBEZPKSPE : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h2991 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2991
  have h2992 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  let : Nonempty TopologyByExample.TwoLimitSequence := h2992
  have h2990 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h2990
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionW74P5V4YDUXC : Nonempty TopologyByExample.Gao.Space := by
  have h2994 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h2994
private theorem factPOYFER47BDTU : ¬(TopologyByExample.TDSpace (spRJOHTWCFS67W)) :=
  have _h2993 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h2995 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogic6X4LPGK4BAIJ _ _ _ factK6YAS7GG4GQG («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factIIQVS2ASX5UO : Countable TopologyByExample.Gao.Space := inferInstance
private theorem factRT2BXGCYW6A6 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact3QW4SJ2UHSK3 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factRT2BXGCYW6A6 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem factFQYMBKPDAFEZ : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factIIQVS2ASX5UO fact3QW4SJ2UHSK3 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem factASEV47JAYMFY : ¬(T1Space (spRJOHTWCFS67W)) :=
  have _h3002 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3003 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ factFQYMBKPDAFEZ («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact3CWCTJYQRRU5 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2ONNXVYZFURY _ _ factIIQVS2ASX5UO (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem factY6O2EEP7LLRJ : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ fact3CWCTJYQRRU5 fact3QW4SJ2UHSK3 (fun _ _ ↦ «conditional_rule.sigma-compact-kc-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem factCHRDM5EIWRKP : ¬(TopologyByExample.KCSpace (spRJOHTWCFS67W)) :=
  have _h3010 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3011 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicJTINVRQPEKBV _ _ _ factY6O2EEP7LLRJ («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factELY3OQRIKHU4 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ fact3CWCTJYQRRU5 fact3QW4SJ2UHSK3 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact6MI7SYAUFRH6 : ¬(T2Space (spRJOHTWCFS67W)) :=
  have _h3016 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3017 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ factELY3OQRIKHU4 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factRSURH5XGUCTJ : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3021 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h3022 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQRRFTRJOJDZN («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factX7N3T2O2MKIW : ¬(TopologyByExample.DSpace (spRJOHTWCFS67W)) :=
  have _h3024 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3025 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogic6X4LPGK4BAIJ _ _ _ factRSURH5XGUCTJ («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factTDGKMHC6WAA6 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem factEFZTWBQYRSR5 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem factTQXYHELEHD5T : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3030 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicHSOW4744KAQM _ _ factEFZTWBQYRSR5 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem factQG2CDBCX7LFW : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factTDGKMHC6WAA6 factTQXYHELEHD5T (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem factLD2IYQHUP4MF : ¬(TopologyByExample.WellFilteredSpace (spRJOHTWCFS67W)) :=
  have _h3033 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3034 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicCPFNERVZF2OG _ _ _ _ _ factQG2CDBCX7LFW («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factDHRYCBHDMAUO : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact4YGMPN5ATPPN : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace
private theorem fact7LXRHMZCOINH : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  have _h3038 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogic4Y7JZ2XRXGXJ _ _ _ factDHRYCBHDMAUO fact4YGMPN5ATPPN (fun _ _ ↦ «conditional_rule.sober-hyperconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
private theorem fact2M2TYJ2TLBYJ : ¬(TopologyByExample.SoberSpace (spRJOHTWCFS67W)) :=
  have _h3040 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3041 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ fact7LXRHMZCOINH («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factMQQJQGSXM7SZ : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem factMT72Y3NPAEHH : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogicHSOW4744KAQM _ _ factMQQJQGSXM7SZ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem factJJK7LWLXE7VS : ¬(AlexandrovDiscrete (spRJOHTWCFS67W)) :=
  have _h3046 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3047 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ factMT72Y3NPAEHH («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact3MAVGWPPZRFB : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3051 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h3052 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogicCPFNERVZF2OG _ _ _ _ _ Shared01.factDJJC7HNAJK3W («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact33OEZFUQMNR6 : ¬(TopologyByExample.ScottTopologySpace (spRJOHTWCFS67W)) :=
  have _h3054 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3055 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicCU3OTMOKG6C2 _ _ _ _ _ fact3MAVGWPPZRFB («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact4JERVEAJ7M3G : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3059 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h3060 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factG3E7TPZFGOUG («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factMUZAFAQ6XMMS : ¬(TopologyByExample.BSpace (spRJOHTWCFS67W)) :=
  have _h3062 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3063 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogic6X4LPGK4BAIJ _ _ _ fact4JERVEAJ7M3G («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factKJLHMFEWMTTS : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3067 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h3068 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHRPMPFNH66K6 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factV2D2UZOTKBTJ : ¬(TopologyByExample.CSpace (spRJOHTWCFS67W)) :=
  have _h3070 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3071 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogic6X4LPGK4BAIJ _ _ _ factKJLHMFEWMTTS («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factACZOPDWTNSWU : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factHGT5FBXMDW36 Shared01.factCND4KYPTAOBY (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factD4NMHMUYSGI4 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factTDGKMHC6WAA6 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem factQQLCZ4RSPDLP : TopologyByExample.CoreCompactSpace (spRJOHTWCFS67W) :=
  propLogicNA4FZDH3CX7X _ _ _ factACZOPDWTNSWU factD4NMHMUYSGI4 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factZY3XQMYV2HN2 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact4HYUYKRYOMIH : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  have _h3081 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicT6Q6UI2ZKA6R _ _ _ factZY3XQMYV2HN2 fact4YGMPN5ATPPN (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
private theorem factUTKBFVOPNWTO : ¬(CompactSpace (spRJOHTWCFS67W)) :=
  have _h3083 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3084 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ fact4HYUYKRYOMIH («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factR3ZL772FB2PT : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact5Q54NLFXKPM6 Shared01.factEPQHCQ3DM2RX (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factTJG2GUBI4DTY : LocallyCompactSpace (spRJOHTWCFS67W) :=
  propLogicNA4FZDH3CX7X _ _ _ factR3ZL772FB2PT factTDGKMHC6WAA6 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factNQLAOSRBS7AS : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3092 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h3093 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAR7JHPYI433S («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factCT2G4S5TRAJE : ¬(PrespectralSpace (spRJOHTWCFS67W)) :=
  have _h3095 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3096 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogic6X4LPGK4BAIJ _ _ _ factNQLAOSRBS7AS («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factBKDN6V2A7HN7 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3100 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := conditionIBV2ZUCJYXES
  have _h3101 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogicFHVMBJQAZNBS _ _ _ _ _ Shared01.factYGHDKLSRM2JN («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factU7OWNJA755TG : ¬(TopologyByExample.CoherentSpace (spRJOHTWCFS67W)) :=
  have _h3103 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3104 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicKPOH44IQ3XXS _ _ _ _ _ factBKDN6V2A7HN7 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact5XWLBZEXZNQP : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4HYUYKRYOMIH (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem factM37HRZVVGF5D : ¬(TopologicalSpace.NoetherianSpace (spRJOHTWCFS67W)) :=
  have _h3109 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3110 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ fact5XWLBZEXZNQP («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factJEAT3WLFTY2K : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2ONNXVYZFURY _ _ factDHRYCBHDMAUO (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact7DWFCX5NRH5J : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factJEAT3WLFTY2K factMQQJQGSXM7SZ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem factJIRW43NI4NYC : ¬(ZeroDimensionalSpace (spRJOHTWCFS67W)) :=
  have _h3117 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3118 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ fact7DWFCX5NRH5J («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factXO5CAYTJ6XVO : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_anticompactSpace
private theorem factZO44RYX7I3C7 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factXO5CAYTJ6XVO (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Gao.Space)))
private theorem factDPF2I574AVUB : ¬(Finite (spRJOHTWCFS67W)) :=
  have _h3123 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3124 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFV2LFWBCLOWO _ _ _ factZO44RYX7I3C7 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factZOCXDQZXW5V5 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVL3BFY4FXS5J Shared01.factTD34L4AAJDME (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factIBYYREUTVF3D : Countable (spRJOHTWCFS67W) :=
  propLogicNA4FZDH3CX7X _ _ _ factZOCXDQZXW5V5 factIIQVS2ASX5UO (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factBW6A4LIVTXYR : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factW6NQE6TK2I6O Shared01.factCSPPUF2GSEPJ (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factUJWTWLAM7LID : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem factUX5TNKVTHWEX : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUJWTWLAM7LID (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem factC5L2FHSSWINS : FirstCountableTopology (spRJOHTWCFS67W) :=
  propLogicNA4FZDH3CX7X _ _ _ factBW6A4LIVTXYR factUX5TNKVTHWEX (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factWTAQBAAHOSHG : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.fact22EJ3PF2XNRA Shared01.factFTHIHYSTYWB5 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factP5AGPU52T4SW : SecondCountableTopology (spRJOHTWCFS67W) :=
  propLogicNA4FZDH3CX7X _ _ _ factWTAQBAAHOSHG factUJWTWLAM7LID (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factX4AEB5NPNWBF : ¬(BaireSpace (spRJOHTWCFS67W)) :=
  have _h3141 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition2VQBBEZPKSPE
  have _h3142 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicFREB3P35OKOU _ _ _ _ _ _ _ factTQXYHELEHD5T («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factNJC272P6MCNC : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factPKZAUWADGFPN Shared01.factBRMP42OEOMBU (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factL5VXL43DMRXK : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact3Z5OORNZPZDR : T0Space (spRJOHTWCFS67W) :=
  propLogicNA4FZDH3CX7X _ _ _ factNJC272P6MCNC factL5VXL43DMRXK (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem factYOGEUAENMTRT : ¬(TopologyByExample.TDSpace (spEVAFGBJNNMPK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factWXUV2XAADUNI («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factMTPV6QR5WUNE : ¬(T1Space (spEVAFGBJNNMPK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGZOWNUUMMNLT («conditional_rule.sum-t1» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factQPR4H7BRO3T2 : ¬(TopologyByExample.KCSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAXJBHG4YVC52 («conditional_rule.sum-kc-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact7Q2AATZXWV6T : ¬(T2Space (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFJR63YRR3QDS («conditional_rule.sum-t2» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factXMA3QN2KGAE2 : ¬(TopologyByExample.DSpace (spEVAFGBJNNMPK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQ5ROXYT5PU3T («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factJHIEBEONWFLB : ¬(TopologyByExample.WellFilteredSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRDLYFJWASDVR («conditional_rule.sum-well-filtered» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact5MT46ZJ72F25 : ¬(TopologyByExample.SoberSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPTMRBMHEAB2K («conditional_rule.sum-sober» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact6CKIJKSAE6GD : ¬(AlexandrovDiscrete (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF7U4TIN7NXS6 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factII326NO7G6BX : ¬(TopologyByExample.ScottTopologySpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factECOILH6G4XGO («conditional_rule.sum-scott» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact4HCG4T754INW : ¬(TopologyByExample.BSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factETMB6X3V2AFG («conditional_rule.sum-b-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factVUCDMB3WUMKM : ¬(TopologyByExample.CSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factU4DREDVSXQND («conditional_rule.sum-c-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factE6WHAMNQFE5I : TopologyByExample.CoreCompactSpace (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact3FOANPSXATPJ Shared01.factTVW4ARWIQNX4 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factW37LGDP7IGX4 : ¬(CompactSpace (spEVAFGBJNNMPK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factJG5EQTJJKNRO («conditional_rule.sum-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factJZDLFLISK5D4 : LocallyCompactSpace (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2AABFSJJFRNW Shared01.factNJH7ZYBPV7CA («conditional_rule.sum-locally-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factX7DQWHVIKCHT : ¬(PrespectralSpace (spEVAFGBJNNMPK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSNBCIK3IZC5E («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factW6OBQ42HPQMP : TopologyByExample.CoherentSpace (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factQG72QB7MS4RC Shared01.factBJ47GC5MPJOY («conditional_rule.sum-coherent» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factLBYKLLWQ5FAH : ¬(TopologicalSpace.NoetherianSpace (spEVAFGBJNNMPK)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factLHEFD56KZZUU («conditional_rule.sum-noetherian» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factDVMW7FAMAHOJ : ¬(ZeroDimensionalSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJSWYPT4YJMWV («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factJNFCCDD4M2ZY : ¬(Finite (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW4LJLIGK3HRW («conditional_rule.sum-finite» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factVWQNWF3UR5MR : Countable (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV2NU35KDEZDP Shared01.factS75TC3KILXIM («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact6SXT7ZTAOTLE : FirstCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factX375SMQZFGII Shared01.factW6NQE6TK2I6O («conditional_rule.sum-first-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem factTH4CLKBQVVJ2 : FirstCountableTopology (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact6SXT7ZTAOTLE Shared01.factJ476K57ZPHUB («conditional_rule.sum-first-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factKSHULDOBPAYX : SecondCountableTopology ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factF4JVKIFU4OZ4 Shared01.fact22EJ3PF2XNRA («conditional_rule.sum-second-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem factQI3KP3G3TN2H : SecondCountableTopology (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKSHULDOBPAYX Shared01.fact4P6RP6FBJUFD («conditional_rule.sum-second-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factLEPRLJU22COL : ¬(BaireSpace (spEVAFGBJNNMPK)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAAA7HVBEQ3IS («conditional_rule.sum-baire» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem fact2I2NOXFCBJLY : T0Space (spEVAFGBJNNMPK) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDJ6FB2TRIYZU Shared01.factPB6WJRHL67RS («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (CofiniteTopology ℕ)))
private theorem factHPHDXASSG3R4 : ¬(T1Space (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factPMBIVF27U6R5 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factWGIIO7L3ZMXG : ¬(TopologyByExample.KCSpace (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHQVI7WGFZYWZ («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factW4GRTFVDTHOA : ¬(T2Space (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOSLDCAF5COBG («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factRMYTVWXPKLTF : ¬(TopologyByExample.WellFilteredSpace (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKJTJZM4HQFQP («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact6H6OLKXBTT2M : ¬(TopologyByExample.SoberSpace (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factU57RRBSK7ZUF («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factX2OQ5ZNPZSBA : ¬(AlexandrovDiscrete (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6ETINWP42VVJ («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factHFKBQ32NHOKY : ¬(TopologyByExample.ScottTopologySpace (spTWZJQMB6A7FQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDJJC7HNAJK3W («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factWJQOV2UC5BUT : ¬(TopologyByExample.BSpace (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factG2PX42UGRBCY («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factX7TLYCILT65V : ¬(TopologyByExample.CSpace (spTWZJQMB6A7FQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHRPMPFNH66K6 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factZD7CKB64YP3A : ¬(TopologyByExample.CoherentSpace (spTWZJQMB6A7FQ)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYGHDKLSRM2JN («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factQWD3UF5NHYIS : ¬(TopologicalSpace.NoetherianSpace (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factRA2MSBOOY4CW («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factWVVWKDI5VC27 : ¬(ZeroDimensionalSpace (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAY6DLEZLO7JR («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem factEA3MMEKVCHRJ : ¬(Finite (spTWZJQMB6A7FQ)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGNVXN7M4R7Q5 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact7FVULJ72FX2P : TopologyByExample.DSpace (spTS4VQDBD3BIN) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.factZ5MV2R4JLVMP (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (spTS4VQDBD3BIN)))
private theorem factEV6NP5VBNHY6 : ¬(TopologyByExample.TDSpace (spGGVZERVWNL2M)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW2VRGC75466I («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factFMMV6H6EL7GJ : ¬(T1Space (spGGVZERVWNL2M)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCCAUZCWS5VKO («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factHVARB2O5APLJ : ¬(TopologyByExample.KCSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCPL7DKUHSWBT («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factBHJVFGUS6BSP : ¬(T2Space (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMSKKJ34WFE5R («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact6BLG3YOP2BSE : ¬(TopologyByExample.DSpace (spGGVZERVWNL2M)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact6RG4O6A5LE7P («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact2QMECKLMUQU5 : ¬(TopologyByExample.WellFilteredSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTLK34LQL37HB («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factNOGZ37OY2FNG : ¬(TopologyByExample.SoberSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3443OLXCFLVN («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factPMF2D2RQMU5R : ¬(AlexandrovDiscrete (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2VV3WBITTURF («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factFRMTSRZDG3DK : ¬(TopologyByExample.ScottTopologySpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNYSZABJMFZBX («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factA7SPWKAZTW6R : ¬(TopologyByExample.BSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNXIXAW7L3GDT («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factK4YY62R5DMNS : ¬(TopologyByExample.CSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCUUTJCTXW5GQ («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factDBDABQT6MGBM : TopologyByExample.CoreCompactSpace (spGGVZERVWNL2M) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRJ64UEZJB7Q2 Shared01.factYCW6QNJZUAZ6 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factOWQRPP4SVVVQ : CompactSpace (spGGVZERVWNL2M) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factE65L4COLHXNI Shared01.factGCNQRPCRJLRD («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factRFZE62GPZEGM : ¬(LocallyCompactSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYW3AD7J5UI4U («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factFQKES6XRSFP6 : ¬(PrespectralSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTWBHECYNZJKR («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factT7GAZYLBCJXB : ¬(TopologyByExample.CoherentSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSH7XNF6QUKFF («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factQ3KXZN3YNUPT : ¬(TopologicalSpace.NoetherianSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZBNN7XDM2SF6 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact56JEAGFIYL7D : ¬(ZeroDimensionalSpace (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact36NSD6LUJZCK («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact6P7I4OTWKQJ2 : ¬(Finite (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factL6TDZFK4YAIJ («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact5H3FB45CVTY3 : Countable (spGGVZERVWNL2M) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factH2IMYZKO532H Shared01.factMLHI6ZJZVTBB («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factJV6IB7M4KNT6 : ¬(FirstCountableTopology (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMIMM543C2ZXN («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factZX36ITPZ7JCS : ¬(SecondCountableTopology (spGGVZERVWNL2M)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTQFDTVQRBLNH («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact65DGH4IW7XDD : BaireSpace (spGGVZERVWNL2M) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLJFQVXYY66FH Shared01.factD3M7KP7KBTFA («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem fact64ABYSA2NRJE : T0Space (spGGVZERVWNL2M) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factITJVEVZHMJBJ Shared01.factLNVISLRGUV2C («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ (spTWZJQMB6A7FQ))) (Y := (spTS4VQDBD3BIN)))
private theorem factJL4RZCYJMOZV : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3279 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h3280 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXV75FOY7FAAF («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factNI5EDMVN4OU5 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogicAHF5TYLWUN4T _ _ _ factJL4RZCYJMOZV («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact5RTNVDDU2WYP : ¬(TopologyByExample.TDSpace (spAJOQ4AOHCH2K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factNI5EDMVN4OU5 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem fact5X4JB43CD7YF : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3287 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h3288 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3VGQS6NSOOOL («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factSQVOD7NGVT5T : ¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogicAHF5TYLWUN4T _ _ _ fact5X4JB43CD7YF («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact6SOEFJSRYVSW : ¬(T1Space (spAJOQ4AOHCH2K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factSQVOD7NGVT5T («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factAPSXT7PTGZU7 : ¬(TopologyByExample.KCSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factP33OSG3ZZV7O («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factZQHJFAPNBMS4 : ¬(T2Space (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factY5H3ARUUFUCB («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factWU2KYQZOHOU5 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factR3VZA34DUXVI Shared01.factZBCN2FOLQC7Q (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factBK4VYSMJ57TQ : TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factWZ7QOCQUHAFU factWU2KYQZOHOU5 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem factHAC5TD3WIKWZ : TopologyByExample.DSpace (spAJOQ4AOHCH2K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBK4VYSMJ57TQ Shared01.factH25Q6Q26W4KE («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factJXH77E33TSCM : ¬(TopologyByExample.WellFilteredSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOMS5LBJAC4AD («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem fact7CYCVPGCXWNF : ¬(TopologyByExample.SoberSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5CVETYIERHCU («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factKDEOGNJUR5C6 : ¬(AlexandrovDiscrete (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factI7EWKF22L4AY («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factOPANGKFNSCKB : ¬(TopologyByExample.ScottTopologySpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6KM3ITW6CWP5 («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factMUN3I5BNQ2FK : ¬(TopologyByExample.BSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTLAXEN7OIGYK («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factXUIPTNI4QXV4 : ¬(TopologyByExample.CSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFJOQ32S5TP24 («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem fact4DZHLKJOGSZX : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factTVW4ARWIQNX4 Shared01.factKB2NIGSH2ORA (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factTG47GDN2YOBF : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factU4MHEB7KXSNH fact4DZHLKJOGSZX («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem factA5Q6B674KCMC : TopologyByExample.CoreCompactSpace (spAJOQ4AOHCH2K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factTG47GDN2YOBF Shared01.factICZWEKOJCG3K («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem fact3UHVAPCKOGSQ : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factVBONXKV6KFI6 Shared01.factFWWFP6NJHDSG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factRUOH7ETMSI37 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factUF4TNMEGZRYT fact3UHVAPCKOGSQ («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem factN5TQMADNAR2O : CompactSpace (spAJOQ4AOHCH2K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRUOH7ETMSI37 Shared01.factMJDPF4EHNRZE («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factEKWD6STYYYOE : ¬(LocallyCompactSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHHEU3SVGFQ5O («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factNU2URTRC3TDG : ¬(PrespectralSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact663XGMPR6GN6 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factBVQTMV6BWAMM : ¬(TopologyByExample.CoherentSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDA46S3PNU7EK («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factBZVPETMI5VIL : ¬(TopologicalSpace.NoetherianSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRWKSDDU3W7JJ («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factVZXWYFKY2MD4 : ¬(ZeroDimensionalSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factV3DT5NS33RWO («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factFWXPOIMLJ6IC : ¬(Finite (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factP6ZHEUKUQ5ZF («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factWQ7LZE2OM5TQ : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3341 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  have _h3342 : Nonempty TopologyByExample.SpecRealSpace := conditionKQUCQARY2LQ3
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5MCYWBU4YPBZ («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factCDYMKNRIHYAS : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogicAHF5TYLWUN4T _ _ _ factWQ7LZE2OM5TQ («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem factKUFBYTGURQPC : ¬(Countable (spAJOQ4AOHCH2K)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factCDYMKNRIHYAS («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem fact7B4EX7FOSCL3 : ¬(FirstCountableTopology (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVVCAR6VBY4LI («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factHBK6V36UXOPN : ¬(SecondCountableTopology (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOL5NZO2IJWHW («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factIIHN6ALM3CCW : ¬(BaireSpace (spAJOQ4AOHCH2K)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUYGVHZMSINYN («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factAK2S4DLDTN5D : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factPB6WJRHL67RS Shared01.factQY6YSGLNMH5W (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factP63GF4DBT365 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factEMXRLOSQQDSA factAK2S4DLDTN5D («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem factGCYWSY4RSTKI : T0Space (spAJOQ4AOHCH2K) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP63GF4DBT365 Shared01.factIPW3SVMLMY6Q («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) (Y := (spGLOMGXH5DCHB)))
private theorem factPNUYQVFCHDXX : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factPPSGR2EYMSFM («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factI5AG65I53MJT : ¬(TopologyByExample.TDSpace (sp2TFR4CFUMCEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPNUYQVFCHDXX («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factIK53I2LSVO37 : ¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.fact27CHLT7KYGRI («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factYNVGZXMQPVQW : ¬(T1Space (sp2TFR4CFUMCEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factIK53I2LSVO37 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factSTK4Y53O7VRC : ¬(TopologyByExample.KCSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCPL7DKUHSWBT («conditional_rule.sum-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factTOET3YO6JPTN : ¬(T2Space (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMSKKJ34WFE5R («conditional_rule.sum-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem fact2LTPXFZIQ4UC : TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factWZ7QOCQUHAFU Shared01.factTNWT25FXVSHS («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factLHQLYJQ7H4JI : TopologyByExample.DSpace (sp2TFR4CFUMCEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact2LTPXFZIQ4UC fact7FVULJ72FX2P («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factT4QJL3HWDNRI : ¬(TopologyByExample.WellFilteredSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTLK34LQL37HB («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem fact6OBX5DHZTCVJ : ¬(TopologyByExample.SoberSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3443OLXCFLVN («conditional_rule.sum-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factRMJ7HN7HJ73S : ¬(AlexandrovDiscrete (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact2VV3WBITTURF («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factAAW3DKH4OPGB : ¬(TopologyByExample.ScottTopologySpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNYSZABJMFZBX («conditional_rule.sum-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factYBXKFDF7CWGW : ¬(TopologyByExample.BSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNXIXAW7L3GDT («conditional_rule.sum-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factGVSW7QJPRVZP : ¬(TopologyByExample.CSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCUUTJCTXW5GQ («conditional_rule.sum-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factY7WZX3QO65CW : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factU4MHEB7KXSNH Shared01.factGIGCTK37N6MY («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factNHYVKS42QZGS : TopologyByExample.CoreCompactSpace (sp2TFR4CFUMCEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factY7WZX3QO65CW Shared01.factYCW6QNJZUAZ6 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factFK4D5LIV2BAI : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared01.factLMWUQUC5OOCE Shared01.factFWWFP6NJHDSG (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem factIAIODGXKJQCY : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factUF4TNMEGZRYT factFK4D5LIV2BAI («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factJD4DI2T2URTF : CompactSpace (sp2TFR4CFUMCEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factIAIODGXKJQCY Shared01.factGCNQRPCRJLRD («conditional_rule.sum-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factP7J5Q2ZVWI5M : ¬(LocallyCompactSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYW3AD7J5UI4U («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factULLOFSUAXPNY : ¬(PrespectralSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTWBHECYNZJKR («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factYUU5V7RVP5GW : ¬(TopologyByExample.CoherentSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factSH7XNF6QUKFF («conditional_rule.sum-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factNBFWXASSNAVJ : ¬(TopologicalSpace.NoetherianSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factZBNN7XDM2SF6 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factHCHRBFYZXIV6 : ¬(ZeroDimensionalSpace (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact36NSD6LUJZCK («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factT3IDZLTBMRHE : ¬(Finite (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factL6TDZFK4YAIJ («conditional_rule.sum-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factZSQC5YLQPNGE : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogicAHF5TYLWUN4T _ _ _ Shared01.factXI4EORE5LX27 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factLMU4VJAUOU2K : ¬(Countable (sp2TFR4CFUMCEF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZSQC5YLQPNGE («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factBCHA3DNKQWZU : ¬(FirstCountableTopology (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMIMM543C2ZXN («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factVM4CCJ44MXWM : ¬(SecondCountableTopology (sp2TFR4CFUMCEF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTQFDTVQRBLNH («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factBHDDKCBUOY53 : BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factTYLQSJ5SQG5N Shared01.factXJQUJNCDNPTG («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factN3E25OYMH4HV : BaireSpace (sp2TFR4CFUMCEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factBHDDKCBUOY53 Shared01.factD3M7KP7KBTFA («conditional_rule.sum-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem fact66H4GO7LNWSJ : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogicKINAS5AIREAH _ _ _ Shared01.factEMXRLOSQQDSA Shared01.factHQMSKPON3NOV («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem factQWZ3UHPRJM2T : T0Space (sp2TFR4CFUMCEF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact66H4GO7LNWSJ Shared01.factLNVISLRGUV2C («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) (Y := (spTS4VQDBD3BIN)))
private theorem factX6PQMM5UYN6V : ¬(TopologyByExample.TDSpace (spTV2L2VEYQCGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOKJUHPZIUWTR («conditional_rule.sum-t-d» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factV2UYZRAPIZHV : ¬(T1Space (spTV2L2VEYQCGW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQD4DD52PRMTR («conditional_rule.sum-t1» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factIVJQGZZOYCBO : ¬(TopologyByExample.KCSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCPL7DKUHSWBT («conditional_rule.sum-kc-space» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact4DZTAUYMPMEQ : ¬(T2Space (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMSKKJ34WFE5R («conditional_rule.sum-t2» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factP5JDLW3D35S4 : TopologyByExample.DSpace (spTV2L2VEYQCGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact7FVULJ72FX2P Shared01.factDSW6MX5D65NM («conditional_rule.sum-d-space» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factTA2RGDYNPLLR : ¬(TopologyByExample.WellFilteredSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTLK34LQL37HB («conditional_rule.sum-well-filtered» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact2VONCLQY7YBN : ¬(TopologyByExample.SoberSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact3443OLXCFLVN («conditional_rule.sum-sober» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factIMP5I3YOZT4G : ¬(AlexandrovDiscrete (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact2VV3WBITTURF («conditional_rule.sum-alexandrov» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factQLDGHLK2PAAD : ¬(TopologyByExample.ScottTopologySpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNYSZABJMFZBX («conditional_rule.sum-scott» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factPMDIAJF55NRO : ¬(TopologyByExample.BSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNXIXAW7L3GDT («conditional_rule.sum-b-space» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factQCOTQE4SC56X : ¬(TopologyByExample.CSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCUUTJCTXW5GQ («conditional_rule.sum-c-space» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact5AEWLRVFQNLA : TopologyByExample.CoreCompactSpace (spTV2L2VEYQCGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYCW6QNJZUAZ6 Shared01.factFX44AZGZRC3D («conditional_rule.sum-core-compact» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factLWEKX4CMLI7J : CompactSpace (spTV2L2VEYQCGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGCNQRPCRJLRD Shared01.factAAAFGIPYQYHS («conditional_rule.sum-compact» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factDZY2GNS2EIX7 : ¬(LocallyCompactSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYW3AD7J5UI4U («conditional_rule.sum-locally-compact» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factX2RBTYKZUWGV : ¬(PrespectralSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTWBHECYNZJKR («conditional_rule.sum-compact-open-basis» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factHCMCSMKIDPBM : ¬(TopologyByExample.CoherentSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factSH7XNF6QUKFF («conditional_rule.sum-coherent» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factO3N5EI2SOISN : ¬(TopologicalSpace.NoetherianSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factZBNN7XDM2SF6 («conditional_rule.sum-noetherian» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factW5WQGYWFDCEK : ¬(ZeroDimensionalSpace (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact36NSD6LUJZCK («conditional_rule.sum-zero-dimensional» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factVZVCZQXJSRP5 : ¬(Finite (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factL6TDZFK4YAIJ («conditional_rule.sum-finite» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factMIZMQN62IEOS : Countable (spTV2L2VEYQCGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factMLHI6ZJZVTBB Shared01.factXE5CXQ56HP4I («conditional_rule.sum-countable» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factFFOVWLYDAGDJ : ¬(FirstCountableTopology (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factMIMM543C2ZXN («conditional_rule.sum-first-countable» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factFKKWSCXXMBPX : ¬(SecondCountableTopology (spTV2L2VEYQCGW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTQFDTVQRBLNH («conditional_rule.sum-second-countable» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factZXLBS6X6I4A3 : BaireSpace (spTV2L2VEYQCGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factD3M7KP7KBTFA Shared01.factURCCWVJ5CPHC («conditional_rule.sum-baire» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factTBPZK5FMDGE6 : T0Space (spTV2L2VEYQCGW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factLNVISLRGUV2C Shared01.fact3LZTLRILLSOZ («conditional_rule.sum-t0» (X := (spTS4VQDBD3BIN)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact5QDSW3PFIQAZ : TopologyByExample.TDSpace (spMNSHJUIYX7XW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factO2PEUE2XXOKI Shared01.factLT73WG5DN6AO («conditional_rule.sum-t-d» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factYVXPUUGDX73M : ¬(T1Space (spMNSHJUIYX7XW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factGZRMU43AAILG («conditional_rule.sum-t1» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factUMVSGRYVV7OM : ¬(TopologyByExample.KCSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factP33OSG3ZZV7O («conditional_rule.sum-kc-space» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factOIID22VB64OZ : ¬(T2Space (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factY5H3ARUUFUCB («conditional_rule.sum-t2» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factEGMK7TCX6M42 : ¬(TopologyByExample.DSpace (spMNSHJUIYX7XW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNJ7DVKQLPAEK («conditional_rule.sum-d-space» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factMA54BZENCCJ7 : ¬(TopologyByExample.WellFilteredSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOMS5LBJAC4AD («conditional_rule.sum-well-filtered» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem fact5ZNZ4ZWHTCHV : ¬(TopologyByExample.SoberSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5CVETYIERHCU («conditional_rule.sum-sober» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factM2JYLXWIULQ3 : ¬(AlexandrovDiscrete (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factI7EWKF22L4AY («conditional_rule.sum-alexandrov» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factD4CDOWEHADWU : ¬(TopologyByExample.ScottTopologySpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6KM3ITW6CWP5 («conditional_rule.sum-scott» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factLU5JVYKUAR7J : ¬(TopologyByExample.BSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factTLAXEN7OIGYK («conditional_rule.sum-b-space» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factXKSXZEWOZ36M : ¬(TopologyByExample.CSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFJOQ32S5TP24 («conditional_rule.sum-c-space» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factOOB55D3BLEIC : TopologyByExample.CoreCompactSpace (spMNSHJUIYX7XW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factAR2BTLOP5MPQ Shared01.factICZWEKOJCG3K («conditional_rule.sum-core-compact» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factZYHEMHHYBHL5 : CompactSpace (spMNSHJUIYX7XW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSE34UZTDZTP6 Shared01.factMJDPF4EHNRZE («conditional_rule.sum-compact» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem fact7FFMQ5FIF3SB : ¬(LocallyCompactSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factHHEU3SVGFQ5O («conditional_rule.sum-locally-compact» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factDQ2DJ77LU3B4 : ¬(PrespectralSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact663XGMPR6GN6 («conditional_rule.sum-compact-open-basis» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factMMKIVSO72EQ5 : ¬(TopologyByExample.CoherentSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factDA46S3PNU7EK («conditional_rule.sum-coherent» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factGPE7WTFP2LY4 : ¬(TopologicalSpace.NoetherianSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factRWKSDDU3W7JJ («conditional_rule.sum-noetherian» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factSKMQELE2TAY2 : ¬(ZeroDimensionalSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factV3DT5NS33RWO («conditional_rule.sum-zero-dimensional» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factRCKGC6TWF76U : ¬(Finite (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factP6ZHEUKUQ5ZF («conditional_rule.sum-finite» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factAAGSNIG6V2QS : ¬(Countable (spMNSHJUIYX7XW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTSR6SR3YWGUG («conditional_rule.sum-countable» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factKQT4YY3E5JUO : ¬(FirstCountableTopology (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVVCAR6VBY4LI («conditional_rule.sum-first-countable» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factA4J72NVSZ5SW : ¬(SecondCountableTopology (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOL5NZO2IJWHW («conditional_rule.sum-second-countable» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factD3EWDDDMQA42 : ¬(BaireSpace (spMNSHJUIYX7XW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factUYGVHZMSINYN («conditional_rule.sum-baire» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem factODADFT54YYV6 : T0Space (spMNSHJUIYX7XW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZZBRQ5ZNZNEH Shared01.factIPW3SVMLMY6Q («conditional_rule.sum-t0» (X := (spG2PCOVZ2BIZ3)) (Y := (spGLOMGXH5DCHB)))
private theorem fact72JYBYGBVFGS : ¬(TopologyByExample.TDSpace (spZ3UXDZ5KXDSW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPOYFER47BDTU («conditional_rule.sum-t-d» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factERX7HJMG4GPN : ¬(T1Space (spZ3UXDZ5KXDSW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factASEV47JAYMFY («conditional_rule.sum-t1» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact4QVYV3C3RBPN : ¬(TopologyByExample.KCSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW4SRA3722JEN («conditional_rule.sum-kc-space» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factKKBTXWTHOY3L : ¬(T2Space (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBXLUMLC6AHH4 («conditional_rule.sum-t2» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factTXI4PP3LPQH2 : ¬(TopologyByExample.DSpace (spZ3UXDZ5KXDSW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factX7N3T2O2MKIW («conditional_rule.sum-d-space» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factA4UKZ32YU4AZ : ¬(TopologyByExample.WellFilteredSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNKULD2CPBCQQ («conditional_rule.sum-well-filtered» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact33OJODCAI5HU : ¬(TopologyByExample.SoberSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factI6J5Z2VGHQDE («conditional_rule.sum-sober» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factMUHM73J3IUS3 : ¬(AlexandrovDiscrete TopologyByExample.CodedCylinderSpace.Point) :=
  propLogicHSOW4744KAQM _ _ Shared01.factFXR6AJAFEWC4 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factTCFQ2SR63HDG : ¬(AlexandrovDiscrete (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factMUHM73J3IUS3 («conditional_rule.sum-alexandrov» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factZGVULD54LKRJ : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogicSIMARXJ2U5FZ _ _ _ _ Shared01.factGOPH6KQXFSIH Shared01.factSO4FADUG6SNM Shared01.factFXR6AJAFEWC4 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factXHBR5BT56QGV : ¬(TopologyByExample.ScottTopologySpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZGVULD54LKRJ («conditional_rule.sum-scott» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factBULVOZXFX72L : ¬(TopologyByExample.CSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogicHSOW4744KAQM _ _ Shared01.factFXR6AJAFEWC4 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factPANXYUD6A5BA : ¬(TopologyByExample.BSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogicHSOW4744KAQM _ _ factBULVOZXFX72L (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact67WNMJZTKSFO : ¬(TopologyByExample.BSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factPANXYUD6A5BA («conditional_rule.sum-b-space» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact4NXAXJKCW3XJ : ¬(TopologyByExample.CSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factBULVOZXFX72L («conditional_rule.sum-c-space» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact6R2Z54I6L5V2 : TopologyByExample.CoreCompactSpace (spZ3UXDZ5KXDSW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factQQLCZ4RSPDLP Shared01.factS52AO7KYPRMD («conditional_rule.sum-core-compact» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factQ7QG35N6OF4Q : ¬(CompactSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVGD2RI5C5MPG («conditional_rule.sum-compact» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact3MON2YJESNQE : ¬(LocallyCompactSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFXR6AJAFEWC4 («conditional_rule.sum-locally-compact» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factKDMKNOAPJ6SY : ¬(PrespectralSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factY4K2SWTQXZVJ («conditional_rule.sum-compact-open-basis» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factW7UEGR4LPI5C : ¬(TopologyByExample.CoherentSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factS2X75XZ2X4A7 («conditional_rule.sum-coherent» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factJS6WQR4V2ZT3 : ¬(TopologicalSpace.NoetherianSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCN6OAAMQ2SL6 («conditional_rule.sum-noetherian» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factLF2HANZ5YUMY : ¬(ZeroDimensionalSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOCVMQQQ7CZBW («conditional_rule.sum-zero-dimensional» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factH2SI6MABRLRV : ¬(Finite (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOKUEPLKAFDML («conditional_rule.sum-finite» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact3JQZTASTZWAD : Countable (spZ3UXDZ5KXDSW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factIBYYREUTVF3D Shared01.factGOPH6KQXFSIH («conditional_rule.sum-countable» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factOF5KSFQBBGOD : FirstCountableTopology (spZ3UXDZ5KXDSW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factC5L2FHSSWINS Shared01.factSO4FADUG6SNM («conditional_rule.sum-first-countable» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factK5D5CVUV3NFU : SecondCountableTopology (spZ3UXDZ5KXDSW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factP5AGPU52T4SW Shared01.factJXNGN4Y3JXWC («conditional_rule.sum-second-countable» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factIAHFJCOORDEG : ¬(BaireSpace (spZ3UXDZ5KXDSW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RDWJGHVWR2S («conditional_rule.sum-baire» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact3XWD5TAXOQXQ : T0Space (spZ3UXDZ5KXDSW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ fact3Z5OORNZPZDR Shared01.fact2P5E7TN3LT43 («conditional_rule.sum-t0» (X := (spRJOHTWCFS67W)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factTLYFWGPH2IY3 : ¬(TopologyByExample.TDSpace (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factOKJUHPZIUWTR («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factKIMDEWX4SDNF : ¬(T1Space (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factQD4DD52PRMTR («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factE2YNMQS3VIG3 : ¬(TopologyByExample.KCSpace (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factAVLKAHSJ3CPE («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factRKCVXHKLZBBK : ¬(T2Space (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factXITP4BSNYBRS («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factDPLIBAT2B7Z2 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factDTUACALUC2AU («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact4QKOELXNEC6Y : TopologyByExample.DSpace (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ factDPLIBAT2B7Z2 Shared01.factDSW6MX5D65NM («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factPVYJ7KHSNG5G : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factNKULD2CPBCQQ («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factNG7BNNGTQV74 : ¬(TopologyByExample.WellFilteredSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPVYJ7KHSNG5G («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factKGX7PMHSH2UO : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factI6J5Z2VGHQDE («conditional_rule.open-extension-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factOF2JMWDUH7QI : ¬(TopologyByExample.SoberSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factKGX7PMHSH2UO («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factPXUP4K4GCLQX : ¬(AlexandrovDiscrete (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact5UM4TTQW5FL6 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factIOIPWBLP67EE : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ factZGVULD54LKRJ («conditional_rule.open-extension-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact7JOE4A7CRQMH : ¬(TopologyByExample.ScottTopologySpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factIOIPWBLP67EE («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factQH7HY2ZVMCLC : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ factPANXYUD6A5BA («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factXZAH3HRKZRUB : ¬(TopologyByExample.BSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factQH7HY2ZVMCLC («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact32RLUNUJ5OKF : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ factBULVOZXFX72L («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factHC4VNN6YYLJ6 : ¬(TopologyByExample.CSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact32RLUNUJ5OKF («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factTPMGYEVGTEHJ : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factS52AO7KYPRMD («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factEHUJU3YLQOJB : TopologyByExample.CoreCompactSpace (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ factTPMGYEVGTEHJ Shared01.factFX44AZGZRC3D («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factDMEJFSN3EQ4E : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factHIJZNEAIQ3JY : CompactSpace (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ factDMEJFSN3EQ4E Shared01.factAAAFGIPYQYHS («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factR5VKOFIHLBCS : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factFXR6AJAFEWC4 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factJOOVO2UOBOUX : ¬(LocallyCompactSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factR5VKOFIHLBCS («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factGBAGOZQPGMVT : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factY4K2SWTQXZVJ («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact3SRL6XP33G5N : ¬(PrespectralSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factGBAGOZQPGMVT («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact5I2UUVRCIKFX : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factS2X75XZ2X4A7 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact4RXYKMRKY6JD : ¬(TopologyByExample.CoherentSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact5I2UUVRCIKFX («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factP5UB2K7GOUL5 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.factCN6OAAMQ2SL6 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factZKUQOHTQX7ZI : ¬(TopologicalSpace.NoetherianSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factP5UB2K7GOUL5 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factZDMOVLLMWGZL : ¬(ZeroDimensionalSpace (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact7QQHVJKBGLVD («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factAV3OYTDP6MAL : ¬(Finite (spW2IOBYS6OX5A)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factPY63BF6HWITM («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factA3JZKZYGSQ4V : Countable (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factGOPH6KQXFSIH («conditional_rule.open-extension-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factK757FFK3BNVK : Countable (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ factA3JZKZYGSQ4V Shared01.factXE5CXQ56HP4I («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factMZEHRAGAGBEL : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factSO4FADUG6SNM («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factCKXBEKXUJWYS : FirstCountableTopology (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ factMZEHRAGAGBEL Shared01.factXV6B2QFI6RBE («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact65PAGJLPORIN : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.factJXNGN4Y3JXWC («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factU64SCJAOEUJ7 : SecondCountableTopology (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ fact65PAGJLPORIN Shared01.fact46I3YX5YSTQR («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factWRU4UX6NCFDY : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogicNKU4AAMQSKQG _ _ Shared01.fact5RDWJGHVWR2S («conditional_rule.open-extension-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factBSVVAUX35TRC : ¬(BaireSpace (spW2IOBYS6OX5A)) :=
  propLogic6LDRQV7FJAA5 _ _ _ factWRU4UX6NCFDY («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factT6V3OIQXVUCI : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic4PMWLDHUWOJX _ _ Shared01.fact2P5E7TN3LT43 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factCIRQASHO224O : T0Space (spW2IOBYS6OX5A) :=
  propLogicWZFWVUAVDWQS _ _ _ factT6V3OIQXVUCI Shared01.fact3LZTLRILLSOZ («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem factRHY7UX4EDB7L : TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogicOVQ5B3QYRHE2 _ _ Shared01.fact6POUPAZEOTEC (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factTTMW7QDDPOLF : TopologyByExample.TDSpace (spETI7HQCRGECW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2KNALAI5Y3OJ factRHY7UX4EDB7L («conditional_rule.sum-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factBH7GH5NCYRJU : ¬(T1Space (spETI7HQCRGECW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYO3LJZZJ75KH («conditional_rule.sum-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact7C6PDDO4E2Q4 : ¬(TopologyByExample.KCSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factW4SRA3722JEN («conditional_rule.sum-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factRUMCWV33EAKA : ¬(T2Space (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factBXLUMLC6AHH4 («conditional_rule.sum-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factPV7HHBSPRUSV : ¬(TopologyByExample.DSpace (spETI7HQCRGECW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAD26Q4MMS4ON («conditional_rule.sum-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factQB5LTDMP5H4K : ¬(TopologyByExample.WellFilteredSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factNKULD2CPBCQQ («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factFWK3UBHWVXBE : ¬(TopologyByExample.SoberSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factI6J5Z2VGHQDE («conditional_rule.sum-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factES7MPSFXKZQ2 : ¬(AlexandrovDiscrete (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factMUHM73J3IUS3 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factJQKWD4AGDJA5 : ¬(TopologyByExample.ScottTopologySpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factZGVULD54LKRJ («conditional_rule.sum-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factDM3EPC7F6EUW : ¬(TopologyByExample.BSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factPANXYUD6A5BA («conditional_rule.sum-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factDHU7YG3TLCKJ : ¬(TopologyByExample.CSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ factBULVOZXFX72L («conditional_rule.sum-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factT3KGVEMB7EZD : TopologyByExample.CoreCompactSpace (spETI7HQCRGECW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factNGPKQGDWWWWH Shared01.factS52AO7KYPRMD («conditional_rule.sum-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factQT7SINWDWJIG : ¬(CompactSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVGD2RI5C5MPG («conditional_rule.sum-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factZ2KG43IVJS3T : ¬(LocallyCompactSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFXR6AJAFEWC4 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact5EPI7H6QCR5E : ¬(PrespectralSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factY4K2SWTQXZVJ («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factKDJI22LQWW3B : ¬(TopologyByExample.CoherentSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factS2X75XZ2X4A7 («conditional_rule.sum-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact5WEWXYAK6CKN : ¬(TopologicalSpace.NoetherianSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factCN6OAAMQ2SL6 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factDTYLTLWIDLLR : ¬(ZeroDimensionalSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOCVMQQQ7CZBW («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factXTJRNX4XAPED : ¬(Finite (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factOKUEPLKAFDML («conditional_rule.sum-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factATJUKW5DOLZG : ¬(Countable (spETI7HQCRGECW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factHMMYEHJDXRE3 («conditional_rule.sum-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factZG6I6E6PG2AC : FirstCountableTopology (spETI7HQCRGECW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factITOJMIS4XSCC Shared01.factSO4FADUG6SNM («conditional_rule.sum-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factG37HO5Y5NLBZ : ¬(SecondCountableTopology (spETI7HQCRGECW)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factYCV3HTMIVQX7 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factVJKCB4FF7FRT : ¬(BaireSpace (spETI7HQCRGECW)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact5RDWJGHVWR2S («conditional_rule.sum-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factRG7XUNMBMQBV : T0Space (spETI7HQCRGECW) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVXCJ75J2IOII Shared01.fact2P5E7TN3LT43 («conditional_rule.sum-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem factPKHFZHCPOC7C : TopologyByExample.TDSpace (sp3SOAEX325AQV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factRHY7UX4EDB7L Shared01.factLHEQIMVJ6WC5 («conditional_rule.sum-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factNJHKT3TWWT5V : ¬(T1Space (sp3SOAEX325AQV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factEEKDNIVHPYVJ («conditional_rule.sum-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factVXXRZ2346CXV : ¬(TopologyByExample.KCSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factW4SRA3722JEN («conditional_rule.sum-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factOBOG4TRZGGB3 : ¬(T2Space (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factBXLUMLC6AHH4 («conditional_rule.sum-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factNGRG7XTSV4OY : ¬(TopologyByExample.DSpace (sp3SOAEX325AQV)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAIOI5P4YWEAC («conditional_rule.sum-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factAL7IBNHZNOPD : ¬(TopologyByExample.WellFilteredSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factNKULD2CPBCQQ («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factBGMRXXKWTPMY : ¬(TopologyByExample.SoberSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factI6J5Z2VGHQDE («conditional_rule.sum-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factAGUML3VK3BG7 : ¬(AlexandrovDiscrete (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMUHM73J3IUS3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact4KWD2FE6YT22 : ¬(TopologyByExample.ScottTopologySpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZGVULD54LKRJ («conditional_rule.sum-scott» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factLG5XGWCD6ODD : ¬(TopologyByExample.BSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factPANXYUD6A5BA («conditional_rule.sum-b-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact4BLTV5BSYJXJ : ¬(TopologyByExample.CSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factBULVOZXFX72L («conditional_rule.sum-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factCACLKPDZ56K4 : TopologyByExample.CoreCompactSpace (sp3SOAEX325AQV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factS52AO7KYPRMD Shared01.factKT6GV5TMA3MQ («conditional_rule.sum-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factLASIZ7WLBZGO : ¬(CompactSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factVGD2RI5C5MPG («conditional_rule.sum-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factTGG7CAVSKH5B : ¬(LocallyCompactSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factFXR6AJAFEWC4 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factXMICQM3WN7QN : ¬(PrespectralSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factY4K2SWTQXZVJ («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factX4B62YVZXGGW : ¬(TopologyByExample.CoherentSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factS2X75XZ2X4A7 («conditional_rule.sum-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factY5XSREDJTECP : ¬(TopologicalSpace.NoetherianSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCN6OAAMQ2SL6 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factUOSLHB2VNGLE : ¬(ZeroDimensionalSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOCVMQQQ7CZBW («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factZGYIRG3YUIZJ : ¬(Finite (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factOKUEPLKAFDML («conditional_rule.sum-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factAMFYPGM4IP5U : Countable (sp3SOAEX325AQV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factGOPH6KQXFSIH Shared01.factOTF7NLU7NVZM («conditional_rule.sum-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factOMAIZIAEJ3ZE : FirstCountableTopology (sp3SOAEX325AQV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factSO4FADUG6SNM Shared01.factBDTKBEUNK3GM («conditional_rule.sum-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factB4W4VILNSP5A : SecondCountableTopology (sp3SOAEX325AQV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJXNGN4Y3JXWC Shared01.factJZTJH4YOFNGY («conditional_rule.sum-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factWPQEL2NINML3 : ¬(BaireSpace (sp3SOAEX325AQV)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.fact5RDWJGHVWR2S («conditional_rule.sum-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factQYSXCYR76WPO : T0Space (sp3SOAEX325AQV) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact2P5E7TN3LT43 Shared01.factEQDQLJCEMTLY («conditional_rule.sum-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem factRTMSHBCFYR2K : ¬(TopologyByExample.TDSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factI2B5UCXSD645 («conditional_rule.sum-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factUKXDO75VOK4I : ¬(T1Space (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factSTHM4VNLMP3B («conditional_rule.sum-t1» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factDVSZ4KRHVWMT : ¬(TopologyByExample.KCSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factD4747XNE2U6B («conditional_rule.sum-kc-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact56HLKGHDWGUK : ¬(T2Space (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factMA4BXDQIS5SZ («conditional_rule.sum-t2» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factGJ7IBIL3YRRO : ¬(TopologyByExample.DSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factQRRFTRJOJDZN («conditional_rule.sum-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factC7JGKFREDCC6 : ¬(TopologyByExample.WellFilteredSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factGUFT2BKBNG2I («conditional_rule.sum-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factF6ICA2L26XX7 : ¬(TopologyByExample.SoberSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factKTAGDEFXT2V6 («conditional_rule.sum-sober» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factS6ZOA2SLEDIW : ¬(AlexandrovDiscrete (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCPUFWUBJJVUN («conditional_rule.sum-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact4EVAH62Z6ISE : TopologyByExample.ScottTopologySpace (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factEV7MDRV7WQCS Shared01.factPVECMUJI62FX («conditional_rule.sum-scott» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factA5W4VUIF27T4 : ¬(TopologyByExample.BSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factG3E7TPZFGOUG («conditional_rule.sum-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact6UVUOQF6QTCB : TopologyByExample.CSpace (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factV7UYWA7CU47V Shared01.factVHOUIOSESMED («conditional_rule.sum-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factMX47MFXTOY2D : TopologyByExample.CoreCompactSpace (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factHGT5FBXMDW36 Shared01.factX3AY7ODKGHVC («conditional_rule.sum-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factXZCNST4XOKRQ : CompactSpace (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factZRAVTMDGIEXC Shared01.factESOUBOTE7O6B («conditional_rule.sum-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factFKQN4A4AQQDW : LocallyCompactSpace (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact5Q54NLFXKPM6 Shared01.factTRSHVY6FGTC4 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factBCFJL4J7C4WZ : ¬(PrespectralSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factAR7JHPYI433S («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factHJUAKDZEQ4HD : ¬(TopologyByExample.CoherentSpace (spXXMHBN6KTMXQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.factKAWMPXSTTTOK («conditional_rule.sum-coherent» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factPGHV4AJAJRZ6 : ¬(TopologicalSpace.NoetherianSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact7WFV3EITW7OG («conditional_rule.sum-noetherian» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact6C2J7PHK5NIT : ¬(ZeroDimensionalSpace (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.factCFKVBY7REGBW («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact6CR7UANCZJLI : ¬(Finite (spXXMHBN6KTMXQ)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared01.fact42JMGLXZHZSH («conditional_rule.sum-finite» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factMU2LWJV6XZVL : Countable (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factVL3BFY4FXS5J Shared01.factR5IT46PUEJWT («conditional_rule.sum-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factNVHPCQVCPTHJ : FirstCountableTopology (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factW6NQE6TK2I6O Shared01.factAVL7FRPQWJZN («conditional_rule.sum-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factG7JPQW6NKY22 : SecondCountableTopology (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.fact22EJ3PF2XNRA Shared01.factNPC6ZTNHVJ5J («conditional_rule.sum-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factOOID7HLJTCP4 : ¬(BaireSpace (spXXMHBN6KTMXQ)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared01.fact67MICYYK65T5 («conditional_rule.sum-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factBJ2EXJUTYB5N : T0Space (spXXMHBN6KTMXQ) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared01.factPKZAUWADGFPN Shared01.factPOBP7IGRTAKH («conditional_rule.sum-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem factSKD4QAYB2W6B : ¬(TopologyByExample.TDSpace (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factI2B5UCXSD645 («conditional_rule.sum-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQBK2YYVRFBTJ : ¬(T1Space (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMB3WB5KQLTY5 («conditional_rule.sum-t1» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact37KFUUYH4ROF : ¬(TopologyByExample.KCSpace (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factG5IHLEE3MM67 («conditional_rule.sum-kc-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factBMHV3SZUREM7 : ¬(T2Space (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVW6BVQPANVWH («conditional_rule.sum-t2» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factUMBDFQV5GI7J : ¬(TopologyByExample.DSpace (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factQRRFTRJOJDZN («conditional_rule.sum-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factGGB3BN2QBSTN : ¬(TopologyByExample.WellFilteredSpace (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factGUFT2BKBNG2I («conditional_rule.sum-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVZALLKEV7U4V : ¬(TopologyByExample.SoberSpace (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factKTAGDEFXT2V6 («conditional_rule.sum-sober» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factO2WKNXPU3N4K : ¬(AlexandrovDiscrete (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factCPUFWUBJJVUN («conditional_rule.sum-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factAEBB72WU5BRY : TopologyByExample.ScottTopologySpace (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factEV7MDRV7WQCS Shared01.factTCPQ3ECWDNPY («conditional_rule.sum-scott» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factAPTF3AMZR6LZ : ¬(TopologyByExample.BSpace (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factG3E7TPZFGOUG («conditional_rule.sum-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHYNY3Z723RAZ : TopologyByExample.CSpace (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factV7UYWA7CU47V Shared01.factZ7XOZBNAN2A6 («conditional_rule.sum-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factHYKH3RDXIPKZ : TopologyByExample.CoreCompactSpace (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factHGT5FBXMDW36 Shared01.factDF6EJUBPUCLW («conditional_rule.sum-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factQOETICICTFAN : CompactSpace (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZRAVTMDGIEXC Shared01.factENO5UV6IIRBU («conditional_rule.sum-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factKNN5WXJEEKDP : LocallyCompactSpace (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact5Q54NLFXKPM6 Shared01.fact7WYZTZZPIAH3 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factDKTZJUT3QV3F : ¬(PrespectralSpace (spLXNCUG5SXPU4)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factAR7JHPYI433S («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factB2P3J6U6WWTN : ¬(TopologyByExample.CoherentSpace (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factPE7SUTDVBPIZ («conditional_rule.sum-coherent» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factYQJ3J4S5GG7L : ¬(TopologicalSpace.NoetherianSpace (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factXHNYZJV2DMDN («conditional_rule.sum-noetherian» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact64T5U2B6NXTU : ¬(ZeroDimensionalSpace (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact7WL4Y7ERKLNI («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factZKUVQKCZ5KSJ : ¬(Finite (spLXNCUG5SXPU4)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact4YI5YFGDNS54 («conditional_rule.sum-finite» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factLT4XR5NTD2AZ : Countable (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factVL3BFY4FXS5J Shared01.factORNNO4K6LVBB («conditional_rule.sum-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factVWW3443RBWG3 : FirstCountableTopology (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factW6NQE6TK2I6O Shared01.factDSXGKAI6K7DA («conditional_rule.sum-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factTQDUDQGXBP7X : SecondCountableTopology (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact22EJ3PF2XNRA Shared01.factU52UYFM5ZSVJ («conditional_rule.sum-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factK2VZZNR6PL4N : BaireSpace (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factYMZXZY2NPVCU Shared01.fact63EHWCN3C2NX («conditional_rule.sum-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factMXKJEQCCZINY : T0Space (spLXNCUG5SXPU4) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factPKZAUWADGFPN Shared01.factTNFIAOS2JDZE («conditional_rule.sum-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem factRWXLWSTS2GOQ : TopologyByExample.TDSpace (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factJ2OYAJWXPX2O Shared01.fact4BS3SOKN7NPU («conditional_rule.sum-t-d» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factLUY7JLMOJ4IA : ¬(T1Space (spXOVKBNJZEFZT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factTEQ7H6OVNN62 («conditional_rule.sum-t1» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factTZT6TVXS7M2R : ¬(TopologyByExample.KCSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact6PBEHFCDMG2U («conditional_rule.sum-kc-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factPRF54XUHD2LD : ¬(T2Space (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factQRYTCVUN2YXP («conditional_rule.sum-t2» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact7W5KQA4FEB7V : ¬(TopologyByExample.DSpace (spXOVKBNJZEFZT)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared01.factUDBE6KXBLOKE («conditional_rule.sum-d-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factYHZSUHLK5B2H : ¬(TopologyByExample.WellFilteredSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factWQJVMLOF3GL4 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factLIWS4WILOYRX : ¬(TopologyByExample.SoberSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact3V4K3S6KOVMW («conditional_rule.sum-sober» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factXANGZ2J6YZAS : ¬(AlexandrovDiscrete (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factMV4XEBTWJ5YM («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factUQD36WPHDRIE : ¬(TopologyByExample.ScottTopologySpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factFGTE6PTCAQRM («conditional_rule.sum-scott» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact7KR5LFF4G7GD : ¬(TopologyByExample.BSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factJRLJIA64ICCE («conditional_rule.sum-b-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factCNT67FHSFMHN : ¬(TopologyByExample.CSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factGUTF7KIBTGQL («conditional_rule.sum-c-space» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factYRR46LSLBHI5 : TopologyByExample.CoreCompactSpace (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factBNUYGUKBH5DE Shared01.factCXWIZS46SPVD («conditional_rule.sum-core-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factA5RDWRXEHCTT : CompactSpace (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factW2EV2W3W6RIH Shared01.factNCVHDGAYSQ4E («conditional_rule.sum-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factCMU3B6BB4NZK : LocallyCompactSpace (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.fact325GCEDZSTBE Shared01.factDQFUGDIVXU37 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factDCUEQHNZGCTY : ¬(PrespectralSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factS5HFLHFGCXHG («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factJ2DRPUZA7EGN : ¬(TopologyByExample.CoherentSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factF5HFIMQON6AJ («conditional_rule.sum-coherent» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factL5KULPW7I533 : ¬(TopologicalSpace.NoetherianSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.fact67LWLM2X2MJK («conditional_rule.sum-noetherian» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact5B4M5SDZXSSR : ¬(ZeroDimensionalSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factVJ3VKDSQKQEA («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factEAI7RD4DAMQQ : ¬(Finite (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factAN4QT5NIXL2L («conditional_rule.sum-finite» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factJLVVHXU7R6YP : Countable (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factKOH7EDVGF5II Shared01.factRDPPQ2OMGVSH («conditional_rule.sum-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factK3LE5TVMAU5K : FirstCountableTopology (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factDRF7HBD5LNTN Shared01.factYSVCZVPUTMCM («conditional_rule.sum-first-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factNVPSSCAMLWTB : SecondCountableTopology (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factRTHRDUQ6JRAF Shared01.factWCVIM6XV7PGI («conditional_rule.sum-second-countable» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem factPT2F4JYWEGHT : ¬(BaireSpace (spXOVKBNJZEFZT)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared01.factYZMBVUGMF5WZ («conditional_rule.sum-baire» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
private theorem fact3DZTTJCFBLAT : T0Space (spXOVKBNJZEFZT) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared01.factZZZCVQI35C5E Shared01.fact5CAR4XE7JEFJ («conditional_rule.sum-t0» (X := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) (Y := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨factJGG6Z3WNTHVZ, factFKLWSAUROESU, factXH3KGCAJNCEC, factLEKZUEE7PBKF, factUATIGCO3FY55, fact3HIM3CQAX4FS, factLZIV5RQ6F7GM, factRCPPYFU2VOH3, factBQVS5D5LR6BF, fact2U3SVQNQOTEW, fact6LJCPXO2VWBK, factTRD2AUKABTQX, factRTIXXXJHPI56, factAWQUHENLGYZJ, factCYKS6KGEB4DY, factVN6BPQZKNNY5, factPHPRMUHMJDMA, factU4VGHKU6EEK5, factT6SLZLLBECW6, factQJ5JQWVNZQRJ, factDSYQFVCAN2CD, factDQTSN4XGOAOY, factYMQ26I4XUVAD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true factJGG6Z3WNTHVZ) (dec_false factFKLWSAUROESU) (dec_false factXH3KGCAJNCEC) (dec_false factLEKZUEE7PBKF) (dec_false factUATIGCO3FY55) (dec_false fact3HIM3CQAX4FS) (dec_false factLZIV5RQ6F7GM) (dec_false factRCPPYFU2VOH3) (dec_false factBQVS5D5LR6BF) (dec_false fact2U3SVQNQOTEW) (dec_false fact6LJCPXO2VWBK) (dec_false factTRD2AUKABTQX) (dec_true factRTIXXXJHPI56) (dec_false factAWQUHENLGYZJ) (dec_false factCYKS6KGEB4DY) (dec_false factVN6BPQZKNNY5) (dec_false factPHPRMUHMJDMA) (dec_false factU4VGHKU6EEK5) (dec_false factT6SLZLLBECW6) (dec_false factQJ5JQWVNZQRJ) (dec_false factDSYQFVCAN2CD) (dec_false factDQTSN4XGOAOY) (dec_false factYMQ26I4XUVAD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, factSITYFCR5QDPJ, realises15⟩
-- 10000000000111000000000: sum(telophase, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness36 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.factO2PEUE2XXOKI, factGZRMU43AAILG, factWPJBXW77ZWX5, factIDF2Y6NIPKYS, Shared01.factNJ7DVKQLPAEK, Shared01.factPDDOOPOE63NO, Shared01.factV5Q6WJFXPBAF, Shared01.factUKUIYNITAGRW, Shared01.factHAIU3EDJPHGY, Shared01.factTL37YPINUOGH, Shared01.factHAC3W35J7P5R, Shared01.factAR2BTLOP5MPQ, Shared01.factSE34UZTDZTP6, factWJDDHGHBMR3P, Shared01.factXVURMWBQADL2, Shared01.factUIROA32RLMOC, Shared01.fact2RDHOIGDGAQM, factTV27FJFDNNDI, Shared01.factF6GEJRQKP5ZO, Shared01.factTSR6SR3YWGUG, Shared01.factJFSABOZ6NZFQ, Shared01.factR36NHK4R2J5G, factY5MQQQ5KFRQW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises36 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (14337 : Nat).testBit i.val) :=
  Core.mk_realises 14337 (dec_true Shared01.factO2PEUE2XXOKI) (dec_false factGZRMU43AAILG) (dec_false factWPJBXW77ZWX5) (dec_false factIDF2Y6NIPKYS) (dec_false Shared01.factNJ7DVKQLPAEK) (dec_false Shared01.factPDDOOPOE63NO) (dec_false Shared01.factV5Q6WJFXPBAF) (dec_false Shared01.factUKUIYNITAGRW) (dec_false Shared01.factHAIU3EDJPHGY) (dec_false Shared01.factTL37YPINUOGH) (dec_false Shared01.factHAC3W35J7P5R) (dec_true Shared01.factAR2BTLOP5MPQ) (dec_true Shared01.factSE34UZTDZTP6) (dec_true factWJDDHGHBMR3P) (dec_false Shared01.factXVURMWBQADL2) (dec_false Shared01.factUIROA32RLMOC) (dec_false Shared01.fact2RDHOIGDGAQM) (dec_false factTV27FJFDNNDI) (dec_false Shared01.factF6GEJRQKP5ZO) (dec_false Shared01.factTSR6SR3YWGUG) (dec_false Shared01.factJFSABOZ6NZFQ) (dec_false Shared01.factR36NHK4R2J5G) (dec_false factY5MQQQ5KFRQW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow36 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.factZZBRQ5ZNZNEH, realises36⟩
-- 00000000111111100000000: sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨Shared01.factXTUTEIXKS3VZ, Shared01.factI3ADJVQJCGXM, Shared01.factUJD4VKQZB77T, Shared01.fact6RLI5MZVD5RR, Shared01.factNBNJBK3PC644, Shared01.factTDAIXGVURHDC, Shared01.factMZ3SSQRBKGKS, Shared01.factTNDLA2OYDL3C, Shared01.factYMDMBM552KGR, Shared01.factFPLKFMACQHIC, Shared01.factNFQL43PANNVX, Shared01.factEC4NCQ745GBQ, factWQSULSEMWWOR, Shared01.factDW6AWYXOA3YO, Shared01.factOPEPTWGZ5SWR, Shared01.factNS4DBAC765UA, fact2RITOTSOR4KV, Shared01.factXMNM37F2LBV2, factCTYL5ODJPTEL, factNH4IPZRZAXBZ, Shared01.factK2DGRT7EZBF3, fact7325XMF4EBNA, Shared01.fact6PKIQ6LHMTKQ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (32512 : Nat).testBit i.val) :=
  Core.mk_realises 32512 (dec_false Shared01.factXTUTEIXKS3VZ) (dec_false Shared01.factI3ADJVQJCGXM) (dec_false Shared01.factUJD4VKQZB77T) (dec_false Shared01.fact6RLI5MZVD5RR) (dec_false Shared01.factNBNJBK3PC644) (dec_false Shared01.factTDAIXGVURHDC) (dec_false Shared01.factMZ3SSQRBKGKS) (dec_false Shared01.factTNDLA2OYDL3C) (dec_true Shared01.factYMDMBM552KGR) (dec_true Shared01.factFPLKFMACQHIC) (dec_true Shared01.factNFQL43PANNVX) (dec_true Shared01.factEC4NCQ745GBQ) (dec_true factWQSULSEMWWOR) (dec_true Shared01.factDW6AWYXOA3YO) (dec_true Shared01.factOPEPTWGZ5SWR) (dec_false Shared01.factNS4DBAC765UA) (dec_false fact2RITOTSOR4KV) (dec_false Shared01.factXMNM37F2LBV2) (dec_false factCTYL5ODJPTEL) (dec_false factNH4IPZRZAXBZ) (dec_false Shared01.factK2DGRT7EZBF3) (dec_false fact7325XMF4EBNA) (dec_false Shared01.fact6PKIQ6LHMTKQ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared01.factKBNQCQM7TT4C, realises58⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨factXSCDZOQ4YCYF, factSUU255E2AYYJ, factJDBMUML5WIS3, factT4JEOHMIE4G3, factQ5PCF6ME7NMA, factRJIQPJI6M3KK, fact6PZKCHRCWA5Z, factJJ2WYUSFQNOK, factTKKI7TJZPDGX, factYPEDLHTA7MVG, fact4ZAIN3VOYS5E, factAMA6PXWPPTT3, factGKJMVTXCRS54, factJZW37OU6MVOI, factKDSYRPVGKTHY, factEEVZ7NW24VSX, factZU5VVIBJD7HK, fact7747JFH4EKJK, fact3RVHVKFJAVS4, factMNUR7LGXYMTM, factXB7N6PCNIHF2, fact7T37LZX2JG74, factC3ARZX2TZASZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true factXSCDZOQ4YCYF) (dec_true factSUU255E2AYYJ) (dec_true factJDBMUML5WIS3) (dec_false factT4JEOHMIE4G3) (dec_true factQ5PCF6ME7NMA) (dec_true factRJIQPJI6M3KK) (dec_true fact6PZKCHRCWA5Z) (dec_false factJJ2WYUSFQNOK) (dec_false factTKKI7TJZPDGX) (dec_false factYPEDLHTA7MVG) (dec_false fact4ZAIN3VOYS5E) (dec_false factAMA6PXWPPTT3) (dec_false factGKJMVTXCRS54) (dec_false factJZW37OU6MVOI) (dec_false factKDSYRPVGKTHY) (dec_true factEEVZ7NW24VSX) (dec_false factZU5VVIBJD7HK) (dec_false fact7747JFH4EKJK) (dec_false fact3RVHVKFJAVS4) (dec_false factMNUR7LGXYMTM) (dec_false factXB7N6PCNIHF2) (dec_false fact7T37LZX2JG74) (dec_false factC3ARZX2TZASZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, factBCPVYV75FYAH, realises71⟩
-- 11001000000010010000000: sum(opc-rationals, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness80 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)))) := ⟨factULYC4TIUEPJH, factCBBSAOT2RQFG, factAPOY6SKIUIPK, factXIEKO3HWBAU5, fact7NC6N7SGPMMG, factYZO7OVV3374C, factDTDQPGLUNZQN, factNWEYHLQ4E7U6, fact67CEEUVT72K4, factE2I6MJ335NF3, factQEMNTVXZB4RR, factKEB65FQT3ECP, factOK2RUXALQD5V, factS3FZ66BD3KMU, factS6H4ESG5RV4G, factGM3CEIGMJ7RV, factOHEBVAJEXYM4, factAFLKE7QQY7OL, factBC5D22CELYYU, factQXVYFGAEWOHT, factLASCZ7L7VOCS, factDFDXVT3QG7OI, factD2Z2ICUGZH5L⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises80 : Core.studyRow ((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (36883 : Nat).testBit i.val) :=
  Core.mk_realises 36883 (dec_true factULYC4TIUEPJH) (dec_true factCBBSAOT2RQFG) (dec_false factAPOY6SKIUIPK) (dec_false factXIEKO3HWBAU5) (dec_true fact7NC6N7SGPMMG) (dec_false factYZO7OVV3374C) (dec_false factDTDQPGLUNZQN) (dec_false factNWEYHLQ4E7U6) (dec_false fact67CEEUVT72K4) (dec_false factE2I6MJ335NF3) (dec_false factQEMNTVXZB4RR) (dec_false factKEB65FQT3ECP) (dec_true factOK2RUXALQD5V) (dec_false factS3FZ66BD3KMU) (dec_false factS6H4ESG5RV4G) (dec_true factGM3CEIGMJ7RV) (dec_false factOHEBVAJEXYM4) (dec_false factAFLKE7QQY7OL) (dec_false factBC5D22CELYYU) (dec_false factQXVYFGAEWOHT) (dec_false factLASCZ7L7VOCS) (dec_false factDFDXVT3QG7OI) (dec_false factD2Z2ICUGZH5L)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow80 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36883 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (CofiniteTopology ℝ)), inferInstance, factNCAOLJMZ5GPJ, realises80⟩
-- 00000000000101010000000: sum(plane, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨factWFUWHGKDPXCB, factKO2KYBTYS6XJ, factE2D7N2LVZHKR, fact3GAGD7OHSC3O, factRSVG4ULAZNK6, factI6QS2LAGNIWG, factDMXVTJNYI2PQ, factLBZIIPYG3A6R, factJJMRAJHYUCK6, factEJ32PQUEQYFE, factCWNBCLWZJUFO, factDFOT2TKDRLPI, factDRUCFN6VRKMI, fact77KGNPW4CL7V, factYNZRXF4XWN5G, factLJ5MQTWNAOU7, factMVLXLQCLFKXO, factK5JTYNC2N6JD, factHG7GAVWP7HVK, fact7QDHNCAESCGT, fact3FJVSSTS56CP, factPU7JYU2TISIO, factEQSM6VC6F76Q⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43008 : Nat).testBit i.val) :=
  Core.mk_realises 43008 (dec_false factWFUWHGKDPXCB) (dec_false factKO2KYBTYS6XJ) (dec_false factE2D7N2LVZHKR) (dec_false fact3GAGD7OHSC3O) (dec_false factRSVG4ULAZNK6) (dec_false factI6QS2LAGNIWG) (dec_false factDMXVTJNYI2PQ) (dec_false factLBZIIPYG3A6R) (dec_false factJJMRAJHYUCK6) (dec_false factEJ32PQUEQYFE) (dec_false factCWNBCLWZJUFO) (dec_true factDFOT2TKDRLPI) (dec_false factDRUCFN6VRKMI) (dec_true fact77KGNPW4CL7V) (dec_false factYNZRXF4XWN5G) (dec_true factLJ5MQTWNAOU7) (dec_false factMVLXLQCLFKXO) (dec_false factK5JTYNC2N6JD) (dec_false factHG7GAVWP7HVK) (dec_false fact7QDHNCAESCGT) (dec_false fact3FJVSSTS56CP) (dec_false factPU7JYU2TISIO) (dec_false factEQSM6VC6F76Q)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43008 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, factVFGYBQPKEGH3, realises90⟩
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.factCPGNCQXQBQFM, factKKFFDN4DIWTJ, factD5LJIRAD42RD, factW3KBHDRT2EWB, Shared01.factW6G3R6HRJZOB, Shared01.factAIJZOKAYY5KK, Shared01.factNSOQXGPYWFGF, Shared01.factINLPBRMITK2R, Shared01.factW53K5LGCW3CO, Shared01.factW4UOVSPZ72JW, Shared01.factXM4YBKPWQZ54, Shared01.factYQDRJFUNIWYK, Shared01.factS23RLT5E4HLA, Shared01.factRY4EJEODQBZF, Shared01.factODLQHVB5VFWV, Shared01.factQNMXN6YEWUDG, Shared01.fact455AKVVMYPRG, factPU6HXQEJPRFN, Shared01.fact2VGS2XFCRIKT, Shared01.factGCZONFJUOYOT, Shared01.factGPE7IUBWC2WT, Shared01.factYVQ62WAUI4SJ, factU6BMOG52BJIP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true Shared01.factCPGNCQXQBQFM) (dec_false factKKFFDN4DIWTJ) (dec_false factD5LJIRAD42RD) (dec_false factW3KBHDRT2EWB) (dec_false Shared01.factW6G3R6HRJZOB) (dec_false Shared01.factAIJZOKAYY5KK) (dec_false Shared01.factNSOQXGPYWFGF) (dec_false Shared01.factINLPBRMITK2R) (dec_false Shared01.factW53K5LGCW3CO) (dec_false Shared01.factW4UOVSPZ72JW) (dec_false Shared01.factXM4YBKPWQZ54) (dec_true Shared01.factYQDRJFUNIWYK) (dec_false Shared01.factS23RLT5E4HLA) (dec_true Shared01.factRY4EJEODQBZF) (dec_false Shared01.factODLQHVB5VFWV) (dec_true Shared01.factQNMXN6YEWUDG) (dec_false Shared01.fact455AKVVMYPRG) (dec_false factPU6HXQEJPRFN) (dec_false Shared01.fact2VGS2XFCRIKT) (dec_false Shared01.factGCZONFJUOYOT) (dec_false Shared01.factGPE7IUBWC2WT) (dec_false Shared01.factYVQ62WAUI4SJ) (dec_false factU6BMOG52BJIP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.factNPOWVCE2ODFR, realises91⟩
-- 10000000000111010000000: sum(torus, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨factIW5NVMLP6VVC, factM3XOMWKPIEEM, factFE2U6L3FTWJZ, factUIAUI5UQGQ5C, factRJZYNP2PK66Q, factRQM7GCGN27KT, factM6ECXI4FFUPD, factFJA4PPGFNYEO, factPALOJ56JY5KU, factGNPOUVNME6YY, fact66O2JQSGKYTL, factGKBSNW7FE7VJ, factTVT2EFET7BDC, factVTIFPZS3X6JS, factXYT4IAKJPC4U, factZEGWJEJ7IL6S, fact3KT5JPORDBJ5, factD73IGU4LGY27, factKRPRQ2DH6GFU, factXSLXVWUKF4XI, factIYZUNH5MKVJB, factMIV6Y2IDDVFJ, fact2I5XSEL5IGZ2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (47105 : Nat).testBit i.val) :=
  Core.mk_realises 47105 (dec_true factIW5NVMLP6VVC) (dec_false factM3XOMWKPIEEM) (dec_false factFE2U6L3FTWJZ) (dec_false factUIAUI5UQGQ5C) (dec_false factRJZYNP2PK66Q) (dec_false factRQM7GCGN27KT) (dec_false factM6ECXI4FFUPD) (dec_false factFJA4PPGFNYEO) (dec_false factPALOJ56JY5KU) (dec_false factGNPOUVNME6YY) (dec_false fact66O2JQSGKYTL) (dec_true factGKBSNW7FE7VJ) (dec_true factTVT2EFET7BDC) (dec_true factVTIFPZS3X6JS) (dec_false factXYT4IAKJPC4U) (dec_true factZEGWJEJ7IL6S) (dec_false fact3KT5JPORDBJ5) (dec_false factD73IGU4LGY27) (dec_false factKRPRQ2DH6GFU) (dec_false factXSLXVWUKF4XI) (dec_false factIYZUNH5MKVJB) (dec_false factMIV6Y2IDDVFJ) (dec_false fact2I5XSEL5IGZ2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47105 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact4F6OUIG66RED, realises99⟩
-- 10000000000101110000000: sum(omega-one, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨factDGCTSIWGEA4E, factJFPX3IKGTDNL, factM77WWMWOJAGY, factTM3XMUMLLIXM, factKWF7JCJMXXN4, factDDYWI7LMK64P, factUUK2PZDQF3YI, factLK5MPXVLS4L7, factWWLOYHLE6XA7, factF6QH3HYNS3JB, factY7WPYBU3QBPG, factLZYMKD2M5SHA, factVG7KNUF3L6X5, factPZ2ANQMAMMAU, factBGXFTUZTLKZV, factJTPYUCI7UPYB, fact3PW76J6BT6WM, factGPG55JBKTV3G, factMAZWKERJE5HW, factG63AJMKSYAJ5, factNEJOSM4ARCLS, fact5EQ7SJRIXYCZ, factMMXWX472IXE3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (59393 : Nat).testBit i.val) :=
  Core.mk_realises 59393 (dec_true factDGCTSIWGEA4E) (dec_false factJFPX3IKGTDNL) (dec_false factM77WWMWOJAGY) (dec_false factTM3XMUMLLIXM) (dec_false factKWF7JCJMXXN4) (dec_false factDDYWI7LMK64P) (dec_false factUUK2PZDQF3YI) (dec_false factLK5MPXVLS4L7) (dec_false factWWLOYHLE6XA7) (dec_false factF6QH3HYNS3JB) (dec_false factY7WPYBU3QBPG) (dec_true factLZYMKD2M5SHA) (dec_false factVG7KNUF3L6X5) (dec_true factPZ2ANQMAMMAU) (dec_true factBGXFTUZTLKZV) (dec_true factJTPYUCI7UPYB) (dec_false fact3PW76J6BT6WM) (dec_false factGPG55JBKTV3G) (dec_false factMAZWKERJE5HW) (dec_false factG63AJMKSYAJ5) (dec_false factNEJOSM4ARCLS) (dec_false fact5EQ7SJRIXYCZ) (dec_false factMMXWX472IXE3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59393 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, factIT6EESUP5MS4, realises107⟩
-- 10000000000111110000000: sum(either-or, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨factN2NMZBKT3PHN, factR2W2QOX2ISHC, factXFA2Y4D7KMMD, factYSR6NZWPJPE5, factUZLDIRPNZNUJ, factLDL257BXZP7S, factNE2ZXL5GJSTL, fact5N5JTMAJ2XDR, factOBREPSOCWNHB, factNNBX3IZ2MOCL, factJFBR5I2AJA5W, factG52AZIBEDSLE, factSL47GXKLIFC2, fact5CNN2J4Y7JHU, factTNMXJAHDF43J, factYO74T4RWHG2J, factPPNAKTN4ZOPD, factACGV2S3JOQYJ, factPBRKEUQUTYPJ, fact6IQ4DL46SB55, fact3EJ4443N6VRX, factN3EIJR5ZKEOK, factLD3OY23YRCXO⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (63489 : Nat).testBit i.val) :=
  Core.mk_realises 63489 (dec_true factN2NMZBKT3PHN) (dec_false factR2W2QOX2ISHC) (dec_false factXFA2Y4D7KMMD) (dec_false factYSR6NZWPJPE5) (dec_false factUZLDIRPNZNUJ) (dec_false factLDL257BXZP7S) (dec_false factNE2ZXL5GJSTL) (dec_false fact5N5JTMAJ2XDR) (dec_false factOBREPSOCWNHB) (dec_false factNNBX3IZ2MOCL) (dec_false factJFBR5I2AJA5W) (dec_true factG52AZIBEDSLE) (dec_true factSL47GXKLIFC2) (dec_true fact5CNN2J4Y7JHU) (dec_true factTNMXJAHDF43J) (dec_true factYO74T4RWHG2J) (dec_false factPPNAKTN4ZOPD) (dec_false factACGV2S3JOQYJ) (dec_false factPBRKEUQUTYPJ) (dec_false fact6IQ4DL46SB55) (dec_false fact3EJ4443N6VRX) (dec_false factN3EIJR5ZKEOK) (dec_false factLD3OY23YRCXO)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63489 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, factLX2NKYJQ7IIN, realises115⟩
-- 00000000100000000001000: sum(johnstone-dcpo, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness142 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.factUGEOSHI4EHQK, factLVPSUKPAHVJ3, factHXIX6SIL3N7D, factI73CAYGTWRNB, Shared01.factISRTMZNK4Y46, Shared01.factIWPZ4Z5BACPA, Shared01.factXKPER6YZUY4R, Shared01.factKQW7ZGSEPSG2, Shared01.factC4HUKDHNOQ2Y, Shared01.factUYL2JEBT34VH, Shared01.factS3BI3DWYKSJA, Shared01.fact4JSQU4XHYWDA, factX34PGEEFCQIP, Shared01.fact54YHZX3GNDHE, Shared01.factT3Y23T5UTZGT, Shared01.factLI75H7TCZ74E, Shared01.factKGWNUTKBQC4Q, fact6ESCIZTNZRYX, Shared01.factLIG7HCMQANKL, Shared01.factXWJ5UVDNJKTW, Shared01.fact4UN7S6J3TUW4, Shared01.factNLGM4PHADPEA, Shared01.fact7QCNKFHOA7J7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises142 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524544 : Nat).testBit i.val) :=
  Core.mk_realises 524544 (dec_false Shared01.factUGEOSHI4EHQK) (dec_false factLVPSUKPAHVJ3) (dec_false factHXIX6SIL3N7D) (dec_false factI73CAYGTWRNB) (dec_false Shared01.factISRTMZNK4Y46) (dec_false Shared01.factIWPZ4Z5BACPA) (dec_false Shared01.factXKPER6YZUY4R) (dec_false Shared01.factKQW7ZGSEPSG2) (dec_true Shared01.factC4HUKDHNOQ2Y) (dec_false Shared01.factUYL2JEBT34VH) (dec_false Shared01.factS3BI3DWYKSJA) (dec_false Shared01.fact4JSQU4XHYWDA) (dec_false factX34PGEEFCQIP) (dec_false Shared01.fact54YHZX3GNDHE) (dec_false Shared01.factT3Y23T5UTZGT) (dec_false Shared01.factLI75H7TCZ74E) (dec_false Shared01.factKGWNUTKBQC4Q) (dec_false fact6ESCIZTNZRYX) (dec_false Shared01.factLIG7HCMQANKL) (dec_true Shared01.factXWJ5UVDNJKTW) (dec_false Shared01.fact4UN7S6J3TUW4) (dec_false Shared01.factNLGM4PHADPEA) (dec_false Shared01.fact7QCNKFHOA7J7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow142 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact5BR74C5VA55I, realises142⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨factXZTS2AXVIWOT, factM3BLVZJJQFHQ, factF2BA54T6CBWB, factEHJCLKOLN3ZR, factAFSJSH6NHEHQ, factS5MI2YEYDMHF, factAWUS4ICZX2LC, factSCSXDFL5L7UX, fact57YRIXCAQSSO, factVMLKNQX6IGTK, factATJYHTK2UK5W, factQSCZRR3DHRTX, factW5TEXLUPRF7K, factWIK6FV5ROCNZ, fact3SWUKV2KBWYF, factDFPPOARS6OG2, factG4SAZIPOZFEA, factIBWV6II7CGD4, fact5IWYEIQSY4EN, fact2QWFJZBA4257, factRIKFXR5LCXRO, factBCLOHS4K4WUV, factXKOJWCYPFLLF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true factXZTS2AXVIWOT) (dec_false factM3BLVZJJQFHQ) (dec_false factF2BA54T6CBWB) (dec_false factEHJCLKOLN3ZR) (dec_false factAFSJSH6NHEHQ) (dec_false factS5MI2YEYDMHF) (dec_false factAWUS4ICZX2LC) (dec_false factSCSXDFL5L7UX) (dec_false fact57YRIXCAQSSO) (dec_false factVMLKNQX6IGTK) (dec_false factATJYHTK2UK5W) (dec_false factQSCZRR3DHRTX) (dec_true factW5TEXLUPRF7K) (dec_false factWIK6FV5ROCNZ) (dec_false fact3SWUKV2KBWYF) (dec_false factDFPPOARS6OG2) (dec_false factG4SAZIPOZFEA) (dec_false factIBWV6II7CGD4) (dec_false fact5IWYEIQSY4EN) (dec_true fact2QWFJZBA4257) (dec_false factRIKFXR5LCXRO) (dec_false factBCLOHS4K4WUV) (dec_false factXKOJWCYPFLLF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, factUU3U4IBCQB7P, realises145⟩
-- 00001000000000010001000: sum(rationals, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness168 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨factV62LQ3GD4ZBL, fact6HL3MDIO2LEF, fact7YGAUZ2HZUVA, factCEQ25HIHQRJC, factL4LYEKSIK4N3, factFW3OGWOTZGZZ, factQ5ZLSJB45646, factEKKW5BI6X3FF, factQJ4WRT5IELQT, factFM6UWRJAYTLK, factAX2JXIIYL6QA, factBEJOHGQLMDG7, factGRI4X33ABPYW, factN7L4EPFLQXJE, factZUHLWBUMKKNK, factGLVUVPGQC4IR, factCE53KHXT3VAU, factNJZXULEXKFRD, factTJS3ESIEBYMM, factQLJQMAPZJ6PS, factL5P5PUXBVKOZ, factC3ERT4ORLDAJ, fact6JST5HA544HI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises168 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (557072 : Nat).testBit i.val) :=
  Core.mk_realises 557072 (dec_false factV62LQ3GD4ZBL) (dec_false fact6HL3MDIO2LEF) (dec_false fact7YGAUZ2HZUVA) (dec_false factCEQ25HIHQRJC) (dec_true factL4LYEKSIK4N3) (dec_false factFW3OGWOTZGZZ) (dec_false factQ5ZLSJB45646) (dec_false factEKKW5BI6X3FF) (dec_false factQJ4WRT5IELQT) (dec_false factFM6UWRJAYTLK) (dec_false factAX2JXIIYL6QA) (dec_false factBEJOHGQLMDG7) (dec_false factGRI4X33ABPYW) (dec_false factN7L4EPFLQXJE) (dec_false factZUHLWBUMKKNK) (dec_true factGLVUVPGQC4IR) (dec_false factCE53KHXT3VAU) (dec_false factNJZXULEXKFRD) (dec_false factTJS3ESIEBYMM) (dec_true factQLJQMAPZJ6PS) (dec_false factL5P5PUXBVKOZ) (dec_false factC3ERT4ORLDAJ) (dec_false fact6JST5HA544HI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow168 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557072 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, factMIV77OTSIYDR, realises168⟩
-- 10000000000010010001000: sum(opc-rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness183 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨factK7QLNWCOUXNH, factANT7B3JHY34Z, fact3HEQKEURX6WO, factOIG6YGEJWP5T, factEHY376AQZV4E, factXCJ3EQBJ5HIL, factZWSRTIQPPENN, factLQW4YJZ4S5FM, fact5MK743GR5UO4, fact26E23GSWYWNN, factILFTTGWP5MVC, factRHJTMTCB6OCS, factTWYXDFYVRJ5V, factPTQSEK3O2MJL, factZDK62EVC24JC, factPU5CANBO4BEN, factR2G65J4FKZGV, factGYQDEY6OQTI4, fact4HXAYD37IZUQ, fact5B3YTAK5DEKX, fact4JQ7TT6LG2FK, factS6KKGJDPSXGR, factGM5EAJPYK2NV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises183 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (561153 : Nat).testBit i.val) :=
  Core.mk_realises 561153 (dec_true factK7QLNWCOUXNH) (dec_false factANT7B3JHY34Z) (dec_false fact3HEQKEURX6WO) (dec_false factOIG6YGEJWP5T) (dec_false factEHY376AQZV4E) (dec_false factXCJ3EQBJ5HIL) (dec_false factZWSRTIQPPENN) (dec_false factLQW4YJZ4S5FM) (dec_false fact5MK743GR5UO4) (dec_false fact26E23GSWYWNN) (dec_false factILFTTGWP5MVC) (dec_false factRHJTMTCB6OCS) (dec_true factTWYXDFYVRJ5V) (dec_false factPTQSEK3O2MJL) (dec_false factZDK62EVC24JC) (dec_true factPU5CANBO4BEN) (dec_false factR2G65J4FKZGV) (dec_false factGYQDEY6OQTI4) (dec_false fact4HXAYD37IZUQ) (dec_true fact5B3YTAK5DEKX) (dec_false fact4JQ7TT6LG2FK) (dec_false factS6KKGJDPSXGR) (dec_false factGM5EAJPYK2NV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow183 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561153 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact2WGUZN3ZQIBZ, realises183⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.factT7JO3YBH5RND, Shared01.factJ5FLM536RLDU, factCH6HXGX6SOYN, factY2ZUTD3H6MUB, Shared01.factBBMG6NRVWI5H, factTE3MADE5L4QH, factVOAELD4TDRLX, factXJV3SSN2SDZQ, factW7FXVIF43T7N, factNVRLHAMWWWEB, factO7QLHWJP7DLC, Shared01.factD7SHR6MWTEYU, Shared01.factP4U2ED57YCOK, factLS5XA2BCA2LU, factIRQ36ZXZIBG6, factMCRWRS7R74HR, factLINFPNDZVGOT, fact3QHQ3TIL2ZFY, factAQ4YTXY3GMDY, Shared01.factIIQSDQ5GSTMB, Shared01.factU5MKU2AMIUXT, Shared01.factLFIJSPHKTDDN, factM4QTTKUZA4E2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true Shared01.factT7JO3YBH5RND) (dec_false Shared01.factJ5FLM536RLDU) (dec_false factCH6HXGX6SOYN) (dec_false factY2ZUTD3H6MUB) (dec_false Shared01.factBBMG6NRVWI5H) (dec_false factTE3MADE5L4QH) (dec_false factVOAELD4TDRLX) (dec_false factXJV3SSN2SDZQ) (dec_false factW7FXVIF43T7N) (dec_false factNVRLHAMWWWEB) (dec_false factO7QLHWJP7DLC) (dec_true Shared01.factD7SHR6MWTEYU) (dec_true Shared01.factP4U2ED57YCOK) (dec_true factLS5XA2BCA2LU) (dec_false factIRQ36ZXZIBG6) (dec_false factMCRWRS7R74HR) (dec_false factLINFPNDZVGOT) (dec_false fact3QHQ3TIL2ZFY) (dec_false factAQ4YTXY3GMDY) (dec_false Shared01.factIIQSDQ5GSTMB) (dec_true Shared01.factU5MKU2AMIUXT) (dec_false Shared01.factLFIJSPHKTDDN) (dec_false factM4QTTKUZA4E2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact3M7ASCFC2WME, realises236⟩
-- 00000000000101100000100: sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨factHJJUKC5ROQAA, fact5FIGBEHG6UEA, factPHT6ILBBAZSH, factMJUYSUISMWCI, factYDNOHBJQ2H4P, factIGPP63QC2SNJ, factEFTFW3ZFJZ3J, fact4I42BOVUZNRM, factWRKIQRSTDWL7, factKCXQL4KBT2ZI, fact6EVY6IRW2HWQ, fact6U3SZFLWTUFJ, factJCXNQRCUBGHZ, factQJFGITBYUTE4, factU2JY2WE5RFLM, factIU4YFXXH6U7L, factTWAKTCZLRJNG, factBLVDATCBO5H3, fact2YJBAKG3YAU3, factE5T36TLMD4YB, fact5GEX3YHSXK4C, fact4V4URJ5EPVZ5, factU2PQHTE7NNHV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  Core.mk_realises 1075200 (dec_false factHJJUKC5ROQAA) (dec_false fact5FIGBEHG6UEA) (dec_false factPHT6ILBBAZSH) (dec_false factMJUYSUISMWCI) (dec_false factYDNOHBJQ2H4P) (dec_false factIGPP63QC2SNJ) (dec_false factEFTFW3ZFJZ3J) (dec_false fact4I42BOVUZNRM) (dec_false factWRKIQRSTDWL7) (dec_false factKCXQL4KBT2ZI) (dec_false fact6EVY6IRW2HWQ) (dec_true fact6U3SZFLWTUFJ) (dec_false factJCXNQRCUBGHZ) (dec_true factQJFGITBYUTE4) (dec_true factU2JY2WE5RFLM) (dec_false factIU4YFXXH6U7L) (dec_false factTWAKTCZLRJNG) (dec_false factBLVDATCBO5H3) (dec_false fact2YJBAKG3YAU3) (dec_false factE5T36TLMD4YB) (dec_true fact5GEX3YHSXK4C) (dec_false fact4V4URJ5EPVZ5) (dec_false factU2PQHTE7NNHV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, factTFI5TSAVUEBT, realises243⟩
-- 00000000000111100000100: open-extension(sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨factGE3LAHOASF4P, fact7JGVCGXSLVGY, factHWEORNN2F5W4, factCYGPIASMQIMJ, factP22QBNNGHEBU, factJQ43IX72LITW, fact73YVHQWT66HE, factRQ5YJWAIZNPA, factJA7HUL4DO6D4, factBUQESHVDB6XT, fact24G3L6OOE6QV, factL7ICDBDRGJLC, factJOAF5FP3YJRN, factUNZIGQGXQVWM, factI3KA7BL4IJII, factHPIB3JONBBOA, fact3AZOAZTRIPIA, factV2MKHF2BCVDY, factNRA7KZYAS2BE, factERXMHA6TTE7Z, factW36ESTNWU4FN, factKMUZTVBUVTTA, factZTIUCYZZ7BCH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  Core.mk_realises 1079296 (dec_false factGE3LAHOASF4P) (dec_false fact7JGVCGXSLVGY) (dec_false factHWEORNN2F5W4) (dec_false factCYGPIASMQIMJ) (dec_false factP22QBNNGHEBU) (dec_false factJQ43IX72LITW) (dec_false fact73YVHQWT66HE) (dec_false factRQ5YJWAIZNPA) (dec_false factJA7HUL4DO6D4) (dec_false factBUQESHVDB6XT) (dec_false fact24G3L6OOE6QV) (dec_true factL7ICDBDRGJLC) (dec_true factJOAF5FP3YJRN) (dec_true factUNZIGQGXQVWM) (dec_true factI3KA7BL4IJII) (dec_false factHPIB3JONBBOA) (dec_false fact3AZOAZTRIPIA) (dec_false factV2MKHF2BCVDY) (dec_false factNRA7KZYAS2BE) (dec_false factERXMHA6TTE7Z) (dec_true factW36ESTNWU4FN) (dec_false factKMUZTVBUVTTA) (dec_false factZTIUCYZZ7BCH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, factBHZ7BGKMETSR, realises253⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨factN5BZUHMAKYH6, factCRQVBIHPU3QX, factUPCZNMHID32E, factIZ5MJR2RRYRF, factA4VMRKL5SYEN, factVO4GMTX2GDGR, factSB4GZ4ZH4PXZ, factBMEERF2ZZB4X, factGBW2ZWIXMVGN, factB6A5UCLKVDC5, factC3ZALOTBJ7L4, factJOH4ZJCSKFOK, factEBRLPHAY2YWR, factPKNG2DEPW3GD, factB26AXJTDNDPN, factAZ646EP6KQD6, factN7CMV3SUVWOS, fact63EYV7LA7R2H, factXZWHI3IRHFEC, fact4XT6Y24OLXPE, factIHLONTJAQXE4, factFBMGXQ2BHDTA, fact2EELFZFXZENZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false factN5BZUHMAKYH6) (dec_false factCRQVBIHPU3QX) (dec_false factUPCZNMHID32E) (dec_false factIZ5MJR2RRYRF) (dec_false factA4VMRKL5SYEN) (dec_false factVO4GMTX2GDGR) (dec_false factSB4GZ4ZH4PXZ) (dec_false factBMEERF2ZZB4X) (dec_true factGBW2ZWIXMVGN) (dec_true factB6A5UCLKVDC5) (dec_true factC3ZALOTBJ7L4) (dec_true factJOH4ZJCSKFOK) (dec_true factEBRLPHAY2YWR) (dec_true factPKNG2DEPW3GD) (dec_true factB26AXJTDNDPN) (dec_false factAZ646EP6KQD6) (dec_false factN7CMV3SUVWOS) (dec_false fact63EYV7LA7R2H) (dec_false factXZWHI3IRHFEC) (dec_false fact4XT6Y24OLXPE) (dec_true factIHLONTJAQXE4) (dec_false factFBMGXQ2BHDTA) (dec_false fact2EELFZFXZENZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact3XFORNDFI45D, realises261⟩
-- 00000000000101110000100: sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness295 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨factW4P7MW67YTP7, factLMFPDULP4OT6, fact2GT5OE5SLNUA, factQCZGXHD7VG6J, fact6KM4HLLIPETM, factHSGFSSEG3NPB, factZWMPZVVVWDPU, factN6EZXD52DFSH, factXPBTCNZYTAGH, fact5L2IFYIPKEPU, factT7R3SI5KFTHF, factTFRJKNGQ6W4M, factY3SSRDY5HALE, fact5CRLLX5XFAQ5, factISY52RTBE5D3, factEKWPE4OPQ26X, factYT6GNUL65OYO, factBRYQE3SYNOZ6, factSBUIR6VMLQ5K, factASZV7WIXULLV, factPIBK6RW7EITU, factER7NLYN446V5, factHWDNVA7QCANV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises295 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  Core.mk_realises 1107968 (dec_false factW4P7MW67YTP7) (dec_false factLMFPDULP4OT6) (dec_false fact2GT5OE5SLNUA) (dec_false factQCZGXHD7VG6J) (dec_false fact6KM4HLLIPETM) (dec_false factHSGFSSEG3NPB) (dec_false factZWMPZVVVWDPU) (dec_false factN6EZXD52DFSH) (dec_false factXPBTCNZYTAGH) (dec_false fact5L2IFYIPKEPU) (dec_false factT7R3SI5KFTHF) (dec_true factTFRJKNGQ6W4M) (dec_false factY3SSRDY5HALE) (dec_true fact5CRLLX5XFAQ5) (dec_true factISY52RTBE5D3) (dec_true factEKWPE4OPQ26X) (dec_false factYT6GNUL65OYO) (dec_false factBRYQE3SYNOZ6) (dec_false factSBUIR6VMLQ5K) (dec_false factASZV7WIXULLV) (dec_true factPIBK6RW7EITU) (dec_false factER7NLYN446V5) (dec_false factHWDNVA7QCANV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, factRS7X4TVJPD2F, realises295⟩
-- 00000000000111110000100: open-extension(sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness305 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact4I5XKHI7JYTB, factXEH6S3D5CLEO, factFYXZBLH2QAWV, factEZMSBYSIPWQY, factQ3VOOYGEPACH, factSDVLWC3KFZ4K, factPN7NI726WNRZ, factNKZ5VH2DOXWS, factBPCJFP6RXK2C, factWMPWLS7L2UV2, factFVLPLPE7ZS5M, fact7CWIP2UEWC3F, factJX7YNPB6ZVD6, factQGXXQSZJR5HF, factR7BNIRT3LW4A, factR77YCAXCUCSO, factGTYJVYDAOKYJ, factMKQ4RATDPHJM, factBJDHDYLTOY7E, factSKA3KXZHU34G, fact3R4F6D4EQFJE, factYB4VPFBCTHIW, fact2CZRFLJASW5A⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises305 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  Core.mk_realises 1112064 (dec_false fact4I5XKHI7JYTB) (dec_false factXEH6S3D5CLEO) (dec_false factFYXZBLH2QAWV) (dec_false factEZMSBYSIPWQY) (dec_false factQ3VOOYGEPACH) (dec_false factSDVLWC3KFZ4K) (dec_false factPN7NI726WNRZ) (dec_false factNKZ5VH2DOXWS) (dec_false factBPCJFP6RXK2C) (dec_false factWMPWLS7L2UV2) (dec_false factFVLPLPE7ZS5M) (dec_true fact7CWIP2UEWC3F) (dec_true factJX7YNPB6ZVD6) (dec_true factQGXXQSZJR5HF) (dec_true factR7BNIRT3LW4A) (dec_true factR77YCAXCUCSO) (dec_false factGTYJVYDAOKYJ) (dec_false factMKQ4RATDPHJM) (dec_false factBJDHDYLTOY7E) (dec_false factSKA3KXZHU34G) (dec_true fact3R4F6D4EQFJE) (dec_false factYB4VPFBCTHIW) (dec_false fact2CZRFLJASW5A)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, factIKNIIIZ2V5PB, realises305⟩
-- 10000000000111110000100: open-extension(sum(omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness306 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨factXQIPEDPE7YS2, factRDJ2E6YMTCYW, factDRAJ5ZEY6PMY, factMBS7YS6XIOP2, fact77I4DDWZBD3K, factQSF3LWDY34B5, fact3Q5D2CL3I33U, fact77242VCEIBOW, factVWRLT5N3AJGW, factAJFIB4XCT5HJ, fact2CJPMRRAMY5B, fact2OQNDSMOXHGQ, factEVLUODX43LVS, fact6FASWJDGSOFE, factCPJFL6E2YVZL, fact5L43B3T7TIN6, factHNIJTNXJTFKV, factGZUKK45GIEJE, factGCEZTQUIVLAB, factRQVLLZNN7FYA, factXZE7MJPNYE3R, fact4PBTIAIDBOBQ, fact55HFBRTPTQCS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises306 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  Core.mk_realises 1112065 (dec_true factXQIPEDPE7YS2) (dec_false factRDJ2E6YMTCYW) (dec_false factDRAJ5ZEY6PMY) (dec_false factMBS7YS6XIOP2) (dec_false fact77I4DDWZBD3K) (dec_false factQSF3LWDY34B5) (dec_false fact3Q5D2CL3I33U) (dec_false fact77242VCEIBOW) (dec_false factVWRLT5N3AJGW) (dec_false factAJFIB4XCT5HJ) (dec_false fact2CJPMRRAMY5B) (dec_true fact2OQNDSMOXHGQ) (dec_true factEVLUODX43LVS) (dec_true fact6FASWJDGSOFE) (dec_true factCPJFL6E2YVZL) (dec_true fact5L43B3T7TIN6) (dec_false factHNIJTNXJTFKV) (dec_false factGZUKK45GIEJE) (dec_false factGCEZTQUIVLAB) (dec_false factRQVLLZNN7FYA) (dec_true factXZE7MJPNYE3R) (dec_false fact4PBTIAIDBOBQ) (dec_false fact55HFBRTPTQCS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, factKDY4HMCPBKMS, realises306⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact6F6J6JZSVZNJ, factEGWM5H3CQ7XQ, factCJJRREHAMV2K, fact56K77NZ5TWXH, factDS6WN7KDY6BW, factRWL4HVB5C7LN, factFJ7NPNTTFHMO, factJ4HFL6TPUYJF, factOMFZJ7V2IPG6, fact57RGLBL4UHIQ, factDCKJNHGJ4DPY, factLQPO6PW5G652, factZNJLN2USSUQ6, factGUAF5TM4ODYQ, factDLX2VYLSP63D, factEGHTWY4GJQLO, factWFT7I75AKPNB, factQZHWN34JATVB, factK5ODA5QPYDOQ, factO44UQDQHC2VT, fact5WPCONXWW4GT, factDNF5CXUYJYG2, factVHKVIMWVGPCG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact6F6J6JZSVZNJ) (dec_false factEGWM5H3CQ7XQ) (dec_false factCJJRREHAMV2K) (dec_false fact56K77NZ5TWXH) (dec_false factDS6WN7KDY6BW) (dec_false factRWL4HVB5C7LN) (dec_false factFJ7NPNTTFHMO) (dec_false factJ4HFL6TPUYJF) (dec_true factOMFZJ7V2IPG6) (dec_true fact57RGLBL4UHIQ) (dec_true factDCKJNHGJ4DPY) (dec_true factLQPO6PW5G652) (dec_true factZNJLN2USSUQ6) (dec_true factGUAF5TM4ODYQ) (dec_true factDLX2VYLSP63D) (dec_true factEGHTWY4GJQLO) (dec_false factWFT7I75AKPNB) (dec_false factQZHWN34JATVB) (dec_false factK5ODA5QPYDOQ) (dec_false factO44UQDQHC2VT) (dec_true fact5WPCONXWW4GT) (dec_false factDNF5CXUYJYG2) (dec_false factVHKVIMWVGPCG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact44XHDKJNMJFA, realises313⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.factAER4B2GV6IA7, factIISJKHH6G5NM, fact6EKGK7HT7UXJ, factSSI6FGLDTK7C, Shared01.factHFPDLXIC3R3T, Shared01.factH3GS6VUCIV37, Shared01.factIXSEOE6MJZXG, Shared01.factF2A6GDC5YBWD, Shared01.fact47D3NHNIEG5F, Shared01.factFBEZGM2RPWQ4, Shared01.factDEFOUBQ3RRX2, Shared01.factNT64S4WVW5P2, fact2LFJVXARXPNP, Shared01.factPOP2CVL4J7H6, Shared01.factCH2EABP2ZFLM, Shared01.factYU3KJ2NVYWCH, Shared01.factXLI4X7MYQTOX, factUN4QBLDWO2JA, Shared01.factB6LT54R4IE4N, Shared01.factKJFBZP7PGJEO, Shared01.fact7XTJBD75BRJR, Shared01.factGL3VM3FXOBW7, Shared01.fact2F4YM2FTDZ73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true Shared01.factAER4B2GV6IA7) (dec_false factIISJKHH6G5NM) (dec_false fact6EKGK7HT7UXJ) (dec_false factSSI6FGLDTK7C) (dec_false Shared01.factHFPDLXIC3R3T) (dec_false Shared01.factH3GS6VUCIV37) (dec_false Shared01.factIXSEOE6MJZXG) (dec_false Shared01.factF2A6GDC5YBWD) (dec_false Shared01.fact47D3NHNIEG5F) (dec_false Shared01.factFBEZGM2RPWQ4) (dec_false Shared01.factDEFOUBQ3RRX2) (dec_false Shared01.factNT64S4WVW5P2) (dec_false fact2LFJVXARXPNP) (dec_false Shared01.factPOP2CVL4J7H6) (dec_false Shared01.factCH2EABP2ZFLM) (dec_true Shared01.factYU3KJ2NVYWCH) (dec_false Shared01.factXLI4X7MYQTOX) (dec_false factUN4QBLDWO2JA) (dec_false Shared01.factB6LT54R4IE4N) (dec_false Shared01.factKJFBZP7PGJEO) (dec_true Shared01.fact7XTJBD75BRJR) (dec_true Shared01.factGL3VM3FXOBW7) (dec_false Shared01.fact2F4YM2FTDZ73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.factVBSMZPWQBY27, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared01.fact7TGEBXJHSUTJ, fact5UNIZDAK3V6J, factVYDHQF7KH4ZZ, factWYLUWEFBYH2P, Shared01.factWP3YOW3RQF76, Shared01.fact6V55XE56SQDR, Shared01.fact3QTKQLUIMRZD, Shared01.factS2XMUNSUPY63, Shared01.factEABLZUX7JIBW, Shared01.factUXN4GDJCNTNT, Shared01.fact67347AAINI2V, Shared01.factVOL5HTOIENZK, factXTUSTECLPFN4, Shared01.factGZTJADG2JWUC, Shared01.factLD54NEYZ3DRA, Shared01.factRQSZOFVPM6KQ, Shared01.factMVJKWVTNU7JM, fact3ZEG4FQVX2TU, Shared01.fact7B4YRMKL26SK, Shared01.factXLMXYN5FH5TD, Shared01.fact63LQWO463SS5, Shared01.factUTSI7DBDWSO7, Shared01.factIGKLJJP6VX2E⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false Shared01.fact7TGEBXJHSUTJ) (dec_false fact5UNIZDAK3V6J) (dec_false factVYDHQF7KH4ZZ) (dec_false factWYLUWEFBYH2P) (dec_true Shared01.factWP3YOW3RQF76) (dec_false Shared01.fact6V55XE56SQDR) (dec_false Shared01.fact3QTKQLUIMRZD) (dec_false Shared01.factS2XMUNSUPY63) (dec_false Shared01.factEABLZUX7JIBW) (dec_false Shared01.factUXN4GDJCNTNT) (dec_false Shared01.fact67347AAINI2V) (dec_false Shared01.factVOL5HTOIENZK) (dec_false factXTUSTECLPFN4) (dec_false Shared01.factGZTJADG2JWUC) (dec_false Shared01.factLD54NEYZ3DRA) (dec_true Shared01.factRQSZOFVPM6KQ) (dec_false Shared01.factMVJKWVTNU7JM) (dec_false fact3ZEG4FQVX2TU) (dec_false Shared01.fact7B4YRMKL26SK) (dec_false Shared01.factXLMXYN5FH5TD) (dec_true Shared01.fact63LQWO463SS5) (dec_true Shared01.factUTSI7DBDWSO7) (dec_false Shared01.factIGKLJJP6VX2E)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared01.factIFLZBYXGCCXU, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨factMX2MQXQ7OT7Y, fact3TQZKCRIER32, factAXPD66M3MTU5, factFA3ZLNH7QXPJ, factO2IMV2LO7WFD, fact4H4MWDJMSO3A, factXBCDSVD5627A, fact3N7BTMY46OLT, factLMWBSL2TOMIV, factM26BAS5QGR3H, fact4SHQA3ZWK4LX, factSCR4AMKVQBRK, factYJUU3RYU5ICO, fact2GEYYVYNCEWR, factI7D6JEZYTVWP, factZ6ZPDQIVVYML, factQ5ZCHA7LANDK, factXS7BXAGV3Z5A, factMTEURDZRZOGB, factXIFTNFH4OSUF, factBJPKA2WDVSNP, fact4LXYJMNBNAUK, factNHKN7BVCA3VY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true factMX2MQXQ7OT7Y) (dec_false fact3TQZKCRIER32) (dec_false factAXPD66M3MTU5) (dec_false factFA3ZLNH7QXPJ) (dec_true factO2IMV2LO7WFD) (dec_false fact4H4MWDJMSO3A) (dec_false factXBCDSVD5627A) (dec_false fact3N7BTMY46OLT) (dec_false factLMWBSL2TOMIV) (dec_false factM26BAS5QGR3H) (dec_false fact4SHQA3ZWK4LX) (dec_false factSCR4AMKVQBRK) (dec_false factYJUU3RYU5ICO) (dec_false fact2GEYYVYNCEWR) (dec_false factI7D6JEZYTVWP) (dec_true factZ6ZPDQIVVYML) (dec_false factQ5ZCHA7LANDK) (dec_false factXS7BXAGV3Z5A) (dec_false factMTEURDZRZOGB) (dec_false factXIFTNFH4OSUF) (dec_true factBJPKA2WDVSNP) (dec_true fact4LXYJMNBNAUK) (dec_false factNHKN7BVCA3VY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, factQH6HZHBNLGG4, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared01.factBMFZXTJTM7ZI, factBRALFAG7TJZ3, factY3DITNJXP25S, factYFA55ARMZUD5, Shared01.factN75U4AZUOX33, Shared01.factHDXP76TVWTPD, Shared01.factMXUGZYXKTHNW, Shared01.factYN6UMZEJR62F, Shared01.fact6OF7UUE4C7VZ, Shared01.fact6BWDOTBEVYTT, Shared01.factWF7EFJXODDFG, Shared01.fact5PENWMA2KCLR, fact3D4QMRODYNA3, Shared01.factKNGXHQFABUX6, Shared01.fact5QGQJ62LWKRK, Shared01.factSKS4INATYGNT, Shared01.factPJ4TB5NXSXKX, fact2NBOZ6YNINIW, Shared01.factRNS32D3DZ42S, Shared01.fact5OL4WL3DPFB5, Shared01.fact55YIGDAAVM4G, Shared01.factNLNXV7FQAWI7, Shared01.factSIZFMEGNLOZJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true Shared01.factBMFZXTJTM7ZI) (dec_true factBRALFAG7TJZ3) (dec_false factY3DITNJXP25S) (dec_false factYFA55ARMZUD5) (dec_true Shared01.factN75U4AZUOX33) (dec_false Shared01.factHDXP76TVWTPD) (dec_false Shared01.factMXUGZYXKTHNW) (dec_false Shared01.factYN6UMZEJR62F) (dec_false Shared01.fact6OF7UUE4C7VZ) (dec_false Shared01.fact6BWDOTBEVYTT) (dec_false Shared01.factWF7EFJXODDFG) (dec_false Shared01.fact5PENWMA2KCLR) (dec_false fact3D4QMRODYNA3) (dec_false Shared01.factKNGXHQFABUX6) (dec_false Shared01.fact5QGQJ62LWKRK) (dec_true Shared01.factSKS4INATYGNT) (dec_false Shared01.factPJ4TB5NXSXKX) (dec_false fact2NBOZ6YNINIW) (dec_false Shared01.factRNS32D3DZ42S) (dec_false Shared01.fact5OL4WL3DPFB5) (dec_true Shared01.fact55YIGDAAVM4G) (dec_true Shared01.factNLNXV7FQAWI7) (dec_false Shared01.factSIZFMEGNLOZJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, Shared01.factB2DFZNCDBHDP, realises375⟩
-- 11001000000101010000110: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness391 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨factBQRRUQ65RSH3, factRHGV2KES6T5D, fact4H222NM3XUWS, factFZBLDKHZNPSN, fact3ECBEKYBYJKU, fact3US5H2JG7U6J, factW7QOIWTHB6F3, factYWQIMJXUSQ3Y, factWV7WUOMVWQNM, factUSZVL337QQCW, factTEZIR5PPQXJU, factRDVG5QSJAP3N, factKVY5QBYSXIUF, factHKZSSVAMQ2O7, factTE2PGVPGESCD, factXQH52SUI4CSW, factCRYBGPDLO6WH, factQJG5D5ECIECV, factBMDFLXHPK7VX, factDG5UEV5DQSC7, factBSZUF44F3JVG, factLF36VIMH25IY, factRATVGOHHUVT5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises391 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  Core.mk_realises 3188755 (dec_true factBQRRUQ65RSH3) (dec_true factRHGV2KES6T5D) (dec_false fact4H222NM3XUWS) (dec_false factFZBLDKHZNPSN) (dec_true fact3ECBEKYBYJKU) (dec_false fact3US5H2JG7U6J) (dec_false factW7QOIWTHB6F3) (dec_false factYWQIMJXUSQ3Y) (dec_false factWV7WUOMVWQNM) (dec_false factUSZVL337QQCW) (dec_false factTEZIR5PPQXJU) (dec_true factRDVG5QSJAP3N) (dec_false factKVY5QBYSXIUF) (dec_true factHKZSSVAMQ2O7) (dec_false factTE2PGVPGESCD) (dec_true factXQH52SUI4CSW) (dec_false factCRYBGPDLO6WH) (dec_false factQJG5D5ECIECV) (dec_false factBMDFLXHPK7VX) (dec_false factDG5UEV5DQSC7) (dec_true factBSZUF44F3JVG) (dec_true factLF36VIMH25IY) (dec_false factRATVGOHHUVT5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow391 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, factMWZOY7MFKFRE, realises391⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨Shared01.factEM3VXR34ZA7D, factU52DZ3NTEDQ5, factYFMXSQUSZKZH, fact6SJ4PEZHUG2H, Shared01.factXESWNDDK5WXH, Shared01.fact3LCA7H3HAH3I, Shared01.factJ67Q2VDGOPHG, Shared01.fact7E2I2T6UJUR5, Shared01.fact33NZFJM2E77W, Shared01.factMHMZIYQVINX7, Shared01.factPEECMDFUQNMK, Shared01.factTLVE4AMGC3ZC, fact73DTAU5NNIE2, Shared01.factNOZ5GZ4QDWE4, Shared01.factJ2AHT4YCJGX5, Shared01.fact4AJX7ZBZHODT, Shared01.factKH7OMEH7OEYW, factHE43PBOHDDGV, Shared01.factZTCJ2T2VMF7T, Shared01.factGXIHIUXOJ2O7, Shared01.fact4E5UZGCZF2Q5, Shared01.factWXPSPHEEAPQO, Shared01.factEF4NCNKXU6MH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false Shared01.factEM3VXR34ZA7D) (dec_false factU52DZ3NTEDQ5) (dec_false factYFMXSQUSZKZH) (dec_false fact6SJ4PEZHUG2H) (dec_false Shared01.factXESWNDDK5WXH) (dec_false Shared01.fact3LCA7H3HAH3I) (dec_false Shared01.factJ67Q2VDGOPHG) (dec_false Shared01.fact7E2I2T6UJUR5) (dec_false Shared01.fact33NZFJM2E77W) (dec_false Shared01.factMHMZIYQVINX7) (dec_false Shared01.factPEECMDFUQNMK) (dec_false Shared01.factTLVE4AMGC3ZC) (dec_false fact73DTAU5NNIE2) (dec_false Shared01.factNOZ5GZ4QDWE4) (dec_false Shared01.factJ2AHT4YCJGX5) (dec_false Shared01.fact4AJX7ZBZHODT) (dec_false Shared01.factKH7OMEH7OEYW) (dec_false factHE43PBOHDDGV) (dec_false Shared01.factZTCJ2T2VMF7T) (dec_true Shared01.factGXIHIUXOJ2O7) (dec_true Shared01.fact4E5UZGCZF2Q5) (dec_true Shared01.factWXPSPHEEAPQO) (dec_false Shared01.factEF4NCNKXU6MH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared01.factSVW6IMLFER2G, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared01.fact4FZSWUBISRED, factQHTLDD7WUFNN, factGLMZVZQ32D54, factKTLRBTMKW7OF, Shared01.fact764EJKYWNGDY, Shared01.factAX4WFQJ3WR57, Shared01.factW2SHF7BGHRWL, Shared01.factXLNR5QN3IO7Y, Shared01.factXRGR2VBYL56F, Shared01.factBCFWFCUXNCQA, Shared01.fact3SEBVG3HUCX3, Shared01.factNY7OYRZBMLVS, fact2LXG5B7KQXIN, Shared01.factGH4LDDMNPJ4G, Shared01.fact2SLBKIIV6RLK, Shared01.factZRUEX23ZVW7R, Shared01.factEEECCXQS4NOV, fact5Q2DFNWNDVIY, Shared01.fact4CSSIKBAKXJJ, Shared01.factCYJA6QDD5FID, Shared01.factOGFJB7NVUCOR, Shared01.factIYDDENPJU656, factATXVSYWW2BBS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false Shared01.fact4FZSWUBISRED) (dec_false factQHTLDD7WUFNN) (dec_false factGLMZVZQ32D54) (dec_false factKTLRBTMKW7OF) (dec_true Shared01.fact764EJKYWNGDY) (dec_false Shared01.factAX4WFQJ3WR57) (dec_false Shared01.factW2SHF7BGHRWL) (dec_false Shared01.factXLNR5QN3IO7Y) (dec_false Shared01.factXRGR2VBYL56F) (dec_false Shared01.factBCFWFCUXNCQA) (dec_false Shared01.fact3SEBVG3HUCX3) (dec_false Shared01.factNY7OYRZBMLVS) (dec_false fact2LXG5B7KQXIN) (dec_false Shared01.factGH4LDDMNPJ4G) (dec_false Shared01.fact2SLBKIIV6RLK) (dec_false Shared01.factZRUEX23ZVW7R) (dec_false Shared01.factEEECCXQS4NOV) (dec_false fact5Q2DFNWNDVIY) (dec_false Shared01.fact4CSSIKBAKXJJ) (dec_true Shared01.factCYJA6QDD5FID) (dec_true Shared01.factOGFJB7NVUCOR) (dec_true Shared01.factIYDDENPJU656) (dec_false factATXVSYWW2BBS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared01.factQ6GQ6CHBZ23N, realises422⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨factLWE4MQSDAFIH, factZKNP547HV23W, fact65P3U6FD4TYF, factGZGT5DYFW5BG, factHCD6F7HNO55X, factPAS242XDSQVE, factSASITDJP73UD, fact2ZFB3HZAHOSQ, factTYN3RBBHZ7DS, factICCLXWFUB3TY, factRCZMAC5O6UX7, factLZS62VIOCHBZ, factAJXRKS2ID524, factDG5MKA6REXXI, fact2VQYM7JLJ6DF, fact6TBFTWYCDLOD, factWWO2IBT25BWA, factSQTSF7RDG2B4, factTBC5BFR4U4MJ, factEZHCXHM6QW5I, factIAEJFX7YA4VY, factGG6CXAAAV7KE, factRO77JZIVLVMP⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false factLWE4MQSDAFIH) (dec_false factZKNP547HV23W) (dec_false fact65P3U6FD4TYF) (dec_false factGZGT5DYFW5BG) (dec_false factHCD6F7HNO55X) (dec_false factPAS242XDSQVE) (dec_false factSASITDJP73UD) (dec_false fact2ZFB3HZAHOSQ) (dec_false factTYN3RBBHZ7DS) (dec_false factICCLXWFUB3TY) (dec_false factRCZMAC5O6UX7) (dec_true factLZS62VIOCHBZ) (dec_true factAJXRKS2ID524) (dec_true factDG5MKA6REXXI) (dec_true fact2VQYM7JLJ6DF) (dec_false fact6TBFTWYCDLOD) (dec_false factWWO2IBT25BWA) (dec_false factSQTSF7RDG2B4) (dec_false factTBC5BFR4U4MJ) (dec_true factEZHCXHM6QW5I) (dec_true factIAEJFX7YA4VY) (dec_true factGG6CXAAAV7KE) (dec_false factRO77JZIVLVMP)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, factGOES6LZKXDPN, realises444⟩
-- 00000000000111111001110: sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness488 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact4RCEPCACMG3W, factQQZ7KDCWGRY6, factQDX7Q2VB62OR, factOLDVAMSVTENR, fact5N47WBZS7ECS, factWC64HWMGPJNX, fact2QNR4GGNNEMA, fact7DO5GQQ4JLSI, factSYMP3QPFBNMA, factYGJPJOSBQEXP, factNMML3ZYUYJEH, factSOREJMHKFLPE, factKZWLBFZIEDQ4, factWX3DHYMTXFYZ, factUSLCFZFDEQW6, factMMF4NNWLWGQG, factXXGEHEOR5SCG, factP7IBBQD7KYV6, factNBUNIBC3MM6T, factYE6S2A2ZLKCF, factCDFXRWEC4L7P, factQFCLECQMJXM7, fact7EE7IOGWKGLD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises488 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  Core.mk_realises 3799040 (dec_false fact4RCEPCACMG3W) (dec_false factQQZ7KDCWGRY6) (dec_false factQDX7Q2VB62OR) (dec_false factOLDVAMSVTENR) (dec_false fact5N47WBZS7ECS) (dec_false factWC64HWMGPJNX) (dec_false fact2QNR4GGNNEMA) (dec_false fact7DO5GQQ4JLSI) (dec_false factSYMP3QPFBNMA) (dec_false factYGJPJOSBQEXP) (dec_false factNMML3ZYUYJEH) (dec_true factSOREJMHKFLPE) (dec_true factKZWLBFZIEDQ4) (dec_true factWX3DHYMTXFYZ) (dec_true factUSLCFZFDEQW6) (dec_true factMMF4NNWLWGQG) (dec_true factXXGEHEOR5SCG) (dec_false factP7IBBQD7KYV6) (dec_false factNBUNIBC3MM6T) (dec_true factYE6S2A2ZLKCF) (dec_true factCDFXRWEC4L7P) (dec_true factQFCLECQMJXM7) (dec_false fact7EE7IOGWKGLD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow488 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact7E7O2WKNC7EC, realises488⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.factP35IATEOFKZ4, Shared01.factLT2RHRR3UZ6N, Shared01.factN5RRKMNKVNC2, Shared01.factPP4DCR6JVPTU, Shared01.fact27TDNXPPR4MO, Shared01.factMB6ZOLBFEHP5, Shared01.factPKHYLA6FDYVU, factIVG27VEAHYGL, factLMUEYF3PJ7TK, factNCOZONTJGHMU, factEAZVWD64WIA5, factBYQIL6FAB2W5, factXS4EHDVPACVB, factAZ4V2I76WQUY, factS4WG2KMU2GX3, Shared01.fact3IB6TK5RS2WB, factY3MKSFYZXSZT, Shared01.factULSZPPR6MMVE, factUPZV6KDKFOVW, Shared01.factAMJUTE6MUS3Z, Shared01.factAG73E2CFQWVI, Shared01.factDOYPIE7PJQHU, factYT75OQXDJE66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared01.factP35IATEOFKZ4) (dec_false Shared01.factLT2RHRR3UZ6N) (dec_false Shared01.factN5RRKMNKVNC2) (dec_false Shared01.factPP4DCR6JVPTU) (dec_false Shared01.fact27TDNXPPR4MO) (dec_false Shared01.factMB6ZOLBFEHP5) (dec_false Shared01.factPKHYLA6FDYVU) (dec_false factIVG27VEAHYGL) (dec_true factLMUEYF3PJ7TK) (dec_true factNCOZONTJGHMU) (dec_true factEAZVWD64WIA5) (dec_true factBYQIL6FAB2W5) (dec_true factXS4EHDVPACVB) (dec_true factAZ4V2I76WQUY) (dec_true factS4WG2KMU2GX3) (dec_true Shared01.fact3IB6TK5RS2WB) (dec_true factY3MKSFYZXSZT) (dec_false Shared01.factULSZPPR6MMVE) (dec_false factUPZV6KDKFOVW) (dec_true Shared01.factAMJUTE6MUS3Z) (dec_true Shared01.factAG73E2CFQWVI) (dec_true Shared01.factDOYPIE7PJQHU) (dec_false factYT75OQXDJE66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.factVHPWYY3JSZ6I, realises496⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨Shared01.factRVIXAB7E52IA, factZ63PGNWUFEM7, factSVSMST3U2EMB, factBLY4LO4QNVRE, Shared01.factBT3FACMDXMZG, Shared01.fact4INRMMQHL2ZY, Shared01.factVZPLFPDUJGWW, Shared01.factILON4MALWME2, Shared01.factYQP7NWIIGY2E, Shared01.factQ5MW3EW6SHY3, Shared01.fact5YUXD6D3YJ2V, Shared01.fact3I74XNB4WKHB, Shared01.factL5CVPAYGZJKB, Shared01.factZRXMGGHXAQXV, Shared01.factV3QEXNXTCQJ5, Shared01.factGLR4UR2JVF4T, Shared01.factOPBZWJVVHPRK, factY6NRXILVDMSN, Shared01.factD2ORY6UDLR3R, Shared01.factBA6DCXIX4CTX, Shared01.factSVUZURJPP246, Shared01.factFLWNQSGI4SUJ, factUX7SXTSDD7XZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true Shared01.factRVIXAB7E52IA) (dec_true factZ63PGNWUFEM7) (dec_false factSVSMST3U2EMB) (dec_false factBLY4LO4QNVRE) (dec_true Shared01.factBT3FACMDXMZG) (dec_true Shared01.fact4INRMMQHL2ZY) (dec_false Shared01.factVZPLFPDUJGWW) (dec_false Shared01.factILON4MALWME2) (dec_false Shared01.factYQP7NWIIGY2E) (dec_false Shared01.factQ5MW3EW6SHY3) (dec_false Shared01.fact5YUXD6D3YJ2V) (dec_false Shared01.fact3I74XNB4WKHB) (dec_false Shared01.factL5CVPAYGZJKB) (dec_false Shared01.factZRXMGGHXAQXV) (dec_false Shared01.factV3QEXNXTCQJ5) (dec_false Shared01.factGLR4UR2JVF4T) (dec_false Shared01.factOPBZWJVVHPRK) (dec_false factY6NRXILVDMSN) (dec_false Shared01.factD2ORY6UDLR3R) (dec_false Shared01.factBA6DCXIX4CTX) (dec_false Shared01.factSVUZURJPP246) (dec_false Shared01.factFLWNQSGI4SUJ) (dec_true factUX7SXTSDD7XZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, Shared01.factXSDLMWECETYK, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨factFHDIQ327DCKL, factN2XN6ZII3T4K, factT5TAPHHZGP4X, factBU63RB4AXXHM, factK7DFGIA3SFWU, fact7CM7CLXC6ZIG, factOHARB6Q3Q6BW, factG3MHYZBSPGU2, fact2T3X4AMWTZ4B, factMX2ILYSOV2HQ, factVOAW3VQJQ3YW, factB2QP3ZVT3CXP, factZJWPFP5R7GL4, factF5PMBO6RCLOA, factIWJK427C7IE7, fact6CUYTDFY7D2J, factCS4QUELN636I, factKX2Q5R3NFODS, factBDQDHYOFAVCI, factOBCWBCWX42WZ, fact5SHZCZSTBKMP, factNIASEO22RUSH, fact5EGN5MN2CXYB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false factFHDIQ327DCKL) (dec_false factN2XN6ZII3T4K) (dec_false factT5TAPHHZGP4X) (dec_false factBU63RB4AXXHM) (dec_true factK7DFGIA3SFWU) (dec_true fact7CM7CLXC6ZIG) (dec_false factOHARB6Q3Q6BW) (dec_false factG3MHYZBSPGU2) (dec_false fact2T3X4AMWTZ4B) (dec_false factMX2ILYSOV2HQ) (dec_false factVOAW3VQJQ3YW) (dec_false factB2QP3ZVT3CXP) (dec_true factZJWPFP5R7GL4) (dec_false factF5PMBO6RCLOA) (dec_false factIWJK427C7IE7) (dec_false fact6CUYTDFY7D2J) (dec_false factCS4QUELN636I) (dec_false factKX2Q5R3NFODS) (dec_false factBDQDHYOFAVCI) (dec_false factOBCWBCWX42WZ) (dec_false fact5SHZCZSTBKMP) (dec_false factNIASEO22RUSH) (dec_true fact5EGN5MN2CXYB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, factTYWLHY2CW555, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨factLZXNGZIDYCQH, factJ3AY2G6W7AQA, factUVKO5ZGE35X4, factPWZQDHX5IAY5, factMJEUSPIH4WC7, factSNU66P2K4TW3, factSPAC3266ZVEP, factNCYETWNJ435Q, factSRJW63IGVGPZ, factU4HILU23S4AO, factHMOAQLTKZ6VE, factFB3OTKDBC2ZX, factWLA25DZA5DKI, factU6VBHYBS6O3A, factVCMJPLZ2NOOC, factY3VUYFQUPWPV, fact66NXERCZWLKK, factEUUV7E4M5QEY, factX75PNTLO4LKB, factEXB446Y3QQ3T, factP3S6GTFDB6RT, factKUD33HGIYS6Y, factMW3733AIL53O⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true factLZXNGZIDYCQH) (dec_false factJ3AY2G6W7AQA) (dec_false factUVKO5ZGE35X4) (dec_false factPWZQDHX5IAY5) (dec_true factMJEUSPIH4WC7) (dec_true factSNU66P2K4TW3) (dec_false factSPAC3266ZVEP) (dec_false factNCYETWNJ435Q) (dec_false factSRJW63IGVGPZ) (dec_false factU4HILU23S4AO) (dec_false factHMOAQLTKZ6VE) (dec_false factFB3OTKDBC2ZX) (dec_true factWLA25DZA5DKI) (dec_false factU6VBHYBS6O3A) (dec_false factVCMJPLZ2NOOC) (dec_false factY3VUYFQUPWPV) (dec_false fact66NXERCZWLKK) (dec_false factEUUV7E4M5QEY) (dec_false factX75PNTLO4LKB) (dec_false factEXB446Y3QQ3T) (dec_false factP3S6GTFDB6RT) (dec_false factKUD33HGIYS6Y) (dec_true factMW3733AIL53O)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, factPD63BEBGNKJG, realises519⟩
-- 00001110000101100000001: sum(omega-one, product(poset-two-zeros, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness557 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) := ⟨factDRXFQ5TFNZRS, factMAZTAQ4RJZOK, factOZ62FN3LTRV5, factLOPATHO2KURM, factHBKKFXMBILBI, factELI2B36NXYLS, fact5HA2AKFAVJGR, factYA36LMQGTXEG, fact7LTUA5LEUEVO, factY7YSJM445MHG, factNPADB22AEYNV, factOUOSERUX3WOI, factNMAA3UXIJWG2, fact7ZNHKCPFLT4G, factD2R6SCH77PG7, factSUHXGC5AE2SL, factZF5U66QY4AJL, factIH4XTQXC54Q2, fact6Y5A5IVI6LST, factPNCEABAOORKU, factJIE2CE4RDRGI, factBSEYZA3AEDW2, factHHUCZVBKVWD3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises557 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  Core.mk_realises 4221040 (dec_false factDRXFQ5TFNZRS) (dec_false factMAZTAQ4RJZOK) (dec_false factOZ62FN3LTRV5) (dec_false factLOPATHO2KURM) (dec_true factHBKKFXMBILBI) (dec_true factELI2B36NXYLS) (dec_true fact5HA2AKFAVJGR) (dec_false factYA36LMQGTXEG) (dec_false fact7LTUA5LEUEVO) (dec_false factY7YSJM445MHG) (dec_false factNPADB22AEYNV) (dec_true factOUOSERUX3WOI) (dec_false factNMAA3UXIJWG2) (dec_true fact7ZNHKCPFLT4G) (dec_true factD2R6SCH77PG7) (dec_false factSUHXGC5AE2SL) (dec_false factZF5U66QY4AJL) (dec_false factIH4XTQXC54Q2) (dec_false fact6Y5A5IVI6LST) (dec_false factPNCEABAOORKU) (dec_false factJIE2CE4RDRGI) (dec_false factBSEYZA3AEDW2) (dec_true factHHUCZVBKVWD3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow557 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))), inferInstance, factIGCW7KAQCZZS, realises557⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨factBVO5L7Y7DVIK, factLKAVCJOBOBVA, factC5WTJQAYTK4G, factP3VZ3EK5IEPA, factJ5F6RR7IG3NU, factNBAE3ZHOMWPF, factXXRMSB2XMJL5, factPEHJ5SWAY525, factF2ZHXLNLNGVN, factHONX4WCZWKAB, factAVEJL2MAMC2B, factY4CPWBPTKIZZ, factCV5UUWKQBCYN, fact3OTLBGTPPYVH, factKGFT7CK6BA7P, factXRJNZTMDJJ74, factSET4M4V3R47F, factH62PY2ATLJFQ, factJTQYGEFKZLKQ, factOYBFLGDDTK43, factP6C4UDYAT5XM, factKQJKYDQ55XM4, factR2EGI5BWFMBT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false factBVO5L7Y7DVIK) (dec_false factLKAVCJOBOBVA) (dec_false factC5WTJQAYTK4G) (dec_false factP3VZ3EK5IEPA) (dec_true factJ5F6RR7IG3NU) (dec_true factNBAE3ZHOMWPF) (dec_true factXXRMSB2XMJL5) (dec_false factPEHJ5SWAY525) (dec_false factF2ZHXLNLNGVN) (dec_false factHONX4WCZWKAB) (dec_false factAVEJL2MAMC2B) (dec_true factY4CPWBPTKIZZ) (dec_true factCV5UUWKQBCYN) (dec_true fact3OTLBGTPPYVH) (dec_true factKGFT7CK6BA7P) (dec_false factXRJNZTMDJJ74) (dec_false factSET4M4V3R47F) (dec_false factH62PY2ATLJFQ) (dec_false factJTQYGEFKZLKQ) (dec_false factOYBFLGDDTK43) (dec_false factP6C4UDYAT5XM) (dec_false factKQJKYDQ55XM4) (dec_true factR2EGI5BWFMBT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, factDAHLO225WCCP, realises570⟩
-- 00000000011111100000001: sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness575 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨factMD7ZIK22ZZ3U, factBPBSSMFQAVHW, factARZSMQVGU44G, factEPDMIDG6TJKO, factQJ4QHMEBV4TK, factEF6255P2LLA4, factH7N5MV4GLVRU, fact3DXK3X5JTA2W, Shared01.factON4AIDLF5MRZ, factKUCCGYAQQIIG, Shared01.fact5BEJMYWQECYM, Shared01.fact6RQNYQ5NFNGY, factQYHLNI5PZJNV, Shared01.fact3CB63VFE6KBP, factJQQTBK2BFIZD, Shared01.factKQZSNKMKI36O, factISIARLK545VU, fact37CUN5VS4P4Z, factHPPP7JOPDZ5Y, factNF5RO7LCUYVF, Shared01.factH4Z5KC2I5UIZ, Shared01.factWLLFJSJEAUTO, factZTDBZ2QX6YVX⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises575 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  Core.mk_realises 4226560 (dec_false factMD7ZIK22ZZ3U) (dec_false factBPBSSMFQAVHW) (dec_false factARZSMQVGU44G) (dec_false factEPDMIDG6TJKO) (dec_false factQJ4QHMEBV4TK) (dec_false factEF6255P2LLA4) (dec_false factH7N5MV4GLVRU) (dec_false fact3DXK3X5JTA2W) (dec_false Shared01.factON4AIDLF5MRZ) (dec_true factKUCCGYAQQIIG) (dec_true Shared01.fact5BEJMYWQECYM) (dec_true Shared01.fact6RQNYQ5NFNGY) (dec_true factQYHLNI5PZJNV) (dec_true Shared01.fact3CB63VFE6KBP) (dec_true factJQQTBK2BFIZD) (dec_false Shared01.factKQZSNKMKI36O) (dec_false factISIARLK545VU) (dec_false fact37CUN5VS4P4Z) (dec_false factHPPP7JOPDZ5Y) (dec_false factNF5RO7LCUYVF) (dec_false Shared01.factH4Z5KC2I5UIZ) (dec_false Shared01.factWLLFJSJEAUTO) (dec_true factZTDBZ2QX6YVX)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow575 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared01.fact6X6DZVGPYBC5, realises575⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨factYXKODF564CKQ, fact3QZYAW7K4ZS5, factJ24F467IYFIF, factDCVFUW62DDKQ, factO347LDC7PCKB, factUNUJASQYWRIU, factKPANGSAHYMVD, fact26XQYB6DM7UN, factYYIWKRWMAL4P, factZUHI3TM4VAB2, factM65OLJXEYSKO, fact44UCLQA7LMIX, fact6GSJEGCVR3TH, fact2U3XMUFEEZ22, factECDVAK5B4FCF, fact7HUGEOOFZTUU, fact6KF232HALYG2, factFDV5SUGVIADN, factBUHALLBCWI63, factJA6J4OAIICXQ, fact2OL7HKZKPLYY, fact44PUJ4B53XBO, factELZPZ5PMQ4GG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false factYXKODF564CKQ) (dec_false fact3QZYAW7K4ZS5) (dec_false factJ24F467IYFIF) (dec_false factDCVFUW62DDKQ) (dec_true factO347LDC7PCKB) (dec_true factUNUJASQYWRIU) (dec_false factKPANGSAHYMVD) (dec_false fact26XQYB6DM7UN) (dec_false factYYIWKRWMAL4P) (dec_false factZUHI3TM4VAB2) (dec_false factM65OLJXEYSKO) (dec_false fact44UCLQA7LMIX) (dec_true fact6GSJEGCVR3TH) (dec_false fact2U3XMUFEEZ22) (dec_false factECDVAK5B4FCF) (dec_true fact7HUGEOOFZTUU) (dec_false fact6KF232HALYG2) (dec_false factFDV5SUGVIADN) (dec_false factBUHALLBCWI63) (dec_false factJA6J4OAIICXQ) (dec_false fact2OL7HKZKPLYY) (dec_false fact44PUJ4B53XBO) (dec_true factELZPZ5PMQ4GG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, factFDPZJR27AQEQ, realises600⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨factDHZ4I6JNCZET, factSW3WBTEWKCSG, fact4HTIUXPBPANN, fact33BP5QACHLFG, fact4VRQI4INECB7, fact5W7IFTUMCUJA, factKVI5ILGT3B4A, factXO26F4USL24K, factPSRHT6R63PWZ, fact5ULLBXNPHBMP, factHHTHVMCPQT3E, factWJ2L4V6MZ7LZ, factJOYI2PU27B7P, fact6BZEZ435ZJPK, factCJYJ2EF5ILFE, fact5ZRHISZNKUVO, fact34SLEQ3EX752, factBI4DX6HVWP6A, factWQQJVZT5Y6KS, factL4BW7RBFUGB2, factYBWDLTJMTHTL, factRU77FEVY5PWN, factU6HN6WNSFXOM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true factDHZ4I6JNCZET) (dec_false factSW3WBTEWKCSG) (dec_false fact4HTIUXPBPANN) (dec_false fact33BP5QACHLFG) (dec_true fact4VRQI4INECB7) (dec_false fact5W7IFTUMCUJA) (dec_false factKVI5ILGT3B4A) (dec_false factXO26F4USL24K) (dec_false factPSRHT6R63PWZ) (dec_false fact5ULLBXNPHBMP) (dec_false factHHTHVMCPQT3E) (dec_true factWJ2L4V6MZ7LZ) (dec_false factJOYI2PU27B7P) (dec_true fact6BZEZ435ZJPK) (dec_false factCJYJ2EF5ILFE) (dec_true fact5ZRHISZNKUVO) (dec_false fact34SLEQ3EX752) (dec_false factBI4DX6HVWP6A) (dec_false factWQQJVZT5Y6KS) (dec_false factL4BW7RBFUGB2) (dec_false factYBWDLTJMTHTL) (dec_false factRU77FEVY5PWN) (dec_true factU6HN6WNSFXOM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact2DWJTU4V7IW5, realises612⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨factQ5TS6JWECZXM, factVW2NGGDYGSQG, factN6VJRXFHFDWU, factGO4SY6OQZPH4, factYUMBIMUH2Y2U, factEO47VHJ67Z7L, factBURC4A7WEVMR, factCJ7NJQGR5GRP, factOYVADHZKUOKX, factUBAZL5EC4XXR, factELFUGMP4RWQB, factEJ2X5WGXQCAU, factIGSTC4UDIMQS, factFLVXYQSTRLUU, factN4GEDB4HP2B6, fact7XOL423EYSJ2, fact2YC7MSC5O5LL, factADEQ4AILEFCB, factY7AUZHKBPEGN, factQYSSD2BQ4XH3, factA4P5ULNOYSFX, factSHPQRLAFR2GQ, factVFGV2YGB2LHU⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true factQ5TS6JWECZXM) (dec_false factVW2NGGDYGSQG) (dec_false factN6VJRXFHFDWU) (dec_false factGO4SY6OQZPH4) (dec_true factYUMBIMUH2Y2U) (dec_false factEO47VHJ67Z7L) (dec_false factBURC4A7WEVMR) (dec_false factCJ7NJQGR5GRP) (dec_false factOYVADHZKUOKX) (dec_false factUBAZL5EC4XXR) (dec_false factELFUGMP4RWQB) (dec_true factEJ2X5WGXQCAU) (dec_true factIGSTC4UDIMQS) (dec_true factFLVXYQSTRLUU) (dec_false factN4GEDB4HP2B6) (dec_true fact7XOL423EYSJ2) (dec_false fact2YC7MSC5O5LL) (dec_false factADEQ4AILEFCB) (dec_false factY7AUZHKBPEGN) (dec_false factQYSSD2BQ4XH3) (dec_false factA4P5ULNOYSFX) (dec_false factSHPQRLAFR2GQ) (dec_true factVFGV2YGB2LHU)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, factSR4WMM57OKDS, realises625⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact3TPLGA2RICC3, factFBYAPGPCVL3X, factNHIQX5VSMKDJ, factI4DPVBZGMQ2L, fact6GTDXVZI3VEN, factWNCWTTTDJ2YH, factCIH6LYNKNDBS, factQLNKTAZZIHHF, fact64VOWR3BFBBQ, factDUZA72BWHQLU, fact5ILMWYQMODS3, factCTXBRHHXW32Q, factOWUGMBU4KYQ2, factGIEPZF3AAC5Q, factU5MD2B5LEJYS, fact33CQKRNZTOIF, factWEE26PHCFVWF, factO7YIZGHIHHFV, factVQ5G4WFKUFTL, factTQII664633UK, factFGKYS5426JSP, factJVSHRC557HV7, fact4KJTOYEZ64QZ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact3TPLGA2RICC3) (dec_false factFBYAPGPCVL3X) (dec_false factNHIQX5VSMKDJ) (dec_false factI4DPVBZGMQ2L) (dec_false fact6GTDXVZI3VEN) (dec_false factWNCWTTTDJ2YH) (dec_false factCIH6LYNKNDBS) (dec_false factQLNKTAZZIHHF) (dec_false fact64VOWR3BFBBQ) (dec_false factDUZA72BWHQLU) (dec_false fact5ILMWYQMODS3) (dec_true factCTXBRHHXW32Q) (dec_false factOWUGMBU4KYQ2) (dec_true factGIEPZF3AAC5Q) (dec_true factU5MD2B5LEJYS) (dec_true fact33CQKRNZTOIF) (dec_false factWEE26PHCFVWF) (dec_false factO7YIZGHIHHFV) (dec_false factVQ5G4WFKUFTL) (dec_false factTQII664633UK) (dec_false factFGKYS5426JSP) (dec_false factJVSHRC557HV7) (dec_true fact4KJTOYEZ64QZ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, factZ5QD6TMQLH3F, realises636⟩
-- 10001000000111110000001: sum(either-or, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness650 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ))) := ⟨fact2FP4UNZ427UY, factQGUPAUYCMVKN, factCUEFBV5TGJVL, factCAITKUW2PA37, factBXDKR2SXT5EN, factEZQ6PMQ5P4RY, factIADILBPKTJH3, factZAPIAUF7JWPC, fact54MQPDNIAO5B, fact5ZYIL6CXZQ3I, factOA5FHBXC3JDI, factXDTP3LHK3H4A, factBXR6GJULUMEZ, factKAEDYFYSFT3J, factTYW5A2FDEXVQ, factV7SSU4IOOPR3, factOI7KF242DSH7, factHLV4CYPY5HMI, fact4Q35PZ7HSTVQ, factYDTJMYNSJ5ZA, factFU5TYCDZ62XL, fact6J2PRF736LZW, fact7HNPANYK5QQW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises650 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  Core.mk_realises 4257809 (dec_true fact2FP4UNZ427UY) (dec_false factQGUPAUYCMVKN) (dec_false factCUEFBV5TGJVL) (dec_false factCAITKUW2PA37) (dec_true factBXDKR2SXT5EN) (dec_false factEZQ6PMQ5P4RY) (dec_false factIADILBPKTJH3) (dec_false factZAPIAUF7JWPC) (dec_false fact54MQPDNIAO5B) (dec_false fact5ZYIL6CXZQ3I) (dec_false factOA5FHBXC3JDI) (dec_true factXDTP3LHK3H4A) (dec_true factBXR6GJULUMEZ) (dec_true factKAEDYFYSFT3J) (dec_true factTYW5A2FDEXVQ) (dec_true factV7SSU4IOOPR3) (dec_false factOI7KF242DSH7) (dec_false factHLV4CYPY5HMI) (dec_false fact4Q35PZ7HSTVQ) (dec_false factYDTJMYNSJ5ZA) (dec_false factFU5TYCDZ62XL) (dec_false fact6J2PRF736LZW) (dec_true fact7HNPANYK5QQW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow650 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257809 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℝ)), inferInstance, factPCG5WFFDS6IB, realises650⟩
-- 00001110111111110000001: sum(either-or, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness658 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨factBI6WDPV5ZVSE, factQWCB3Q6OKEYL, factYK77G4LJVF5E, factSMRNVG2YGIVH, factE7KHHPYTVMBO, factVO4FOI3SSTQA, factRQGRENONTZ5U, factFXZ4XIJHLKSS, factCIKFJ72CDGAQ, factGYGW4A3P2XP5, factIO7HYMVI2BUG, factGTI4ZIDXGNGY, factCSNGWKM5I3CV, factV6JRSIAJ2675, fact4CYJFPLCU2XV, factJ6MOYPF2I3Q2, fact2PM24RCF7A3J, factPFMH3WCGSVP5, factOVG2O4ZWQEUA, factS56VWOKXRGQF, factEFN3WNIVVOLF, factACHYHL42SBFL, factCS7GM6FBYARS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises658 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  Core.mk_realises 4259696 (dec_false factBI6WDPV5ZVSE) (dec_false factQWCB3Q6OKEYL) (dec_false factYK77G4LJVF5E) (dec_false factSMRNVG2YGIVH) (dec_true factE7KHHPYTVMBO) (dec_true factVO4FOI3SSTQA) (dec_true factRQGRENONTZ5U) (dec_false factFXZ4XIJHLKSS) (dec_true factCIKFJ72CDGAQ) (dec_true factGYGW4A3P2XP5) (dec_true factIO7HYMVI2BUG) (dec_true factGTI4ZIDXGNGY) (dec_true factCSNGWKM5I3CV) (dec_true factV6JRSIAJ2675) (dec_true fact4CYJFPLCU2XV) (dec_true factJ6MOYPF2I3Q2) (dec_false fact2PM24RCF7A3J) (dec_false factPFMH3WCGSVP5) (dec_false factOVG2O4ZWQEUA) (dec_false factS56VWOKXRGQF) (dec_false factEFN3WNIVVOLF) (dec_false factACHYHL42SBFL) (dec_true factCS7GM6FBYARS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow658 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, factYUQSVGLMLYUE, realises658⟩
-- 00001000100000010001001: closed-extension(johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness715 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) := ⟨Shared01.fact5ZJUGNT5VRJ2, Shared01.factSTDABXWAIX5B, Shared01.factKF2Y5PABQ7XG, Shared01.factX7ECYGLAW73R, factAIKYGL5V2BA2, Shared01.fact3DKB3RPFEGKY, Shared01.factKULSVDZNFYYA, Shared01.factM5B4EHQKKTHU, Shared01.factPQM5U6KKZRUA, Shared01.factYRB6MKAZPSMG, Shared01.factQA6GJPRDOR3F, Shared01.factRWWBEUDL73XO, Shared01.factEB2IT66JMUJE, Shared01.fact6V4XXYLBDWRK, Shared01.factSUVWOZOK33LR, Shared01.fact7MEFYYGUQB4N, Shared01.factIUA44LESUBW4, Shared01.fact3AKYNZ5VUK3L, Shared01.fact4TUE4KRMJA67, Shared01.factK7GXT5PK3524, Shared01.factMI34TRJY2WDJ, Shared01.factY5NRCJCHJ64X, Shared01.factKQR2B7VHKWFG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises715 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  Core.mk_realises 4751632 (dec_false Shared01.fact5ZJUGNT5VRJ2) (dec_false Shared01.factSTDABXWAIX5B) (dec_false Shared01.factKF2Y5PABQ7XG) (dec_false Shared01.factX7ECYGLAW73R) (dec_true factAIKYGL5V2BA2) (dec_false Shared01.fact3DKB3RPFEGKY) (dec_false Shared01.factKULSVDZNFYYA) (dec_false Shared01.factM5B4EHQKKTHU) (dec_true Shared01.factPQM5U6KKZRUA) (dec_false Shared01.factYRB6MKAZPSMG) (dec_false Shared01.factQA6GJPRDOR3F) (dec_false Shared01.factRWWBEUDL73XO) (dec_false Shared01.factEB2IT66JMUJE) (dec_false Shared01.fact6V4XXYLBDWRK) (dec_false Shared01.factSUVWOZOK33LR) (dec_true Shared01.fact7MEFYYGUQB4N) (dec_false Shared01.factIUA44LESUBW4) (dec_false Shared01.fact3AKYNZ5VUK3L) (dec_false Shared01.fact4TUE4KRMJA67) (dec_true Shared01.factK7GXT5PK3524) (dec_false Shared01.factMI34TRJY2WDJ) (dec_false Shared01.factY5NRCJCHJ64X) (dec_true Shared01.factKQR2B7VHKWFG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow715 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751632 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared01.factDTNGGCK7U4GO, realises715⟩
-- 00001000000010010001001: closed-extension(open-extension(sum(rationals, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness718 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact5IMHNUGRW7U4, factRACQPZ57J74J, factU4V7AKAGH2T5, fact3JFNZSULHJH6, factOZBTKEMU5XK3, factGFKR37NPUOLX, factQIK2DVAH54KC, factJ4ZCQJBTTG42, factNNYTJ5PNPNX4, factX26AZTJMXBJ3, fact72IAZPOPF3WC, factYOHVC5UX6SWB, fact7TE6ANZGBGTV, factRWYJ3B7ATQVF, factSYSL6R4OXOZO, fact2T2IR3HDETHE, factBPT5HVKIBER2, factUOPRAU477YRH, factGMVTD52HBQMB, factDUMKRBFVWUV6, factVBOAUVSCXKMR, factVTOKKGIKT7HK, factQ3PULHJIXF3E⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises718 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  Core.mk_realises 4755472 (dec_false fact5IMHNUGRW7U4) (dec_false factRACQPZ57J74J) (dec_false factU4V7AKAGH2T5) (dec_false fact3JFNZSULHJH6) (dec_true factOZBTKEMU5XK3) (dec_false factGFKR37NPUOLX) (dec_false factQIK2DVAH54KC) (dec_false factJ4ZCQJBTTG42) (dec_false factNNYTJ5PNPNX4) (dec_false factX26AZTJMXBJ3) (dec_false fact72IAZPOPF3WC) (dec_false factYOHVC5UX6SWB) (dec_true fact7TE6ANZGBGTV) (dec_false factRWYJ3B7ATQVF) (dec_false factSYSL6R4OXOZO) (dec_true fact2T2IR3HDETHE) (dec_false factBPT5HVKIBER2) (dec_false factUOPRAU477YRH) (dec_false factGMVTD52HBQMB) (dec_true factDUMKRBFVWUV6) (dec_false factVBOAUVSCXKMR) (dec_false factVTOKKGIKT7HK) (dec_true factQ3PULHJIXF3E)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow718 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755472 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, factTTLQRJ5XAUGN, realises718⟩
-- 00001110000101100000101: sum(omega-one, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness784 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨factJOSB324WSKN3, factNWOPNH43YAWX, factYO2CHR4QLA4E, fact4LUL6EWZ6UJE, factPFKOGD7OTP5W, factORPMM7LJU6YK, factWQSWKQTQ3XIV, factJ3F7VHNKQLDS, fact3EJ2KXD4TXO2, factC5VAHINIWFOF, fact3FCKBC5BVVXP, factZN5JAP42VMWV, factSCEUYVLSPAUK, factVWK2OBQK7ZYX, factNBRZC6TPUQ3L, factE5ZXSI6DDOE6, factJT4V3XMITLFY, factIMCTDBIZF5I2, fact43FTT3MENB2Z, factAQQQBPCA74BT, factKLGJQE5L2PZ5, factOX7H6VH4MWCV, fact25VEQGXZGBQ2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises784 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  Core.mk_realises 5269616 (dec_false factJOSB324WSKN3) (dec_false factNWOPNH43YAWX) (dec_false factYO2CHR4QLA4E) (dec_false fact4LUL6EWZ6UJE) (dec_true factPFKOGD7OTP5W) (dec_true factORPMM7LJU6YK) (dec_true factWQSWKQTQ3XIV) (dec_false factJ3F7VHNKQLDS) (dec_false fact3EJ2KXD4TXO2) (dec_false factC5VAHINIWFOF) (dec_false fact3FCKBC5BVVXP) (dec_true factZN5JAP42VMWV) (dec_false factSCEUYVLSPAUK) (dec_true factVWK2OBQK7ZYX) (dec_true factNBRZC6TPUQ3L) (dec_false factE5ZXSI6DDOE6) (dec_false factJT4V3XMITLFY) (dec_false factIMCTDBIZF5I2) (dec_false fact43FTT3MENB2Z) (dec_false factAQQQBPCA74BT) (dec_true factKLGJQE5L2PZ5) (dec_false factOX7H6VH4MWCV) (dec_true fact25VEQGXZGBQ2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow784 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, factSMRGI3IOYZU5, realises784⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact7W6U2SU3G4VM, factYUSRXRNCZBYX, fact7IFGTSRDX4N4, factNRM4QXTEDNZC, factYDGQJVQCGJY5, factSBCXAZFNDCVG, factXJAGYSA6IFEM, factOQESNSG6E5I7, factKK3H5W3XBIRF, factPRWX3I4BBNQE, factYTYRUAOURMNR, factY45CDIMSEVGA, factZGNVQ5JQGIM2, fact6VXNNWA7SXCS, factSLXSQSFG4P27, factO7C7NMLNHLZC, fact2TFH2YP27S3L, factBZYIDRZSSN2I, factHGUH2V6L74JR, factL5YEBYZLSLTT, fact25X3CNFEC2RX, factV4WZBWO6ATUT, factW2SBRJZQ5YMK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact7W6U2SU3G4VM) (dec_false factYUSRXRNCZBYX) (dec_false fact7IFGTSRDX4N4) (dec_false factNRM4QXTEDNZC) (dec_true factYDGQJVQCGJY5) (dec_true factSBCXAZFNDCVG) (dec_true factXJAGYSA6IFEM) (dec_false factOQESNSG6E5I7) (dec_true factKK3H5W3XBIRF) (dec_true factPRWX3I4BBNQE) (dec_true factYTYRUAOURMNR) (dec_true factY45CDIMSEVGA) (dec_true factZGNVQ5JQGIM2) (dec_true fact6VXNNWA7SXCS) (dec_true factSLXSQSFG4P27) (dec_false factO7C7NMLNHLZC) (dec_false fact2TFH2YP27S3L) (dec_false factBZYIDRZSSN2I) (dec_false factHGUH2V6L74JR) (dec_false factL5YEBYZLSLTT) (dec_true fact25X3CNFEC2RX) (dec_false factV4WZBWO6ATUT) (dec_true factW2SBRJZQ5YMK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, factLTT3FVBKPR7B, realises807⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨factUW3CSDG75DFZ, factQUD2YYUSI3MJ, factXPTXRAHBJ2HT, factO577AELHTYML, factPUIY4TUS3UFU, factV6HIN7YIRIC5, factVUMPN4NJBRPS, factOBMOHKLU5EWZ, factXIHRDGBBS24I, factO7R3NG3WMHKK, factZHWBQHIWCCGP, factBT5GDYQ4RU3R, fact6IX33Q424O62, fact4WMFAEZRL2WD, factVWN32YFURDXU, factIEXYJS34MLAY, factXLYR73AWY5MO, factKTPAPVZ232HG, factYXHPUGM56X5X, factEXKTUV3R5VBH, fact3RAPTR34TPE3, fact5ORVZDKWUHXY, factLLUVVCNMNRZE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true factUW3CSDG75DFZ) (dec_false factQUD2YYUSI3MJ) (dec_false factXPTXRAHBJ2HT) (dec_false factO577AELHTYML) (dec_false factPUIY4TUS3UFU) (dec_false factV6HIN7YIRIC5) (dec_false factVUMPN4NJBRPS) (dec_false factOBMOHKLU5EWZ) (dec_false factXIHRDGBBS24I) (dec_false factO7R3NG3WMHKK) (dec_false factZHWBQHIWCCGP) (dec_true factBT5GDYQ4RU3R) (dec_false fact6IX33Q424O62) (dec_true fact4WMFAEZRL2WD) (dec_false factVWN32YFURDXU) (dec_true factIEXYJS34MLAY) (dec_false factXLYR73AWY5MO) (dec_false factKTPAPVZ232HG) (dec_false factYXHPUGM56X5X) (dec_false factEXKTUV3R5VBH) (dec_true fact3RAPTR34TPE3) (dec_false fact5ORVZDKWUHXY) (dec_true factLLUVVCNMNRZE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, factJ3FFPARU557N, realises826⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact7UHZ4WZTJUNX, fact3HUB55NV4R6P, factKMVSSW4MEIKW, factSHWEAG3FNH6G, factOI7BXKBU7YS5, factNN6T6H5IAE2S, fact6GZQ2NOQMKB3, fact7SJ24F66JQQ5, factGTVMIDVNBH3Y, factN53HTMHKCT7U, factPWTIFSMMQHXX, factDGTEZ434DQ2F, fact35CH6ENZMFDF, factGN3B4KULTT3H, factI7CDETF2NOKZ, factH7KPLQZZQMAZ, factGJN4UQSKPP5H, factUITVNZCEKN2R, factNARF2GQDHLKU, factI4ZIAIMEADHD, factFBGKRMLIXRI3, fact3FCNGMDZRKXP, factE6LHTFGZZUAK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact7UHZ4WZTJUNX) (dec_false fact3HUB55NV4R6P) (dec_false factKMVSSW4MEIKW) (dec_false factSHWEAG3FNH6G) (dec_true factOI7BXKBU7YS5) (dec_true factNN6T6H5IAE2S) (dec_true fact6GZQ2NOQMKB3) (dec_false fact7SJ24F66JQQ5) (dec_false factGTVMIDVNBH3Y) (dec_false factN53HTMHKCT7U) (dec_false factPWTIFSMMQHXX) (dec_true factDGTEZ434DQ2F) (dec_false fact35CH6ENZMFDF) (dec_true factGN3B4KULTT3H) (dec_false factI7CDETF2NOKZ) (dec_true factH7KPLQZZQMAZ) (dec_false factGJN4UQSKPP5H) (dec_false factUITVNZCEKN2R) (dec_false factNARF2GQDHLKU) (dec_false factI4ZIAIMEADHD) (dec_true factFBGKRMLIXRI3) (dec_false fact3FCNGMDZRKXP) (dec_true factE6LHTFGZZUAK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, factKAYRZZBC53TZ, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared01.factAIBMV3K7GTOC, Shared01.factU54EA26I3X4O, fact6L4W33OSCQNR, Shared01.factJ2FL5GYVFVZF, Shared01.factJL4TND3JOZQT, Shared01.factQ2J6BAN3XZ3T, Shared01.factCYAFBB556335, Shared01.fact2U7LW4LFWOE4, Shared01.fact3RQXXTOL3XD3, Shared01.factUWNGKZIPRFL7, Shared01.fact6JMIUOCQX5JR, Shared01.factKAYJZIUORJF3, Shared01.factJQVBATZEF2AA, Shared01.factAMM3WOYIQXUO, Shared01.factUENED6KZ6TNZ, Shared01.factYEZA6BJT2KIO, Shared01.factDTNFICSYYAHP, Shared01.factICXPHLPBA4PF, Shared01.factTBLMNH7WPGHU, Shared01.factCONA65RM6AD3, Shared01.fact2ML4HJ65INST, Shared01.factDKAI2MBPOCCE, Shared01.factNJF3NMJSYVSJ⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared01.factAIBMV3K7GTOC) (dec_true Shared01.factU54EA26I3X4O) (dec_true fact6L4W33OSCQNR) (dec_true Shared01.factJ2FL5GYVFVZF) (dec_true Shared01.factJL4TND3JOZQT) (dec_true Shared01.factQ2J6BAN3XZ3T) (dec_true Shared01.factCYAFBB556335) (dec_false Shared01.fact2U7LW4LFWOE4) (dec_false Shared01.fact3RQXXTOL3XD3) (dec_false Shared01.factUWNGKZIPRFL7) (dec_false Shared01.fact6JMIUOCQX5JR) (dec_true Shared01.factKAYJZIUORJF3) (dec_false Shared01.factJQVBATZEF2AA) (dec_true Shared01.factAMM3WOYIQXUO) (dec_false Shared01.factUENED6KZ6TNZ) (dec_true Shared01.factYEZA6BJT2KIO) (dec_false Shared01.factDTNFICSYYAHP) (dec_false Shared01.factICXPHLPBA4PF) (dec_false Shared01.factTBLMNH7WPGHU) (dec_false Shared01.factCONA65RM6AD3) (dec_true Shared01.fact2ML4HJ65INST) (dec_false Shared01.factDKAI2MBPOCCE) (dec_true Shared01.factNJF3NMJSYVSJ)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared01.factKXOCPLFND4EQ, realises831⟩
-- 00000000000111010000101: sum(torus, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness837 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨factK2T3II4KLMAN, factCJK3MFLGTXFU, factCOQICNUWGRFX, factCIDMMQVUDF34, factOGFQIHF5JE32, factD7ZPSJNWFFVG, factIQUEJGVZOENR, factBB3SJKOPQAAT, factBAZUTZHJPRA2, fact7BQM4RVXOT6S, fact7MNGSTKXWFZV, factOCBN4HHXVO6P, factDCEVIGBE3ZWZ, fact5ZLCJUBZ3ETF, factTOMZKOAXNJL3, factNWDQJRVLKJUV, factZPUPT3AY7VTD, factHOS4Z3N2BVTH, factOAQLPUZ3247D, factLBV65RXJTSOO, factBTSVWXIUCP6Y, factZJG4MNUXQXA5, fact3CY3MPPMX2LE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises837 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  Core.mk_realises 5289984 (dec_false factK2T3II4KLMAN) (dec_false factCJK3MFLGTXFU) (dec_false factCOQICNUWGRFX) (dec_false factCIDMMQVUDF34) (dec_false factOGFQIHF5JE32) (dec_false factD7ZPSJNWFFVG) (dec_false factIQUEJGVZOENR) (dec_false factBB3SJKOPQAAT) (dec_false factBAZUTZHJPRA2) (dec_false fact7BQM4RVXOT6S) (dec_false fact7MNGSTKXWFZV) (dec_true factOCBN4HHXVO6P) (dec_true factDCEVIGBE3ZWZ) (dec_true fact5ZLCJUBZ3ETF) (dec_false factTOMZKOAXNJL3) (dec_true factNWDQJRVLKJUV) (dec_false factZPUPT3AY7VTD) (dec_false factHOS4Z3N2BVTH) (dec_false factOAQLPUZ3247D) (dec_false factLBV65RXJTSOO) (dec_true factBTSVWXIUCP6Y) (dec_false factZJG4MNUXQXA5) (dec_true fact3CY3MPPMX2LE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow837 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, factGJ64XP3Q4VKV, realises837⟩
-- 10000000000111010000101: sum(torus, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness838 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨factBTIB3DRUYN2W, factHK4TGXCNHWWH, fact365BFVWD7Q3Z, fact6ZGCMPWTRGCB, fact6OKWOIJKGRX3, factPQAPXMSGANLN, fact54BAQ6PXDNO2, factYIGRSIUN3ZCM, factWRVXNFZM7QS3, factRFC3OBXEFZQC, factS2NKAJOSBOLY, factBS3OE5PTPYTI, factMNQRPVBZO7MI, factBG3KWNCFE2PC, factGPKQDGPFBINR, fact5CO5PIGKANJL, factYTVT3MPIEYYM, factBA6HUCECOND5, factC5WSIWLE4JHU, factZ5SRGTYMKBPR, factWORILHJDHVRZ, factKWVQNE5NILMZ, fact6NCXZETLHCO3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises838 : Core.studyRow ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  Core.mk_realises 5289985 (dec_true factBTIB3DRUYN2W) (dec_false factHK4TGXCNHWWH) (dec_false fact365BFVWD7Q3Z) (dec_false fact6ZGCMPWTRGCB) (dec_false fact6OKWOIJKGRX3) (dec_false factPQAPXMSGANLN) (dec_false fact54BAQ6PXDNO2) (dec_false factYIGRSIUN3ZCM) (dec_false factWRVXNFZM7QS3) (dec_false factRFC3OBXEFZQC) (dec_false factS2NKAJOSBOLY) (dec_true factBS3OE5PTPYTI) (dec_true factMNQRPVBZO7MI) (dec_true factBG3KWNCFE2PC) (dec_false factGPKQDGPFBINR) (dec_true fact5CO5PIGKANJL) (dec_false factYTVT3MPIEYYM) (dec_false factBA6HUCECOND5) (dec_false factC5WSIWLE4JHU) (dec_false factZ5SRGTYMKBPR) (dec_true factWORILHJDHVRZ) (dec_false factKWVQNE5NILMZ) (dec_true fact6NCXZETLHCO3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow838 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, factCPW3JZXQRM4Z, realises838⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨factMGJEYJTYBLE5, fact4FUD4GCSRRBR, factIBESOLNDNPKH, factNHM4FA36DTYT, factIXZTBB6Y3UE3, factRAXTOUE454I6, factOIQGMV4VZCPI, factKOKBASLACXNQ, factKTJX6AYVVLPM, factGFHNGZZR3662, factTMFCELHTWRIG, factLPHJ4CNILFKL, factI4SH5EDFEUBM, factBBP4SODLXFWH, factARA4HPGFAX6V, fact4UXAFCX4EPZA, factB3IA7FV4FF7S, fact2VQOCU2T7ACW, factCV2VKKUIUNTQ, factAOKOYYBFG5KJ, factF5FXHHJVIWBK, factTHMJVQHCZZ77, factDATPM2DF2JDV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true factMGJEYJTYBLE5) (dec_false fact4FUD4GCSRRBR) (dec_false factIBESOLNDNPKH) (dec_false factNHM4FA36DTYT) (dec_true factIXZTBB6Y3UE3) (dec_true factRAXTOUE454I6) (dec_true factOIQGMV4VZCPI) (dec_false factKOKBASLACXNQ) (dec_false factKTJX6AYVVLPM) (dec_false factGFHNGZZR3662) (dec_false factTMFCELHTWRIG) (dec_true factLPHJ4CNILFKL) (dec_true factI4SH5EDFEUBM) (dec_true factBBP4SODLXFWH) (dec_false factARA4HPGFAX6V) (dec_true fact4UXAFCX4EPZA) (dec_false factB3IA7FV4FF7S) (dec_false fact2VQOCU2T7ACW) (dec_false factCV2VKKUIUNTQ) (dec_false factAOKOYYBFG5KJ) (dec_true factF5FXHHJVIWBK) (dec_false factTHMJVQHCZZ77) (dec_true factDATPM2DF2JDV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, factGMQFKJVELXOG, realises842⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨factFUMYL27MMJVO, factRN7QMLI4A3MC, factZUA52IMIDI6E, factRTZUK5DO3IU7, factSTOXX2P7K5KL, factHCVWWVIP3QQE, fact6YXBIJBNJUIV, factFPKUKDW4EMX2, factFXM3J3FPB7JL, factFCTTPZOALPH6, factUDJ4IYFGTCM7, factSKBDFXPMTUMD, factTGCFYMGABS5J, factYUXZO5R6KEYX, factNFYF4RLRW3S2, factQMNBLPLNH65A, factGYXPSOATMKSA, factJHSA3ENPD2YF, fact7VKNPDPF4YH3, factYGE5TFT2HQAF, factGWJERTMLJUXE, fact4L5KX2AIBMVP, fact2LVYSYIZMXVV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true factFUMYL27MMJVO) (dec_false factRN7QMLI4A3MC) (dec_false factZUA52IMIDI6E) (dec_false factRTZUK5DO3IU7) (dec_false factSTOXX2P7K5KL) (dec_false factHCVWWVIP3QQE) (dec_false fact6YXBIJBNJUIV) (dec_false factFPKUKDW4EMX2) (dec_false factFXM3J3FPB7JL) (dec_false factFCTTPZOALPH6) (dec_false factUDJ4IYFGTCM7) (dec_true factSKBDFXPMTUMD) (dec_true factTGCFYMGABS5J) (dec_true factYUXZO5R6KEYX) (dec_true factNFYF4RLRW3S2) (dec_true factQMNBLPLNH65A) (dec_false factGYXPSOATMKSA) (dec_false factJHSA3ENPD2YF) (dec_false fact7VKNPDPF4YH3) (dec_false factYGE5TFT2HQAF) (dec_true factGWJERTMLJUXE) (dec_false fact4L5KX2AIBMVP) (dec_true fact2LVYSYIZMXVV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, factMWGH2F6IRE2O, realises864⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨factYJBZAZEYXSMX, factROTKAAYVVNNJ, factQEEDG7OPTWFH, fact6ZIMNM2FH4WJ, fact4WN3BNFD4FSU, factNB7EGB5BJKEQ, fact3QOBSBM23INT, factUQ7JP5M6YF4Q, factHO2W3M74OYUS, factBZUEOQ22ONYF, factXO7WPYXDMUK5, factUL7IA2DII55J, factLD5M3PA4MDZB, factJ4C6JJLGRR6K, fact426RN7TLM2IP, factMASVKFCBBKA2, factDZ27KMWOIOI6, factGRNNYFQQXYFF, fact7DNA6ZTYMYDH, factBCFWM4ZXQR3V, factMZU7QSBQKJDM, factAFNEU6VOAX5D, factZ4AVFJUU2ARS⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true factYJBZAZEYXSMX) (dec_false factROTKAAYVVNNJ) (dec_false factQEEDG7OPTWFH) (dec_false fact6ZIMNM2FH4WJ) (dec_false fact4WN3BNFD4FSU) (dec_false factNB7EGB5BJKEQ) (dec_false fact3QOBSBM23INT) (dec_true factUQ7JP5M6YF4Q) (dec_false factHO2W3M74OYUS) (dec_true factBZUEOQ22ONYF) (dec_true factXO7WPYXDMUK5) (dec_true factUL7IA2DII55J) (dec_true factLD5M3PA4MDZB) (dec_true factJ4C6JJLGRR6K) (dec_true fact426RN7TLM2IP) (dec_true factMASVKFCBBKA2) (dec_false factDZ27KMWOIOI6) (dec_false factGRNNYFQQXYFF) (dec_false fact7DNA6ZTYMYDH) (dec_false factBCFWM4ZXQR3V) (dec_true factMZU7QSBQKJDM) (dec_false factAFNEU6VOAX5D) (dec_true factZ4AVFJUU2ARS)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, factY3N7APJJNLFT, realises872⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨factV63AFNVLNOYE, factTB7EPTYFTY2P, factLPJ7OPNESDSU, factW52DRQ3JJO7R, factXWF4ROHSGFMM, factKSF4BEQXND6R, factMRUBUBGTYDRR, factWKPMLCNKUAMJ, factC5ZXQPEJETKM, factINQRI6HQJHVA, factOGXMM34XWWY5, factB4TTMZHG7YWL, fact6K2F56HX7XAG, factCQBPDWGBPN77, factBUBLQ2IYEQZS, factCZAUGIWATHAR, fact534KTTCTEIM7, fact7BMNWXIQFD3T, factPTNBYA3LLLI2, factA2YNS6UABAIE, factMUHG4IZJGK4G, factHTWAD5TLDBDS, factOD6UF25A647D⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false factV63AFNVLNOYE) (dec_false factTB7EPTYFTY2P) (dec_false factLPJ7OPNESDSU) (dec_false factW52DRQ3JJO7R) (dec_true factXWF4ROHSGFMM) (dec_true factKSF4BEQXND6R) (dec_true factMRUBUBGTYDRR) (dec_false factWKPMLCNKUAMJ) (dec_false factC5ZXQPEJETKM) (dec_false factINQRI6HQJHVA) (dec_false factOGXMM34XWWY5) (dec_false factB4TTMZHG7YWL) (dec_false fact6K2F56HX7XAG) (dec_false factCQBPDWGBPN77) (dec_false factBUBLQ2IYEQZS) (dec_false factCZAUGIWATHAR) (dec_false fact534KTTCTEIM7) (dec_false fact7BMNWXIQFD3T) (dec_false factPTNBYA3LLLI2) (dec_false factA2YNS6UABAIE) (dec_true factMUHG4IZJGK4G) (dec_true factHTWAD5TLDBDS) (dec_true factOD6UF25A647D)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, factLHVNFXTETY2Y, realises892⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨factUTMB2UYX22V6, factO3GOTZFBVKDU, fact4YYMYII4VCN2, factQJBBIGDQ6PYU, factV6KDA63F4WYN, fact67C4GPHN2YM4, factTT7H2E6HG7ZY, factWTOP33JWIYI7, factB6JNFCFIGEC6, factKOLLFBQ4EWJB, factRTLTN7RD5ZLO, factW4V2S6APJ2GC, fact4AYCLZLCK4IK, factDU67Z37EP267, factKYQMF2IOBJ2C, factGAWAH6LPUYR7, factEX4KNUQ6F2TP, factVFETYM5YWY7K, factWZCU5HBY44L4, factAUKZ2T5GZSU4, factPGW5TBCXX5P5, fact6IGFCB4GGGAN, factCLOZTWGQVQSL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false factUTMB2UYX22V6) (dec_false factO3GOTZFBVKDU) (dec_false fact4YYMYII4VCN2) (dec_false factQJBBIGDQ6PYU) (dec_true factV6KDA63F4WYN) (dec_true fact67C4GPHN2YM4) (dec_true factTT7H2E6HG7ZY) (dec_false factWTOP33JWIYI7) (dec_false factB6JNFCFIGEC6) (dec_false factKOLLFBQ4EWJB) (dec_false factRTLTN7RD5ZLO) (dec_false factW4V2S6APJ2GC) (dec_true fact4AYCLZLCK4IK) (dec_false factDU67Z37EP267) (dec_false factKYQMF2IOBJ2C) (dec_false factGAWAH6LPUYR7) (dec_false factEX4KNUQ6F2TP) (dec_false factVFETYM5YWY7K) (dec_false factWZCU5HBY44L4) (dec_false factAUKZ2T5GZSU4) (dec_true factPGW5TBCXX5P5) (dec_true fact6IGFCB4GGGAN) (dec_true factCLOZTWGQVQSL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact5BKQBVS2UGIG, realises900⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨factVHLY5S3VUMXE, factZY6ZBU5OEUSE, factBDE26X5KOVQH, factLX5M4XJEN37F, factS2T2HYIARG66, factVVD3NUK4XHBA, factWGGFKUDI5EIJ, fact4VFCO626FSPT, fact5GXUWFJTDSB7, factEDIOOEUSLYHF, factCYG773Z4V7P5, factNOIAUS2WLHKR, factVHLYPP7OKUCQ, factIJEMOECHUFNY, factS6INUZO77LUH, factIJGL7RZANAEG, factQCBI347D5YTV, factCTGX3ZCMMI3N, factGPUPOZB4UQ4B, factXNE2H3CL5ESY, factT5RBXFR62LUB, factZ4WWRREEGBFU, factUTJHV4YATDI6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false factVHLY5S3VUMXE) (dec_false factZY6ZBU5OEUSE) (dec_false factBDE26X5KOVQH) (dec_false factLX5M4XJEN37F) (dec_true factS2T2HYIARG66) (dec_false factVVD3NUK4XHBA) (dec_false factWGGFKUDI5EIJ) (dec_false fact4VFCO626FSPT) (dec_false fact5GXUWFJTDSB7) (dec_false factEDIOOEUSLYHF) (dec_false factCYG773Z4V7P5) (dec_false factNOIAUS2WLHKR) (dec_false factVHLYPP7OKUCQ) (dec_false factIJEMOECHUFNY) (dec_false factS6INUZO77LUH) (dec_true factIJGL7RZANAEG) (dec_false factQCBI347D5YTV) (dec_false factCTGX3ZCMMI3N) (dec_false factGPUPOZB4UQ4B) (dec_false factXNE2H3CL5ESY) (dec_true factT5RBXFR62LUB) (dec_true factZ4WWRREEGBFU) (dec_true factUTJHV4YATDI6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, factIU5LNXLGGUJJ, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨factCZR4FUANKA5H, fact3EEKZ5IV3ZEH, factKAJJ4YLWCDV2, factRGZPIYU3R5KJ, factOZBNL6SGJ7PP, factQTU6DM24HK5V, fact4ZGVMRGN5CRR, factS7U6AVMDPILW, fact3IEOJZIBTXTQ, factPG6FFHE4VEVP, factOJLPVGX2AYKZ, fact4B4VHQ3QXV2G, factCE7O2V5O2KHH, factIEYF6XY72ANU, fact6LHASMGPKUAX, factRXGO5APQYGS3, factVREZKLJBHDD5, factP7ZDOAXTOEZA, factSYGUMR5SU2XI, factRQ562ZZAZHPR, factQ5WHGK63IIRV, fact6DPGNBGAGEDJ, factWGK24ANVARUB⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true factCZR4FUANKA5H) (dec_false fact3EEKZ5IV3ZEH) (dec_false factKAJJ4YLWCDV2) (dec_false factRGZPIYU3R5KJ) (dec_true factOZBNL6SGJ7PP) (dec_false factQTU6DM24HK5V) (dec_false fact4ZGVMRGN5CRR) (dec_false factS7U6AVMDPILW) (dec_false fact3IEOJZIBTXTQ) (dec_false factPG6FFHE4VEVP) (dec_false factOJLPVGX2AYKZ) (dec_false fact4B4VHQ3QXV2G) (dec_false factCE7O2V5O2KHH) (dec_false factIEYF6XY72ANU) (dec_false fact6LHASMGPKUAX) (dec_true factRXGO5APQYGS3) (dec_false factVREZKLJBHDD5) (dec_false factP7ZDOAXTOEZA) (dec_false factSYGUMR5SU2XI) (dec_false factRQ562ZZAZHPR) (dec_true factQ5WHGK63IIRV) (dec_true fact6DPGNBGAGEDJ) (dec_true factWGK24ANVARUB)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, factIVCLFU7F2KDN, realises954⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨Shared01.fact3GCCZO5ZIVJM, Shared01.factLOHJGZYP3XMQ, Shared01.factZWH6HAMKFUPK, Shared01.fact3K4GWNRIHO3D, Shared01.factUCVUKE6HUYY3, Shared01.factMWHHKUWZ57AF, Shared01.factAQRPPVYE3HQC, Shared01.factPRYLEUSDEGRT, Shared01.fact73DMTEOWDKX6, Shared01.factJGIGR2NCHQ73, Shared01.factRQN5V4CIQWCM, Shared01.factXGS7AD7TLEZI, Shared01.factUP33CJPWTQMB, Shared01.factMTZKSVC4I65X, Shared01.factV64KGGWDINHS, Shared01.fact3ANM5EVTUOQR, Shared01.factPMO66NZO3QNG, Shared01.fact36XB3JK4JKV2, Shared01.factTFAQMYOMKIHI, Shared01.fact6BWYIK7V7KTA, Shared01.factZTEDEN2QCOBF, Shared01.fact7U7FZLLGY5WS, Shared01.factRANZK7PK7J6P⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true Shared01.fact3GCCZO5ZIVJM) (dec_true Shared01.factLOHJGZYP3XMQ) (dec_true Shared01.factZWH6HAMKFUPK) (dec_true Shared01.fact3K4GWNRIHO3D) (dec_true Shared01.factUCVUKE6HUYY3) (dec_true Shared01.factMWHHKUWZ57AF) (dec_true Shared01.factAQRPPVYE3HQC) (dec_false Shared01.factPRYLEUSDEGRT) (dec_false Shared01.fact73DMTEOWDKX6) (dec_false Shared01.factJGIGR2NCHQ73) (dec_false Shared01.factRQN5V4CIQWCM) (dec_false Shared01.factXGS7AD7TLEZI) (dec_false Shared01.factUP33CJPWTQMB) (dec_false Shared01.factMTZKSVC4I65X) (dec_false Shared01.factV64KGGWDINHS) (dec_true Shared01.fact3ANM5EVTUOQR) (dec_false Shared01.factPMO66NZO3QNG) (dec_false Shared01.fact36XB3JK4JKV2) (dec_false Shared01.factTFAQMYOMKIHI) (dec_false Shared01.fact6BWYIK7V7KTA) (dec_true Shared01.factZTEDEN2QCOBF) (dec_true Shared01.fact7U7FZLLGY5WS) (dec_true Shared01.factRANZK7PK7J6P)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, Shared01.fact75JSLC3QYYE4, realises957⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact23B73BUBNS44, fact6P76KAKQAODX, fact42CCFTOCUPO3, factEYWXUBWKRMK3, fact3SRFUTABZHX5, fact4G5N52ERVQ65, factDSW5MTOJL4KC, fact67XZZ5GGZ7SD, factJQS2DNSI444I, factRQOMZEM2ZDCP, factQ4EB7Y2THS3W, fact2VS2ARTSYELA, factXU3H67V64W4K, factOKETVFM4J3CS, factLLN4BWVN7HK6, factF6VXCVA6WCBQ, factAF5DLE3QOSG4, factOLDU5EUGCOZR, fact763W2UIMUTUY, factSX5YFDPCLDPP, factOYCAUDEPEK4T, factCQUJ67ZQTMJ7, factM5LAYLE24LXR⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact23B73BUBNS44) (dec_false fact6P76KAKQAODX) (dec_false fact42CCFTOCUPO3) (dec_false factEYWXUBWKRMK3) (dec_true fact3SRFUTABZHX5) (dec_false fact4G5N52ERVQ65) (dec_false factDSW5MTOJL4KC) (dec_false fact67XZZ5GGZ7SD) (dec_false factJQS2DNSI444I) (dec_false factRQOMZEM2ZDCP) (dec_false factQ4EB7Y2THS3W) (dec_false fact2VS2ARTSYELA) (dec_true factXU3H67V64W4K) (dec_false factOKETVFM4J3CS) (dec_false factLLN4BWVN7HK6) (dec_true factF6VXCVA6WCBQ) (dec_false factAF5DLE3QOSG4) (dec_false factOLDU5EUGCOZR) (dec_false fact763W2UIMUTUY) (dec_false factSX5YFDPCLDPP) (dec_true factOYCAUDEPEK4T) (dec_true factCQUJ67ZQTMJ7) (dec_true factM5LAYLE24LXR)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, factFBGOXUXQU62Z, realises962⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨factU2JJOPUCKJM5, factJG7LK6OHRAUY, factUV3WWUZT5XXY, factTKSDXYJN62QC, factDO2WETPUWZJ5, factG7TYKIPWBLEZ, factNYZRTX4LCF2Z, factKOLWZLK5ZQ5Q, factDYVN3FWQ2OGZ, factWBZK3FFAR6MX, fact2YKHO3H6N7JC, factXFCJVC3Z46Y6, factL4YHBR55TL2H, factVIDAKR4AIJLD, fact6UAS7WLR4G3N, factDOTGFEOJVC6R, factG3ZV2VWJZX2E, factVR37VHOT53OJ, factR2BCT6T5L4LR, factQJS3SVNR25ZS, fact7UJB4LQ2UZ6F, factINFQ3LAFZMIT, factZ7TVHVBCZXN7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false factU2JJOPUCKJM5) (dec_false factJG7LK6OHRAUY) (dec_false factUV3WWUZT5XXY) (dec_false factTKSDXYJN62QC) (dec_true factDO2WETPUWZJ5) (dec_false factG7TYKIPWBLEZ) (dec_false factNYZRTX4LCF2Z) (dec_false factKOLWZLK5ZQ5Q) (dec_false factDYVN3FWQ2OGZ) (dec_false factWBZK3FFAR6MX) (dec_false fact2YKHO3H6N7JC) (dec_false factXFCJVC3Z46Y6) (dec_false factL4YHBR55TL2H) (dec_false factVIDAKR4AIJLD) (dec_false fact6UAS7WLR4G3N) (dec_false factDOTGFEOJVC6R) (dec_false factG3ZV2VWJZX2E) (dec_false factVR37VHOT53OJ) (dec_false factR2BCT6T5L4LR) (dec_true factQJS3SVNR25ZS) (dec_true fact7UJB4LQ2UZ6F) (dec_true factINFQ3LAFZMIT) (dec_true factZ7TVHVBCZXN7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, factVMMMDSMRBS5J, realises1017⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨factYCNCYR4TDGF4, factKDTZVQAMPIOX, factJGABI574BO5N, factON227E2TVJV5, factS3OEHKMECPEP, factAQ75VV7C6OQV, factVM5KIKJXFJCA, factPVJJICFNBQDX, fact4TNXZWQOYZGY, factTXIOMYXRTPK3, factE526ZCFHQUQT, factPZYSE4ILOBJJ, factRDE4NOJ3EOPP, factDWY6B4UJUREN, fact2LHMMYWDLNIT, factC6PVEPGFDMLG, factCOYCV6L2UWFB, factOFXZNENKVH7E, factJIG44HV7NDPD, factM5VARAEDYMKM, factWXBANMIKCNWE, factQY6J33CZRBSK, factJN2DDTP7KECL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false factYCNCYR4TDGF4) (dec_false factKDTZVQAMPIOX) (dec_false factJGABI574BO5N) (dec_false factON227E2TVJV5) (dec_false factS3OEHKMECPEP) (dec_false factAQ75VV7C6OQV) (dec_false factVM5KIKJXFJCA) (dec_false factPVJJICFNBQDX) (dec_false fact4TNXZWQOYZGY) (dec_false factTXIOMYXRTPK3) (dec_false factE526ZCFHQUQT) (dec_true factPZYSE4ILOBJJ) (dec_true factRDE4NOJ3EOPP) (dec_true factDWY6B4UJUREN) (dec_true fact2LHMMYWDLNIT) (dec_false factC6PVEPGFDMLG) (dec_false factCOYCV6L2UWFB) (dec_false factOFXZNENKVH7E) (dec_false factJIG44HV7NDPD) (dec_true factM5VARAEDYMKM) (dec_true factWXBANMIKCNWE) (dec_true factQY6J33CZRBSK) (dec_true factJN2DDTP7KECL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, factPMF4BP53HPU3, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨factSHINBI4JQM7R, factSO2IB236VC3I, factTERYWEF5UQGJ, factCN3XXR7T3Z3C, factM6ZEQ5RJ7RAP, factVGBITW6UUHDU, fact5MVV4PFVDTEC, factRZ2NHTBYOZTA, fact33LXC6A4XUDJ, fact3KNXJIYICACI, fact3THVBOOELAGL, factVFGMPZDRYWEF, factQ5AITKK77PQX, fact5LYUXGZUTLNN, fact3ITZPDW3DAYM, fact47KDTJ3QXK4I, factRUHFSQGUNWRB, factVAR4ULGMQ4HG, factMBIQHFMDDHTG, factKIMAC36Q3U6Q, factME4E2QFSNKTL, fact3IWKRSSPZ27B, factKCFZZG6UMWY6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true factSHINBI4JQM7R) (dec_false factSO2IB236VC3I) (dec_false factTERYWEF5UQGJ) (dec_false factCN3XXR7T3Z3C) (dec_false factM6ZEQ5RJ7RAP) (dec_false factVGBITW6UUHDU) (dec_false fact5MVV4PFVDTEC) (dec_false factRZ2NHTBYOZTA) (dec_false fact33LXC6A4XUDJ) (dec_false fact3KNXJIYICACI) (dec_false fact3THVBOOELAGL) (dec_true factVFGMPZDRYWEF) (dec_true factQ5AITKK77PQX) (dec_true fact5LYUXGZUTLNN) (dec_true fact3ITZPDW3DAYM) (dec_false fact47KDTJ3QXK4I) (dec_false factRUHFSQGUNWRB) (dec_false factVAR4ULGMQ4HG) (dec_false factMBIQHFMDDHTG) (dec_true factKIMAC36Q3U6Q) (dec_true factME4E2QFSNKTL) (dec_true fact3IWKRSSPZ27B) (dec_true factKCFZZG6UMWY6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact4B4MT7QMDR23, realises1044⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.factOGJP5776FFUT, factJUTQ5DHB5G6L, factX3XYK5RSHIUW, factSD6BEWO57V4E, Shared01.factKUIBOA5ARN3V, Shared01.factYEKIADUOE2K2, Shared01.factLL5P6OB2LP7F, Shared01.factHVKQ2WHNB5F4, Shared01.factWCCQZ2RN2Y7D, Shared01.fact3ATHGNG35VPI, Shared01.factW5JQZ6B3GRIX, Shared01.factPL572ZCMHPGT, fact7TENY7D4B75Z, Shared01.factICY5CZUVQO3D, Shared01.fact5FH6ZUBADDVI, Shared01.factFNFNIGHQPCF5, factZXH5LCV453IK, factZXKVF4V36YIG, factOZVTMSBCS572, Shared01.factCFMPTTPWDXKK, Shared01.factSBTXJWIDIFBM, Shared01.factCI7IZYJA3LC2, Shared01.factXS7G6E3GEEG5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false Shared01.factOGJP5776FFUT) (dec_false factJUTQ5DHB5G6L) (dec_false factX3XYK5RSHIUW) (dec_false factSD6BEWO57V4E) (dec_true Shared01.factKUIBOA5ARN3V) (dec_true Shared01.factYEKIADUOE2K2) (dec_true Shared01.factLL5P6OB2LP7F) (dec_false Shared01.factHVKQ2WHNB5F4) (dec_false Shared01.factWCCQZ2RN2Y7D) (dec_false Shared01.fact3ATHGNG35VPI) (dec_false Shared01.factW5JQZ6B3GRIX) (dec_true Shared01.factPL572ZCMHPGT) (dec_true fact7TENY7D4B75Z) (dec_true Shared01.factICY5CZUVQO3D) (dec_true Shared01.fact5FH6ZUBADDVI) (dec_false Shared01.factFNFNIGHQPCF5) (dec_false factZXH5LCV453IK) (dec_false factZXKVF4V36YIG) (dec_false factOZVTMSBCS572) (dec_true Shared01.factCFMPTTPWDXKK) (dec_true Shared01.factSBTXJWIDIFBM) (dec_true Shared01.factCI7IZYJA3LC2) (dec_true Shared01.factXS7G6E3GEEG5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.factRWIEUOA7P5KA, realises1047⟩
-- 00000000000111111001111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1099 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨factDXEUWO6RTJI2, factI44ZA26VRFWC, factSWOWTHAVRUFJ, factIBO4MM2JIIOK, factGS6IPZXHMW7M, fact5ZAHNZUWXYH6, factQHAK3F2AQBN5, factLD55EAFJHOLS, factLBVCLK6CSYL6, factN5SE2V2FRCYX, factA5PX2BFZU45R, factBPREHDR5NITM, factTLH4T7WH2ADQ, factAIYSM4LUYE7F, fact6UVGEVYBKNXJ, factFMGCWO7D4ACP, factTKTO6NKD7Y5N, factFGP2ADCKQX46, fact2RL74GQQZCWI, factE4LSHOKLARSK, factOBW6BH4SVJRD, fact3QIXWDOAIAL3, factKL2BRWV3K67F⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1099 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  Core.mk_realises 7993344 (dec_false factDXEUWO6RTJI2) (dec_false factI44ZA26VRFWC) (dec_false factSWOWTHAVRUFJ) (dec_false factIBO4MM2JIIOK) (dec_false factGS6IPZXHMW7M) (dec_false fact5ZAHNZUWXYH6) (dec_false factQHAK3F2AQBN5) (dec_false factLD55EAFJHOLS) (dec_false factLBVCLK6CSYL6) (dec_false factN5SE2V2FRCYX) (dec_false factA5PX2BFZU45R) (dec_true factBPREHDR5NITM) (dec_true factTLH4T7WH2ADQ) (dec_true factAIYSM4LUYE7F) (dec_true fact6UVGEVYBKNXJ) (dec_true factFMGCWO7D4ACP) (dec_true factTKTO6NKD7Y5N) (dec_false factFGP2ADCKQX46) (dec_false fact2RL74GQQZCWI) (dec_true factE4LSHOKLARSK) (dec_true factOBW6BH4SVJRD) (dec_true fact3QIXWDOAIAL3) (dec_true factKL2BRWV3K67F)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1099 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, factZEAEB3BBTAPE, realises1099⟩
-- 00001000000111111001111: closed-extension(product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1101 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact7GGOMP4I4NU3, factHLHTZJYWJ76J, factZ7EHEPEJL2DT, factTOLBY2OPE63W, factG6B5BVXD37PS, factZSNHIZ76OCNJ, factPFHYUSW5JQIB, factYT5U55PMUVGI, factX2KIB7ORLTAX, factIWSC6SPYXJBM, factXOBB4F2ELVP4, factKIE6UFOOEHBW, factHYML4HISVTZG, factWWTVFZHJJXTF, factEXRWQLOLGBBM, factBMIUVAA7IX5U, factPPYBCCN3AUXS, factFEMHVNKY75IW, factYMZKC5ZZTWVT, fact5JZQGTNJ4ZQJ, factH7TFJLVR7OIJ, factLXX7OBDZHACT, factULPXXAN5BO6Y⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1101 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  Core.mk_realises 7993360 (dec_false fact7GGOMP4I4NU3) (dec_false factHLHTZJYWJ76J) (dec_false factZ7EHEPEJL2DT) (dec_false factTOLBY2OPE63W) (dec_true factG6B5BVXD37PS) (dec_false factZSNHIZ76OCNJ) (dec_false factPFHYUSW5JQIB) (dec_false factYT5U55PMUVGI) (dec_false factX2KIB7ORLTAX) (dec_false factIWSC6SPYXJBM) (dec_false factXOBB4F2ELVP4) (dec_true factKIE6UFOOEHBW) (dec_true factHYML4HISVTZG) (dec_true factWWTVFZHJJXTF) (dec_true factEXRWQLOLGBBM) (dec_true factBMIUVAA7IX5U) (dec_true factPPYBCCN3AUXS) (dec_false factFEMHVNKY75IW) (dec_false factYMZKC5ZZTWVT) (dec_true fact5JZQGTNJ4ZQJ) (dec_true factH7TFJLVR7OIJ) (dec_true factLXX7OBDZHACT) (dec_true factULPXXAN5BO6Y)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, factAZR4NJ3LAF4T, realises1101⟩
-- 00001110111111111001111: nat-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1109 : (¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T1Space TopologyByExample.NatTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T2Space TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace) ∧ (CompactSpace TopologyByExample.NatTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTopScottSpace) ∧ (PrespectralSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(Finite TopologyByExample.NatTopScottSpace)) ∧ (Countable TopologyByExample.NatTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.NatTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.NatTopScottSpace) ∧ (BaireSpace TopologyByExample.NatTopScottSpace) := ⟨Shared01.factOKJUHPZIUWTR, Shared01.factQD4DD52PRMTR, Shared01.factAVLKAHSJ3CPE, Shared01.factXITP4BSNYBRS, Shared01.factDSW6MX5D65NM, Shared01.factQA7DCG3A62HA, Shared01.fact7A7VBIZT7M5T, Shared01.fact5UM4TTQW5FL6, Shared01.factOEZZWKPIXIZM, Shared01.factALZV6OB27M36, Shared01.factZXJUV5CLLBTX, Shared01.factFX44AZGZRC3D, Shared01.factAAAFGIPYQYHS, Shared01.factC6EDI6ZOXDDB, Shared01.fact6K5GXVBL2ABJ, Shared01.factVLO7RM7YHXUQ, Shared01.fact2VK2RF4USP5R, Shared01.fact7QQHVJKBGLVD, Shared01.factPY63BF6HWITM, Shared01.factXE5CXQ56HP4I, Shared01.factXV6B2QFI6RBE, Shared01.fact46I3YX5YSTQR, Shared01.factURCCWVJ5CPHC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1109 : Core.studyRow (TopologyByExample.NatTopScottSpace) = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  Core.mk_realises 7995248 (dec_false Shared01.factOKJUHPZIUWTR) (dec_false Shared01.factQD4DD52PRMTR) (dec_false Shared01.factAVLKAHSJ3CPE) (dec_false Shared01.factXITP4BSNYBRS) (dec_true Shared01.factDSW6MX5D65NM) (dec_true Shared01.factQA7DCG3A62HA) (dec_true Shared01.fact7A7VBIZT7M5T) (dec_false Shared01.fact5UM4TTQW5FL6) (dec_true Shared01.factOEZZWKPIXIZM) (dec_true Shared01.factALZV6OB27M36) (dec_true Shared01.factZXJUV5CLLBTX) (dec_true Shared01.factFX44AZGZRC3D) (dec_true Shared01.factAAAFGIPYQYHS) (dec_true Shared01.factC6EDI6ZOXDDB) (dec_true Shared01.fact6K5GXVBL2ABJ) (dec_true Shared01.factVLO7RM7YHXUQ) (dec_true Shared01.fact2VK2RF4USP5R) (dec_false Shared01.fact7QQHVJKBGLVD) (dec_false Shared01.factPY63BF6HWITM) (dec_true Shared01.factXE5CXQ56HP4I) (dec_true Shared01.factXV6B2QFI6RBE) (dec_true Shared01.fact46I3YX5YSTQR) (dec_true Shared01.factURCCWVJ5CPHC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTopScottSpace), inferInstance, Shared01.fact3LZTLRILLSOZ, realises1109⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨factPOYFER47BDTU, factASEV47JAYMFY, factCHRDM5EIWRKP, fact6MI7SYAUFRH6, factX7N3T2O2MKIW, factLD2IYQHUP4MF, fact2M2TYJ2TLBYJ, factJJK7LWLXE7VS, fact33OEZFUQMNR6, factMUZAFAQ6XMMS, factV2D2UZOTKBTJ, factQQLCZ4RSPDLP, factUTKBFVOPNWTO, factTJG2GUBI4DTY, factCT2G4S5TRAJE, factU7OWNJA755TG, factM37HRZVVGF5D, factJIRW43NI4NYC, factDPF2I574AVUB, factIBYYREUTVF3D, factC5L2FHSSWINS, factP5AGPU52T4SW, factX4AEB5NPNWBF⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false factPOYFER47BDTU) (dec_false factASEV47JAYMFY) (dec_false factCHRDM5EIWRKP) (dec_false fact6MI7SYAUFRH6) (dec_false factX7N3T2O2MKIW) (dec_false factLD2IYQHUP4MF) (dec_false fact2M2TYJ2TLBYJ) (dec_false factJJK7LWLXE7VS) (dec_false fact33OEZFUQMNR6) (dec_false factMUZAFAQ6XMMS) (dec_false factV2D2UZOTKBTJ) (dec_true factQQLCZ4RSPDLP) (dec_false factUTKBFVOPNWTO) (dec_true factTJG2GUBI4DTY) (dec_false factCT2G4S5TRAJE) (dec_false factU7OWNJA755TG) (dec_false factM37HRZVVGF5D) (dec_false factJIRW43NI4NYC) (dec_false factDPF2I574AVUB) (dec_true factIBYYREUTVF3D) (dec_true factC5L2FHSSWINS) (dec_true factP5AGPU52T4SW) (dec_false factX4AEB5NPNWBF)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact3Z5OORNZPZDR, realises1123⟩
-- 00000000000101010001110: sum(sum(opc-discrete-naturals-plus-discrete-naturals, right-order-rational-unit-interval), cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1125 : (¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)))) := ⟨factYOGEUAENMTRT, factMTPV6QR5WUNE, factQPR4H7BRO3T2, fact7Q2AATZXWV6T, factXMA3QN2KGAE2, factJHIEBEONWFLB, fact5MT46ZJ72F25, fact6CKIJKSAE6GD, factII326NO7G6BX, fact4HCG4T754INW, factVUCDMB3WUMKM, factE6WHAMNQFE5I, factW37LGDP7IGX4, factJZDLFLISK5D4, factX7DQWHVIKCHT, factW6OBQ42HPQMP, factLBYKLLWQ5FAH, factDVMW7FAMAHOJ, factJNFCCDD4M2ZY, factVWQNWF3UR5MR, factTH4CLKBQVVJ2, factQI3KP3G3TN2H, factLEPRLJU22COL⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1125 : Core.studyRow (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  Core.mk_realises 3713024 (dec_false factYOGEUAENMTRT) (dec_false factMTPV6QR5WUNE) (dec_false factQPR4H7BRO3T2) (dec_false fact7Q2AATZXWV6T) (dec_false factXMA3QN2KGAE2) (dec_false factJHIEBEONWFLB) (dec_false fact5MT46ZJ72F25) (dec_false fact6CKIJKSAE6GD) (dec_false factII326NO7G6BX) (dec_false fact4HCG4T754INW) (dec_false factVUCDMB3WUMKM) (dec_true factE6WHAMNQFE5I) (dec_false factW37LGDP7IGX4) (dec_true factJZDLFLISK5D4) (dec_false factX7DQWHVIKCHT) (dec_true factW6OBQ42HPQMP) (dec_false factLBYKLLWQ5FAH) (dec_false factDVMW7FAMAHOJ) (dec_false factJNFCCDD4M2ZY) (dec_true factVWQNWF3UR5MR) (dec_true factTH4CLKBQVVJ2) (dec_true factQI3KP3G3TN2H) (dec_false factLEPRLJU22COL)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1125 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3713024 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (CofiniteTopology ℕ)), inferInstance, fact2I2NOXFCBJLY, realises1125⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨Shared01.factAEMHUC5L4J4R, factHPHDXASSG3R4, factWGIIO7L3ZMXG, factW4GRTFVDTHOA, Shared01.factVSTQ6ON5QEMB, factRMYTVWXPKLTF, fact6H6OLKXBTT2M, factX2OQ5ZNPZSBA, factHFKBQ32NHOKY, factWJQOV2UC5BUT, factX7TLYCILT65V, Shared01.factD3HD3MXEX4IT, Shared01.fact4WVRJ6RB4GFD, Shared01.factVVRX2VGTOFZ7, Shared01.factY3YHFXELZNPC, factZD7CKB64YP3A, factQWD3UF5NHYIS, factWVVWKDI5VC27, factEA3MMEKVCHRJ, Shared01.fact36CO7AKVKA7W, Shared01.fact2GGIK63WBVN5, Shared01.fact3JJARZWJPKQS, Shared01.factECMMOEHEANGT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false Shared01.factAEMHUC5L4J4R) (dec_false factHPHDXASSG3R4) (dec_false factWGIIO7L3ZMXG) (dec_false factW4GRTFVDTHOA) (dec_false Shared01.factVSTQ6ON5QEMB) (dec_false factRMYTVWXPKLTF) (dec_false fact6H6OLKXBTT2M) (dec_false factX2OQ5ZNPZSBA) (dec_false factHFKBQ32NHOKY) (dec_false factWJQOV2UC5BUT) (dec_false factX7TLYCILT65V) (dec_true Shared01.factD3HD3MXEX4IT) (dec_true Shared01.fact4WVRJ6RB4GFD) (dec_true Shared01.factVVRX2VGTOFZ7) (dec_false Shared01.factY3YHFXELZNPC) (dec_false factZD7CKB64YP3A) (dec_false factQWD3UF5NHYIS) (dec_false factWVVWKDI5VC27) (dec_false factEA3MMEKVCHRJ) (dec_true Shared01.fact36CO7AKVKA7W) (dec_true Shared01.fact2GGIK63WBVN5) (dec_true Shared01.fact3JJARZWJPKQS) (dec_true Shared01.factECMMOEHEANGT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared01.factCFJUNEVXFJ24, realises1129⟩
-- 11001000000110000001000: cofinite-point-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1210 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (T1Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (Countable (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) := ⟨Shared01.factLT73WG5DN6AO, Shared01.factYKDEM2SQSE5L, Shared01.factP33OSG3ZZV7O, Shared01.factY5H3ARUUFUCB, Shared01.factH25Q6Q26W4KE, Shared01.factOMS5LBJAC4AD, Shared01.fact5CVETYIERHCU, Shared01.factI7EWKF22L4AY, Shared01.fact6KM3ITW6CWP5, Shared01.factTLAXEN7OIGYK, Shared01.factFJOQ32S5TP24, Shared01.factICZWEKOJCG3K, Shared01.factMJDPF4EHNRZE, Shared01.factHHEU3SVGFQ5O, Shared01.fact663XGMPR6GN6, Shared01.factDA46S3PNU7EK, Shared01.factRWKSDDU3W7JJ, Shared01.factV3DT5NS33RWO, Shared01.factP6ZHEUKUQ5ZF, Shared01.factNWBOBXMPR5SI, Shared01.factVVCAR6VBY4LI, Shared01.factOL5NZO2IJWHW, Shared01.factUYGVHZMSINYN⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1210 : Core.studyRow (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (530451 : Nat).testBit i.val) :=
  Core.mk_realises 530451 (dec_true Shared01.factLT73WG5DN6AO) (dec_true Shared01.factYKDEM2SQSE5L) (dec_false Shared01.factP33OSG3ZZV7O) (dec_false Shared01.factY5H3ARUUFUCB) (dec_true Shared01.factH25Q6Q26W4KE) (dec_false Shared01.factOMS5LBJAC4AD) (dec_false Shared01.fact5CVETYIERHCU) (dec_false Shared01.factI7EWKF22L4AY) (dec_false Shared01.fact6KM3ITW6CWP5) (dec_false Shared01.factTLAXEN7OIGYK) (dec_false Shared01.factFJOQ32S5TP24) (dec_true Shared01.factICZWEKOJCG3K) (dec_true Shared01.factMJDPF4EHNRZE) (dec_false Shared01.factHHEU3SVGFQ5O) (dec_false Shared01.fact663XGMPR6GN6) (dec_false Shared01.factDA46S3PNU7EK) (dec_false Shared01.factRWKSDDU3W7JJ) (dec_false Shared01.factV3DT5NS33RWO) (dec_false Shared01.factP6ZHEUKUQ5ZF) (dec_true Shared01.factNWBOBXMPR5SI) (dec_false Shared01.factVVCAR6VBY4LI) (dec_false Shared01.factOL5NZO2IJWHW) (dec_false Shared01.factUYGVHZMSINYN)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1210 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (530451 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point), inferInstance, Shared01.factIPW3SVMLMY6Q, realises1210⟩
-- 11001000000110000001001: cofinite-point-duplicate-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1211 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨Shared01.factMQI7XCPKIZJB, Shared01.factZ5MV2R4JLVMP, Shared01.factCPL7DKUHSWBT, Shared01.factMSKKJ34WFE5R, fact7FVULJ72FX2P, Shared01.factTLK34LQL37HB, Shared01.fact3443OLXCFLVN, Shared01.fact2VV3WBITTURF, Shared01.factNYSZABJMFZBX, Shared01.factNXIXAW7L3GDT, Shared01.factCUUTJCTXW5GQ, Shared01.factYCW6QNJZUAZ6, Shared01.factGCNQRPCRJLRD, Shared01.factYW3AD7J5UI4U, Shared01.factTWBHECYNZJKR, Shared01.factSH7XNF6QUKFF, Shared01.factZBNN7XDM2SF6, Shared01.fact36NSD6LUJZCK, Shared01.factL6TDZFK4YAIJ, Shared01.factMLHI6ZJZVTBB, Shared01.factMIMM543C2ZXN, Shared01.factTQFDTVQRBLNH, Shared01.factD3M7KP7KBTFA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1211 : Core.studyRow (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4724755 : Nat).testBit i.val) :=
  Core.mk_realises 4724755 (dec_true Shared01.factMQI7XCPKIZJB) (dec_true Shared01.factZ5MV2R4JLVMP) (dec_false Shared01.factCPL7DKUHSWBT) (dec_false Shared01.factMSKKJ34WFE5R) (dec_true fact7FVULJ72FX2P) (dec_false Shared01.factTLK34LQL37HB) (dec_false Shared01.fact3443OLXCFLVN) (dec_false Shared01.fact2VV3WBITTURF) (dec_false Shared01.factNYSZABJMFZBX) (dec_false Shared01.factNXIXAW7L3GDT) (dec_false Shared01.factCUUTJCTXW5GQ) (dec_true Shared01.factYCW6QNJZUAZ6) (dec_true Shared01.factGCNQRPCRJLRD) (dec_false Shared01.factYW3AD7J5UI4U) (dec_false Shared01.factTWBHECYNZJKR) (dec_false Shared01.factSH7XNF6QUKFF) (dec_false Shared01.factZBNN7XDM2SF6) (dec_false Shared01.fact36NSD6LUJZCK) (dec_false Shared01.factL6TDZFK4YAIJ) (dec_true Shared01.factMLHI6ZJZVTBB) (dec_false Shared01.factMIMM543C2ZXN) (dec_false Shared01.factTQFDTVQRBLNH) (dec_true Shared01.factD3M7KP7KBTFA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724755 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, Shared01.factLNVISLRGUV2C, realises1211⟩
-- 00000000000110000001001: sum(sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (Countable (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨factEV6NP5VBNHY6, factFMMV6H6EL7GJ, factHVARB2O5APLJ, factBHJVFGUS6BSP, fact6BLG3YOP2BSE, fact2QMECKLMUQU5, factNOGZ37OY2FNG, factPMF2D2RQMU5R, factFRMTSRZDG3DK, factA7SPWKAZTW6R, factK4YY62R5DMNS, factDBDABQT6MGBM, factOWQRPP4SVVVQ, factRFZE62GPZEGM, factFQKES6XRSFP6, factT7GAZYLBCJXB, factQ3KXZN3YNUPT, fact56JEAGFIYL7D, fact6P7I4OTWKQJ2, fact5H3FB45CVTY3, factJV6IB7M4KNT6, factZX36ITPZ7JCS, fact65DGH4IW7XDD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1213 : Core.studyRow (((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4724736 : Nat).testBit i.val) :=
  Core.mk_realises 4724736 (dec_false factEV6NP5VBNHY6) (dec_false factFMMV6H6EL7GJ) (dec_false factHVARB2O5APLJ) (dec_false factBHJVFGUS6BSP) (dec_false fact6BLG3YOP2BSE) (dec_false fact2QMECKLMUQU5) (dec_false factNOGZ37OY2FNG) (dec_false factPMF2D2RQMU5R) (dec_false factFRMTSRZDG3DK) (dec_false factA7SPWKAZTW6R) (dec_false factK4YY62R5DMNS) (dec_true factDBDABQT6MGBM) (dec_true factOWQRPP4SVVVQ) (dec_false factRFZE62GPZEGM) (dec_false factFQKES6XRSFP6) (dec_false factT7GAZYLBCJXB) (dec_false factQ3KXZN3YNUPT) (dec_false fact56JEAGFIYL7D) (dec_false fact6P7I4OTWKQJ2) (dec_true fact5H3FB45CVTY3) (dec_false factJV6IB7M4KNT6) (dec_false factZX36ITPZ7JCS) (dec_true fact65DGH4IW7XDD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724736 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, fact64ABYSA2NRJE, realises1213⟩
-- 00001000000110000000000: sum(sum(telophase, product(cofinite-naturals, spec-reals)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1214 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact5RTNVDDU2WYP, fact6SOEFJSRYVSW, factAPSXT7PTGZU7, factZQHJFAPNBMS4, factHAC5TD3WIKWZ, factJXH77E33TSCM, fact7CYCVPGCXWNF, factKDEOGNJUR5C6, factOPANGKFNSCKB, factMUN3I5BNQ2FK, factXUIPTNI4QXV4, factA5Q6B674KCMC, factN5TQMADNAR2O, factEKWD6STYYYOE, factNU2URTRC3TDG, factBVQTMV6BWAMM, factBZVPETMI5VIL, factVZXWYFKY2MD4, factFWXPOIMLJ6IC, factKUFBYTGURQPC, fact7B4EX7FOSCL3, factHBK6V36UXOPN, factIIHN6ALM3CCW⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1214 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6160 : Nat).testBit i.val) :=
  Core.mk_realises 6160 (dec_false fact5RTNVDDU2WYP) (dec_false fact6SOEFJSRYVSW) (dec_false factAPSXT7PTGZU7) (dec_false factZQHJFAPNBMS4) (dec_true factHAC5TD3WIKWZ) (dec_false factJXH77E33TSCM) (dec_false fact7CYCVPGCXWNF) (dec_false factKDEOGNJUR5C6) (dec_false factOPANGKFNSCKB) (dec_false factMUN3I5BNQ2FK) (dec_false factXUIPTNI4QXV4) (dec_true factA5Q6B674KCMC) (dec_true factN5TQMADNAR2O) (dec_false factEKWD6STYYYOE) (dec_false factNU2URTRC3TDG) (dec_false factBVQTMV6BWAMM) (dec_false factBZVPETMI5VIL) (dec_false factVZXWYFKY2MD4) (dec_false factFWXPOIMLJ6IC) (dec_false factKUFBYTGURQPC) (dec_false fact7B4EX7FOSCL3) (dec_false factHBK6V36UXOPN) (dec_false factIIHN6ALM3CCW)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6160 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, factGCYWSY4RSTKI, realises1214⟩
-- 00001000000110000000001: sum(sum(telophase, product(cofinite-reals, spec-reals)), cofinite-point-duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1215 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))) ∧ (BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) := ⟨factI5AG65I53MJT, factYNVGZXMQPVQW, factSTK4Y53O7VRC, factTOET3YO6JPTN, factLHQLYJQ7H4JI, factT4QJL3HWDNRI, fact6OBX5DHZTCVJ, factRMJ7HN7HJ73S, factAAW3DKH4OPGB, factYBXKFDF7CWGW, factGVSW7QJPRVZP, factNHYVKS42QZGS, factJD4DI2T2URTF, factP7J5Q2ZVWI5M, factULLOFSUAXPNY, factYUU5V7RVP5GW, factNBFWXASSNAVJ, factHCHRBFYZXIV6, factT3IDZLTBMRHE, factLMU4VJAUOU2K, factBCHA3DNKQWZU, factVM4CCJ44MXWM, factN3E25OYMH4HV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1215 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) = (fun i ↦ (4200464 : Nat).testBit i.val) :=
  Core.mk_realises 4200464 (dec_false factI5AG65I53MJT) (dec_false factYNVGZXMQPVQW) (dec_false factSTK4Y53O7VRC) (dec_false factTOET3YO6JPTN) (dec_true factLHQLYJQ7H4JI) (dec_false factT4QJL3HWDNRI) (dec_false fact6OBX5DHZTCVJ) (dec_false factRMJ7HN7HJ73S) (dec_false factAAW3DKH4OPGB) (dec_false factYBXKFDF7CWGW) (dec_false factGVSW7QJPRVZP) (dec_true factNHYVKS42QZGS) (dec_true factJD4DI2T2URTF) (dec_false factP7J5Q2ZVWI5M) (dec_false factULLOFSUAXPNY) (dec_false factYUU5V7RVP5GW) (dec_false factNBFWXASSNAVJ) (dec_false factHCHRBFYZXIV6) (dec_false factT3IDZLTBMRHE) (dec_false factLMU4VJAUOU2K) (dec_false factBCHA3DNKQWZU) (dec_false factVM4CCJ44MXWM) (dec_true factN3E25OYMH4HV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))), inferInstance, factQWZ3UHPRJM2T, realises1215⟩
-- 00001000000110000001001: sum(cofinite-point-duplicate-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1217 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨factX6PQMM5UYN6V, factV2UYZRAPIZHV, factIVJQGZZOYCBO, fact4DZTAUYMPMEQ, factP5JDLW3D35S4, factTA2RGDYNPLLR, fact2VONCLQY7YBN, factIMP5I3YOZT4G, factQLDGHLK2PAAD, factPMDIAJF55NRO, factQCOTQE4SC56X, fact5AEWLRVFQNLA, factLWEKX4CMLI7J, factDZY2GNS2EIX7, factX2RBTYKZUWGV, factHCMCSMKIDPBM, factO3N5EI2SOISN, factW5WQGYWFDCEK, factVZVCZQXJSRP5, factMIZMQN62IEOS, factFFOVWLYDAGDJ, factFKKWSCXXMBPX, factZXLBS6X6I4A3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1217 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4724752 : Nat).testBit i.val) :=
  Core.mk_realises 4724752 (dec_false factX6PQMM5UYN6V) (dec_false factV2UYZRAPIZHV) (dec_false factIVJQGZZOYCBO) (dec_false fact4DZTAUYMPMEQ) (dec_true factP5JDLW3D35S4) (dec_false factTA2RGDYNPLLR) (dec_false fact2VONCLQY7YBN) (dec_false factIMP5I3YOZT4G) (dec_false factQLDGHLK2PAAD) (dec_false factPMDIAJF55NRO) (dec_false factQCOTQE4SC56X) (dec_true fact5AEWLRVFQNLA) (dec_true factLWEKX4CMLI7J) (dec_false factDZY2GNS2EIX7) (dec_false factX2RBTYKZUWGV) (dec_false factHCMCSMKIDPBM) (dec_false factO3N5EI2SOISN) (dec_false factW5WQGYWFDCEK) (dec_false factVZVCZQXJSRP5) (dec_true factMIZMQN62IEOS) (dec_false factFFOVWLYDAGDJ) (dec_false factFKKWSCXXMBPX) (dec_true factZXLBS6X6I4A3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4724752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, factTBPZK5FMDGE6, realises1217⟩
-- 10000000000110000000000: sum(sum(telophase, product(cofinite-reals, nat-upper-alexandrov)), cofinite-point-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1218 : (TopologyByExample.TDSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (CompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)))) := ⟨fact5QDSW3PFIQAZ, factYVXPUUGDX73M, factUMVSGRYVV7OM, factOIID22VB64OZ, factEGMK7TCX6M42, factMA54BZENCCJ7, fact5ZNZ4ZWHTCHV, factM2JYLXWIULQ3, factD4CDOWEHADWU, factLU5JVYKUAR7J, factXKSXZEWOZ36M, factOOB55D3BLEIC, factZYHEMHHYBHL5, fact7FFMQ5FIF3SB, factDQ2DJ77LU3B4, factMMKIVSO72EQ5, factGPE7WTFP2LY4, factSKMQELE2TAY2, factRCKGC6TWF76U, factAAGSNIG6V2QS, factKQT4YY3E5JUO, factA4J72NVSZ5SW, factD3EWDDDMQA42⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1218 : Core.studyRow (((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (6145 : Nat).testBit i.val) :=
  Core.mk_realises 6145 (dec_true fact5QDSW3PFIQAZ) (dec_false factYVXPUUGDX73M) (dec_false factUMVSGRYVV7OM) (dec_false factOIID22VB64OZ) (dec_false factEGMK7TCX6M42) (dec_false factMA54BZENCCJ7) (dec_false fact5ZNZ4ZWHTCHV) (dec_false factM2JYLXWIULQ3) (dec_false factD4CDOWEHADWU) (dec_false factLU5JVYKUAR7J) (dec_false factXKSXZEWOZ36M) (dec_true factOOB55D3BLEIC) (dec_true factZYHEMHHYBHL5) (dec_false fact7FFMQ5FIF3SB) (dec_false factDQ2DJ77LU3B4) (dec_false factMMKIVSO72EQ5) (dec_false factGPE7WTFP2LY4) (dec_false factSKMQELE2TAY2) (dec_false factRCKGC6TWF76U) (dec_false factAAGSNIG6V2QS) (dec_false factKQT4YY3E5JUO) (dec_false factA4J72NVSZ5SW) (dec_false factD3EWDDDMQA42)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6145 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)), inferInstance, factODADFT54YYV6, realises1218⟩
-- 00000000000100000001110: sum(product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1273 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact72JYBYGBVFGS, factERX7HJMG4GPN, fact4QVYV3C3RBPN, factKKBTXWTHOY3L, factTXI4PP3LPQH2, factA4UKZ32YU4AZ, fact33OJODCAI5HU, factTCFQ2SR63HDG, factXHBR5BT56QGV, fact67WNMJZTKSFO, fact4NXAXJKCW3XJ, fact6R2Z54I6L5V2, factQ7QG35N6OF4Q, fact3MON2YJESNQE, factKDMKNOAPJ6SY, factW7UEGR4LPI5C, factJS6WQR4V2ZT3, factLF2HANZ5YUMY, factH2SI6MABRLRV, fact3JQZTASTZWAD, factOF5KSFQBBGOD, factK5D5CVUV3NFU, factIAHFJCOORDEG⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1273 : Core.studyRow ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  Core.mk_realises 3672064 (dec_false fact72JYBYGBVFGS) (dec_false factERX7HJMG4GPN) (dec_false fact4QVYV3C3RBPN) (dec_false factKKBTXWTHOY3L) (dec_false factTXI4PP3LPQH2) (dec_false factA4UKZ32YU4AZ) (dec_false fact33OJODCAI5HU) (dec_false factTCFQ2SR63HDG) (dec_false factXHBR5BT56QGV) (dec_false fact67WNMJZTKSFO) (dec_false fact4NXAXJKCW3XJ) (dec_true fact6R2Z54I6L5V2) (dec_false factQ7QG35N6OF4Q) (dec_false fact3MON2YJESNQE) (dec_false factKDMKNOAPJ6SY) (dec_false factW7UEGR4LPI5C) (dec_false factJS6WQR4V2ZT3) (dec_false factLF2HANZ5YUMY) (dec_false factH2SI6MABRLRV) (dec_true fact3JQZTASTZWAD) (dec_true factOF5KSFQBBGOD) (dec_true factK5D5CVUV3NFU) (dec_false factIAHFJCOORDEG)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact3XWD5TAXOQXQ, realises1273⟩
-- 00001000000110000001110: sum(open-extension(coded-cylinder-space), nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1287 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨factTLYFWGPH2IY3, factKIMDEWX4SDNF, factE2YNMQS3VIG3, factRKCVXHKLZBBK, fact4QKOELXNEC6Y, factNG7BNNGTQV74, factOF2JMWDUH7QI, factPXUP4K4GCLQX, fact7JOE4A7CRQMH, factXZAH3HRKZRUB, factHC4VNN6YYLJ6, factEHUJU3YLQOJB, factHIJZNEAIQ3JY, factJOOVO2UOBOUX, fact3SRL6XP33G5N, fact4RXYKMRKY6JD, factZKUQOHTQX7ZI, factZDMOVLLMWGZL, factAV3OYTDP6MAL, factK757FFK3BNVK, factCKXBEKXUJWYS, factU64SCJAOEUJ7, factBSVVAUX35TRC⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1287 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3676176 : Nat).testBit i.val) :=
  Core.mk_realises 3676176 (dec_false factTLYFWGPH2IY3) (dec_false factKIMDEWX4SDNF) (dec_false factE2YNMQS3VIG3) (dec_false factRKCVXHKLZBBK) (dec_true fact4QKOELXNEC6Y) (dec_false factNG7BNNGTQV74) (dec_false factOF2JMWDUH7QI) (dec_false factPXUP4K4GCLQX) (dec_false fact7JOE4A7CRQMH) (dec_false factXZAH3HRKZRUB) (dec_false factHC4VNN6YYLJ6) (dec_true factEHUJU3YLQOJB) (dec_true factHIJZNEAIQ3JY) (dec_false factJOOVO2UOBOUX) (dec_false fact3SRL6XP33G5N) (dec_false fact4RXYKMRKY6JD) (dec_false factZKUQOHTQX7ZI) (dec_false factZDMOVLLMWGZL) (dec_false factAV3OYTDP6MAL) (dec_true factK757FFK3BNVK) (dec_true factCKXBEKXUJWYS) (dec_true factU64SCJAOEUJ7) (dec_false factBSVVAUX35TRC)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676176 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, factCIRQASHO224O, realises1287⟩
-- 10000000000100000000100: sum(sum(long-ray, product(telophase, nat-upper-alexandrov)), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1289 : (TopologyByExample.TDSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Countable (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (FirstCountableTopology (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(SecondCountableTopology (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(BaireSpace (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨factTTMW7QDDPOLF, factBH7GH5NCYRJU, fact7C6PDDO4E2Q4, factRUMCWV33EAKA, factPV7HHBSPRUSV, factQB5LTDMP5H4K, factFWK3UBHWVXBE, factES7MPSFXKZQ2, factJQKWD4AGDJA5, factDM3EPC7F6EUW, factDHU7YG3TLCKJ, factT3KGVEMB7EZD, factQT7SINWDWJIG, factZ2KG43IVJS3T, fact5EPI7H6QCR5E, factKDJI22LQWW3B, fact5WEWXYAK6CKN, factDTYLTLWIDLLR, factXTJRNX4XAPED, factATJUKW5DOLZG, factZG6I6E6PG2AC, factG37HO5Y5NLBZ, factVJKCB4FF7FRT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1289 : Core.studyRow (((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (1050625 : Nat).testBit i.val) :=
  Core.mk_realises 1050625 (dec_true factTTMW7QDDPOLF) (dec_false factBH7GH5NCYRJU) (dec_false fact7C6PDDO4E2Q4) (dec_false factRUMCWV33EAKA) (dec_false factPV7HHBSPRUSV) (dec_false factQB5LTDMP5H4K) (dec_false factFWK3UBHWVXBE) (dec_false factES7MPSFXKZQ2) (dec_false factJQKWD4AGDJA5) (dec_false factDM3EPC7F6EUW) (dec_false factDHU7YG3TLCKJ) (dec_true factT3KGVEMB7EZD) (dec_false factQT7SINWDWJIG) (dec_false factZ2KG43IVJS3T) (dec_false fact5EPI7H6QCR5E) (dec_false factKDJI22LQWW3B) (dec_false fact5WEWXYAK6CKN) (dec_false factDTYLTLWIDLLR) (dec_false factXTJRNX4XAPED) (dec_false factATJUKW5DOLZG) (dec_true factZG6I6E6PG2AC) (dec_false factG37HO5Y5NLBZ) (dec_false factVJKCB4FF7FRT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050625 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, factRG7XUNMBMQBV, realises1289⟩
-- 10000000000100000001110: sum(coded-cylinder-space, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1293 : (TopologyByExample.TDSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨factPKHFZHCPOC7C, factNJHKT3TWWT5V, factVXXRZ2346CXV, factOBOG4TRZGGB3, factNGRG7XTSV4OY, factAL7IBNHZNOPD, factBGMRXXKWTPMY, factAGUML3VK3BG7, fact4KWD2FE6YT22, factLG5XGWCD6ODD, fact4BLTV5BSYJXJ, factCACLKPDZ56K4, factLASIZ7WLBZGO, factTGG7CAVSKH5B, factXMICQM3WN7QN, factX4B62YVZXGGW, factY5XSREDJTECP, factUOSLHB2VNGLE, factZGYIRG3YUIZJ, factAMFYPGM4IP5U, factOMAIZIAEJ3ZE, factB4W4VILNSP5A, factWPQEL2NINML3⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1293 : Core.studyRow ((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3672065 : Nat).testBit i.val) :=
  Core.mk_realises 3672065 (dec_true factPKHFZHCPOC7C) (dec_false factNJHKT3TWWT5V) (dec_false factVXXRZ2346CXV) (dec_false factOBOG4TRZGGB3) (dec_false factNGRG7XTSV4OY) (dec_false factAL7IBNHZNOPD) (dec_false factBGMRXXKWTPMY) (dec_false factAGUML3VK3BG7) (dec_false fact4KWD2FE6YT22) (dec_false factLG5XGWCD6ODD) (dec_false fact4BLTV5BSYJXJ) (dec_true factCACLKPDZ56K4) (dec_false factLASIZ7WLBZGO) (dec_false factTGG7CAVSKH5B) (dec_false factXMICQM3WN7QN) (dec_false factX4B62YVZXGGW) (dec_false factY5XSREDJTECP) (dec_false factUOSLHB2VNGLE) (dec_false factZGYIRG3YUIZJ) (dec_true factAMFYPGM4IP5U) (dec_true factOMAIZIAEJ3ZE) (dec_true factB4W4VILNSP5A) (dec_false factWPQEL2NINML3)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CodedCylinderSpace.Point) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, factQYSXCYR76WPO, realises1293⟩
-- 11001110000010000001111: cofinite-point(alexandroff-duplicate(rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1364 : (TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))))) ∧ (Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) ∧ (BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) := ⟨Shared01.fact3BIFDNZ63ZAT, Shared01.factZSYXKZRC35FY, Shared01.factJDGLXQKOOPAX, Shared01.factYURUCHBQKPUR, Shared01.factYMEPRRULYBBV, Shared01.factXEC2F55SB3JL, Shared01.factFTOK2ZP4LX3V, Shared01.fact3IBWIKM4LX5R, Shared01.fact6EKMKNQF7VF6, Shared01.fact7QWIKAPPCLMN, Shared01.factSV7EFXSWKWZR, Shared01.factZ5OZVZM6MA5W, Shared01.factVQWX6OKW6YTU, Shared01.fact3US6JHBBEJCI, Shared01.factUHIQRYE3LUCP, Shared01.fact4727LWH2DY3T, Shared01.factW4TFDDA2TJZJ, Shared01.factFZR3XJOF2GUX, Shared01.factZ77EZQ7E6CK2, Shared01.fact7QEEXKKHLR3J, Shared01.factL4PR2AKBAGSQ, Shared01.factH4RANKPWLORX, Shared01.factL7NP34JYVTV4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1364 : Core.studyRow (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) = (fun i ↦ (7868531 : Nat).testBit i.val) :=
  Core.mk_realises 7868531 (dec_true Shared01.fact3BIFDNZ63ZAT) (dec_true Shared01.factZSYXKZRC35FY) (dec_false Shared01.factJDGLXQKOOPAX) (dec_false Shared01.factYURUCHBQKPUR) (dec_true Shared01.factYMEPRRULYBBV) (dec_true Shared01.factXEC2F55SB3JL) (dec_true Shared01.factFTOK2ZP4LX3V) (dec_false Shared01.fact3IBWIKM4LX5R) (dec_false Shared01.fact6EKMKNQF7VF6) (dec_false Shared01.fact7QWIKAPPCLMN) (dec_false Shared01.factSV7EFXSWKWZR) (dec_false Shared01.factZ5OZVZM6MA5W) (dec_true Shared01.factVQWX6OKW6YTU) (dec_false Shared01.fact3US6JHBBEJCI) (dec_false Shared01.factUHIQRYE3LUCP) (dec_false Shared01.fact4727LWH2DY3T) (dec_false Shared01.factW4TFDDA2TJZJ) (dec_false Shared01.factFZR3XJOF2GUX) (dec_false Shared01.factZ77EZQ7E6CK2) (dec_true Shared01.fact7QEEXKKHLR3J) (dec_true Shared01.factL4PR2AKBAGSQ) (dec_true Shared01.factH4RANKPWLORX) (dec_true Shared01.factL7NP34JYVTV4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868531 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))), inferInstance, Shared01.factTUU7SP5XTXQ3, realises1364⟩
-- 00000000101111000001110: sum(right-order-rational-unit-interval, sum(poset-two-zeros, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1393 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨factRTMSHBCFYR2K, factUKXDO75VOK4I, factDVSZ4KRHVWMT, fact56HLKGHDWGUK, factGJ7IBIL3YRRO, factC7JGKFREDCC6, factF6ICA2L26XX7, factS6ZOA2SLEDIW, fact4EVAH62Z6ISE, factA5W4VUIF27T4, fact6UVUOQF6QTCB, factMX47MFXTOY2D, factXZCNST4XOKRQ, factFKQN4A4AQQDW, factBCFJL4J7C4WZ, factHJUAKDZEQ4HD, factPGHV4AJAJRZ6, fact6C2J7PHK5NIT, fact6CR7UANCZJLI, factMU2LWJV6XZVL, factNVHPCQVCPTHJ, factG7JPQW6NKY22, factOOID7HLJTCP4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1393 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3685632 : Nat).testBit i.val) :=
  Core.mk_realises 3685632 (dec_false factRTMSHBCFYR2K) (dec_false factUKXDO75VOK4I) (dec_false factDVSZ4KRHVWMT) (dec_false fact56HLKGHDWGUK) (dec_false factGJ7IBIL3YRRO) (dec_false factC7JGKFREDCC6) (dec_false factF6ICA2L26XX7) (dec_false factS6ZOA2SLEDIW) (dec_true fact4EVAH62Z6ISE) (dec_false factA5W4VUIF27T4) (dec_true fact6UVUOQF6QTCB) (dec_true factMX47MFXTOY2D) (dec_true factXZCNST4XOKRQ) (dec_true factFKQN4A4AQQDW) (dec_false factBCFJL4J7C4WZ) (dec_false factHJUAKDZEQ4HD) (dec_false factPGHV4AJAJRZ6) (dec_false fact6C2J7PHK5NIT) (dec_false fact6CR7UANCZJLI) (dec_true factMU2LWJV6XZVL) (dec_true factNVHPCQVCPTHJ) (dec_true factG7JPQW6NKY22) (dec_false factOOID7HLJTCP4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1393 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685632 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, factBJ2EXJUTYB5N, realises1393⟩
-- 00000000101111000001111: sum(right-order-rational-unit-interval, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1394 : (¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨factSKD4QAYB2W6B, factQBK2YYVRFBTJ, fact37KFUUYH4ROF, factBMHV3SZUREM7, factUMBDFQV5GI7J, factGGB3BN2QBSTN, factVZALLKEV7U4V, factO2WKNXPU3N4K, factAEBB72WU5BRY, factAPTF3AMZR6LZ, factHYNY3Z723RAZ, factHYKH3RDXIPKZ, factQOETICICTFAN, factKNN5WXJEEKDP, factDKTZJUT3QV3F, factB2P3J6U6WWTN, factYQJ3J4S5GG7L, fact64T5U2B6NXTU, factZKUVQKCZ5KSJ, factLT4XR5NTD2AZ, factVWW3443RBWG3, factTQDUDQGXBP7X, factK2VZZNR6PL4N⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1394 : Core.studyRow ((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879936 : Nat).testBit i.val) :=
  Core.mk_realises 7879936 (dec_false factSKD4QAYB2W6B) (dec_false factQBK2YYVRFBTJ) (dec_false fact37KFUUYH4ROF) (dec_false factBMHV3SZUREM7) (dec_false factUMBDFQV5GI7J) (dec_false factGGB3BN2QBSTN) (dec_false factVZALLKEV7U4V) (dec_false factO2WKNXPU3N4K) (dec_true factAEBB72WU5BRY) (dec_false factAPTF3AMZR6LZ) (dec_true factHYNY3Z723RAZ) (dec_true factHYKH3RDXIPKZ) (dec_true factQOETICICTFAN) (dec_true factKNN5WXJEEKDP) (dec_false factDKTZJUT3QV3F) (dec_false factB2P3J6U6WWTN) (dec_false factYQJ3J4S5GG7L) (dec_false fact64T5U2B6NXTU) (dec_false factZKUVQKCZ5KSJ) (dec_true factLT4XR5NTD2AZ) (dec_true factVWW3443RBWG3) (dec_true factTQDUDQGXBP7X) (dec_true factK2VZZNR6PL4N)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879936 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpper (Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, factMXKJEQCCZINY, realises1394⟩
-- 10000000000111000001110: sum(product(two-limit-sequence, nat-upper-alexandrov), cofinite-point-cofinite-left-ray-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1417 : (TopologyByExample.TDSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(T1Space (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(T2Space (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (CompactSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (LocallyCompactSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (¬(Finite (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) ∧ (Countable (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (FirstCountableTopology (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (SecondCountableTopology (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat))) ∧ (¬(BaireSpace (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))) := ⟨factRWXLWSTS2GOQ, factLUY7JLMOJ4IA, factTZT6TVXS7M2R, factPRF54XUHD2LD, fact7W5KQA4FEB7V, factYHZSUHLK5B2H, factLIWS4WILOYRX, factXANGZ2J6YZAS, factUQD36WPHDRIE, fact7KR5LFF4G7GD, factCNT67FHSFMHN, factYRR46LSLBHI5, factA5RDWRXEHCTT, factCMU3B6BB4NZK, factDCUEQHNZGCTY, factJ2DRPUZA7EGN, factL5KULPW7I533, fact5B4M5SDZXSSR, factEAI7RD4DAMQQ, factJLVVHXU7R6YP, factK3LE5TVMAU5K, factNVPSSCAMLWTB, factPT2F4JYWEGHT⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1417 : Core.studyRow (((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) = (fun i ↦ (3684353 : Nat).testBit i.val) :=
  Core.mk_realises 3684353 (dec_true factRWXLWSTS2GOQ) (dec_false factLUY7JLMOJ4IA) (dec_false factTZT6TVXS7M2R) (dec_false factPRF54XUHD2LD) (dec_false fact7W5KQA4FEB7V) (dec_false factYHZSUHLK5B2H) (dec_false factLIWS4WILOYRX) (dec_false factXANGZ2J6YZAS) (dec_false factUQD36WPHDRIE) (dec_false fact7KR5LFF4G7GD) (dec_false factCNT67FHSFMHN) (dec_true factYRR46LSLBHI5) (dec_true factA5RDWRXEHCTT) (dec_true factCMU3B6BB4NZK) (dec_false factDCUEQHNZGCTY) (dec_false factJ2DRPUZA7EGN) (dec_false factL5KULPW7I533) (dec_false fact5B4M5SDZXSSR) (dec_false factEAI7RD4DAMQQ) (dec_true factJLVVHXU7R6YP) (dec_true factK3LE5TVMAU5K) (dec_true factNVPSSCAMLWTB) (dec_false factPT2F4JYWEGHT)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1417 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684353 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)), inferInstance, fact3DZTTJCFBLAT, realises1417⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
