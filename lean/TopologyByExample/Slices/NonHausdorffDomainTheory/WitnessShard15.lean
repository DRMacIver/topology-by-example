/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared00
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared01
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared02
import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessShared03
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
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
public import TopologyByExample.Theorems.MADLabelled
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
private noncomputable abbrev sp0 := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp1 := ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp3 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))
private noncomputable abbrev sp5 := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))
private noncomputable abbrev sp6 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp7 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp8 := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp10 := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp11 := TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp12 := TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp13 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp15 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp17 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp18 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))
private noncomputable abbrev sp19 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp24 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp25 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))
private noncomputable abbrev sp28 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp33 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp34 := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))
private noncomputable abbrev sp36 := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp37 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp39 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp46 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp48 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
private noncomputable abbrev sp50 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp51 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp52 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp54 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp55 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp56 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)
private noncomputable abbrev sp58 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp60 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp61 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))
private noncomputable abbrev sp63 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)
private noncomputable abbrev sp64 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp65 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp66 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp69 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp70 := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)
private noncomputable abbrev sp71 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp72 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp73 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp74 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp75 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)
private noncomputable abbrev sp76 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp77 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp78 := TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
private noncomputable abbrev sp79 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp80 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp81 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp82 := (CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp83 := (TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)
private noncomputable abbrev sp84 := (TopologyByExample.TwoLimitSequence) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1362 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact1 : ¬(T1Space (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1365 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic28 _ _ _ Shared00.fact1378 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact3 : ¬(T2Space (sp46)) :=
  propLogic28 _ _ _ Shared00.fact1386 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact4 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact5 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact990 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact6 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1824 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact7 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1827 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact8 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
private theorem fact9 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic34 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic33 _ _ _ fact9 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact11 : LocallyCompactSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact1290 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact12 : LocallyCompactSpace (sp46) :=
  propLogic30 _ _ _ Shared03.fact1353 fact11 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact13 : ¬(PrespectralSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1826 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact14 : ¬(TopologyByExample.CoherentSpace (sp73)) :=
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic33 _ _ _ fact14 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic28 _ _ _ Shared00.fact1380 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic28 _ _ _ Shared00.fact1387 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact18 : ¬(Finite (sp46)) :=
  propLogic28 _ _ _ Shared00.fact1374 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact19 : ¬(Countable (sp46)) :=
  propLogic28 _ _ _ Shared03.fact1823 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact20 : ¬(BaireSpace (sp46)) :=
  propLogic28 _ _ _ Shared03.fact989 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact21 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic20 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition22 : Nonempty TopologyByExample.RealScottSpace := by
  have h45 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition23 : Nonempty (sp46) := by
  have h46 : Nonempty TopologyByExample.RealScottSpace := condition22
  let : Nonempty TopologyByExample.RealScottSpace := h46
  have h44 : Nonempty (sp46) := inferInstance
  exact h44
private theorem fact24 : ¬(T1Space (sp27)) :=
  have _h47 : Nonempty (sp46) := condition23
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact25 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h50 : Nonempty (sp46) := condition23
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact26 : ¬(T2Space (sp27)) :=
  have _h53 : Nonempty (sp46) := condition23
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact27 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic20 _ _ fact4 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact28 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic20 _ _ fact5 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact29 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic20 _ _ fact6 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact30 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic20 _ _ fact7 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact31 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic20 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact32 : LocallyCompactSpace (sp27) :=
  propLogic23 _ _ fact12 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact33 : ¬(PrespectralSpace (sp27)) :=
  propLogic20 _ _ fact13 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact34 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic20 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact35 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic20 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact36 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h74 : Nonempty (sp46) := condition23
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact37 : ¬(Finite (sp27)) :=
  propLogic20 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact38 : ¬(Countable (sp27)) :=
  propLogic20 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact39 : ¬(BaireSpace (sp27)) :=
  propLogic20 _ _ fact20 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact40 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
private theorem fact41 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic28 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact42 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic18 _ _ _ fact41 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact43 : ¬(T1Space (sp32)) :=
  propLogic24 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact1403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact45 : ¬(T2Space (sp32)) :=
  propLogic24 _ _ _ Shared03.fact1406 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact46 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact47 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact261 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact48 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact49 : ¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ Shared03.fact1644 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact50 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic28 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact51 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic18 _ _ _ fact50 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact52 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic30 _ _ _ Shared03.fact1647 Shared03.fact1922 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact53 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic61 _ _ _ Shared03.fact1677 fact52 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact54 : ¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact55 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic28 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact56 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic18 _ _ _ fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact57 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic28 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic18 _ _ _ fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact59 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic30 _ _ _ Shared03.fact1638 Shared02.fact1558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact60 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic61 _ _ _ Shared03.fact215 fact59 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact61 : ¬(CompactSpace (sp59)) :=
  propLogic33 _ _ _ Shared02.fact1547 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact62 : ¬(CompactSpace (sp32)) :=
  propLogic18 _ _ _ fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact63 : LocallyCompactSpace (sp59) :=
  propLogic30 _ _ _ Shared03.fact1637 Shared02.fact1570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact64 : LocallyCompactSpace (sp32) :=
  propLogic61 _ _ _ Shared03.fact214 fact63 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact65 : PrespectralSpace (sp59) :=
  propLogic30 _ _ _ Shared03.fact1636 Shared02.fact1553 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact66 : PrespectralSpace (sp32) :=
  propLogic61 _ _ _ Shared03.fact1054 fact65 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic33 _ _ _ Shared03.fact1918 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact68 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic18 _ _ _ fact67 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact69 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic33 _ _ _ Shared02.fact1573 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact70 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic18 _ _ _ fact69 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact71 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact1409 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact72 : ¬(Finite (sp32)) :=
  propLogic24 _ _ _ Shared03.fact227 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact73 : ¬(Countable (sp59)) :=
  propLogic33 _ _ _ Shared02.fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact74 : ¬(Countable (sp32)) :=
  propLogic18 _ _ _ fact73 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact75 : ¬(FirstCountableTopology (sp59)) :=
  propLogic28 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact76 : ¬(FirstCountableTopology (sp32)) :=
  propLogic18 _ _ _ fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact77 : ¬(SecondCountableTopology (sp59)) :=
  propLogic33 _ _ _ Shared03.fact1924 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(SecondCountableTopology (sp32)) :=
  propLogic18 _ _ _ fact77 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact79 : ¬(BaireSpace (sp32)) :=
  propLogic24 _ _ _ Shared03.fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact80 : T0Space (sp59) :=
  propLogic30 _ _ _ Shared03.fact1653 Shared03.fact1926 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact81 : T0Space (sp32) :=
  propLogic61 _ _ _ Shared03.fact252 fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic34 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact83 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic33 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact84 : ¬(T1Space (sp47)) :=
  propLogic28 _ _ _ Shared03.fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact85 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic28 _ _ _ Shared01.fact937 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact86 : ¬(T2Space (sp47)) :=
  propLogic28 _ _ _ Shared01.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact87 : ¬(TopologyByExample.DSpace (sp72)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact88 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic33 _ _ _ fact87 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact89 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic32 _ _ _ Shared03.fact261 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact90 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic33 _ _ _ fact89 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact91 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic32 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic33 _ _ _ fact91 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic34 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic33 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact95 : TopologyByExample.ScottTopologySpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact1677 Shared03.fact1647 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact96 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic30 _ _ _ Shared03.fact978 fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic34 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic33 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact99 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic34 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic33 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact101 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact215 Shared03.fact1638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact102 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic30 _ _ _ Shared03.fact1291 fact101 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact103 : CompactSpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact207 Shared03.fact1631 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact104 : CompactSpace (sp47) :=
  propLogic30 _ _ _ Shared03.fact1321 fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact105 : LocallyCompactSpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact214 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact106 : LocallyCompactSpace (sp47) :=
  propLogic30 _ _ _ Shared03.fact1290 fact105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact107 : PrespectralSpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact1054 Shared03.fact1636 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact108 : PrespectralSpace (sp47) :=
  propLogic30 _ _ _ Shared03.fact1288 fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact109 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact957 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact1299 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic28 _ _ _ Shared01.fact948 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact112 : ¬(Finite (sp47)) :=
  propLogic28 _ _ _ Shared02.fact1729 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact113 : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
private theorem fact114 : ¬(Countable (sp72)) :=
  propLogic34 _ _ _ fact113 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact115 : ¬(Countable (sp47)) :=
  propLogic33 _ _ _ fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact116 : ¬(FirstCountableTopology (sp72)) :=
  propLogic34 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact117 : ¬(FirstCountableTopology (sp47)) :=
  propLogic33 _ _ _ fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact118 : ¬(SecondCountableTopology (sp72)) :=
  propLogic34 _ _ _ Shared03.fact1650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact119 : ¬(SecondCountableTopology (sp47)) :=
  propLogic33 _ _ _ fact118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact120 : ¬(BaireSpace (sp72)) :=
  propLogic32 _ _ _ Shared03.fact248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact121 : ¬(BaireSpace (sp47)) :=
  propLogic33 _ _ _ fact120 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact122 : T0Space (sp72) :=
  propLogic60 _ _ _ Shared03.fact252 Shared03.fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact123 : T0Space (sp47) :=
  propLogic30 _ _ _ Shared03.fact995 fact122 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact124 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1362 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact125 : ¬(T1Space (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1365 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic32 _ _ _ Shared00.fact1378 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact127 : ¬(T2Space (sp71)) :=
  propLogic32 _ _ _ Shared00.fact1386 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact128 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact962 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact129 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact130 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact990 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact131 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1824 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact132 : TopologyByExample.ScottTopologySpace (sp71) :=
  propLogic60 _ _ _ Shared03.fact974 Shared03.fact1647 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact133 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1827 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact134 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic34 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact135 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic60 _ _ _ Shared03.fact1354 Shared03.fact1638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact136 : ¬(CompactSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1833 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact137 : LocallyCompactSpace (sp71) :=
  propLogic60 _ _ _ Shared03.fact1353 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact138 : ¬(PrespectralSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1826 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact139 : TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic12 _ _ Shared03.fact1630 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact140 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic60 _ _ _ Shared03.fact1003 fact139 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic32 _ _ _ Shared00.fact1380 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact142 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic32 _ _ _ Shared00.fact1387 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact143 : ¬(Finite (sp71)) :=
  propLogic32 _ _ _ Shared00.fact1374 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact144 : ¬(Countable (sp71)) :=
  propLogic32 _ _ _ Shared03.fact1823 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact145 : ¬(FirstCountableTopology (sp71)) :=
  propLogic34 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact146 : ¬(SecondCountableTopology (sp71)) :=
  propLogic34 _ _ _ Shared03.fact1650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact147 : ¬(BaireSpace (sp71)) :=
  propLogic32 _ _ _ Shared03.fact989 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact148 : T0Space (sp71) :=
  propLogic60 _ _ _ Shared03.fact993 Shared03.fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact149 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic20 _ _ fact124 («conditional_rule.open-extension-t-d» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition150 : Nonempty (sp71) := by
  have h300 : Nonempty TopologyByExample.RealScottSpace := condition22
  let : Nonempty TopologyByExample.RealScottSpace := h300
  have h299 : Nonempty (sp71) := inferInstance
  exact h299
private theorem fact151 : ¬(T1Space (sp53)) :=
  have _h301 : Nonempty (sp71) := condition150
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h304 : Nonempty (sp71) := condition150
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact153 : ¬(T2Space (sp53)) :=
  have _h307 : Nonempty (sp71) := condition150
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact154 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic20 _ _ fact128 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact155 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic20 _ _ fact129 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic20 _ _ fact130 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact157 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic20 _ _ fact131 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact158 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic23 _ _ fact132 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic20 _ _ fact133 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic20 _ _ fact134 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact161 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic23 _ _ fact135 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact162 : CompactSpace (sp53) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact163 : LocallyCompactSpace (sp53) :=
  propLogic23 _ _ fact137 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact164 : ¬(PrespectralSpace (sp53)) :=
  propLogic20 _ _ fact138 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact165 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic23 _ _ fact140 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ fact141 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h336 : Nonempty (sp71) := condition150
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact168 : ¬(Finite (sp53)) :=
  propLogic20 _ _ fact143 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact169 : ¬(Countable (sp53)) :=
  propLogic20 _ _ fact144 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact170 : ¬(FirstCountableTopology (sp53)) :=
  propLogic20 _ _ fact145 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact171 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ fact146 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact172 : ¬(BaireSpace (sp53)) :=
  propLogic20 _ _ fact147 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact173 : T0Space (sp53) :=
  propLogic23 _ _ fact148 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact174 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic33 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact175 : ¬(T1Space (sp72)) :=
  propLogic32 _ _ _ Shared03.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact176 : ¬(T1Space (sp60)) :=
  propLogic33 _ _ _ fact175 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic32 _ _ _ Shared03.fact1403 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic33 _ _ _ fact177 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact179 : ¬(T2Space (sp72)) :=
  propLogic32 _ _ _ Shared03.fact1406 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact180 : ¬(T2Space (sp60)) :=
  propLogic33 _ _ _ fact179 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact181 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic33 _ _ _ fact87 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact182 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic33 _ _ _ fact89 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact183 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic33 _ _ _ fact91 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact184 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic33 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact185 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic30 _ _ _ Shared03.fact1482 fact95 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact186 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic33 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact187 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic33 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact188 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic30 _ _ _ Shared03.fact1378 fact101 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact189 : ¬(CompactSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact190 : LocallyCompactSpace (sp60) :=
  propLogic30 _ _ _ Shared03.fact1377 fact105 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact191 : PrespectralSpace (sp60) :=
  propLogic30 _ _ _ Shared02.fact1552 fact107 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact192 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact1664 fact139 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic30 _ _ _ Shared01.fact553 fact192 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic32 _ _ _ Shared03.fact1409 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact196 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic33 _ _ _ fact195 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact197 : ¬(Finite (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact198 : ¬(Countable (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact199 : ¬(FirstCountableTopology (sp60)) :=
  propLogic33 _ _ _ fact116 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact200 : ¬(SecondCountableTopology (sp60)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact201 : ¬(BaireSpace (sp60)) :=
  propLogic33 _ _ _ fact120 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact202 : T0Space (sp60) :=
  propLogic30 _ _ _ Shared03.fact1399 fact122 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp72)))
private theorem fact203 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic33 _ _ _ fact82 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact204 : ¬(T1Space (sp29)) :=
  propLogic28 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact206 : ¬(T2Space (sp29)) :=
  propLogic28 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact207 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic33 _ _ _ fact87 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact208 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic33 _ _ _ fact89 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact209 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic33 _ _ _ fact91 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact210 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic33 _ _ _ fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact211 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact745 fact95 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic33 _ _ _ fact97 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact213 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic33 _ _ _ fact99 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact214 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact725 fact101 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact215 : CompactSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact716 fact103 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact216 : LocallyCompactSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact741 fact105 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact217 : PrespectralSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact720 fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact218 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact713 fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact221 : ¬(Finite (sp29)) :=
  propLogic28 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact222 : ¬(Countable (sp29)) :=
  propLogic28 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact223 : ¬(FirstCountableTopology (sp29)) :=
  propLogic33 _ _ _ fact116 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact224 : ¬(SecondCountableTopology (sp29)) :=
  propLogic28 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact225 : ¬(BaireSpace (sp29)) :=
  propLogic33 _ _ _ fact120 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact226 : T0Space (sp29) :=
  propLogic30 _ _ _ Shared03.fact759 fact122 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp72)))
private theorem fact227 : TopologicalSpace.NoetherianSpace (sp72) :=
  propLogic60 _ _ _ Shared03.fact206 Shared03.fact1630 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact228 : ¬(Finite (sp72)) :=
  propLogic32 _ _ _ Shared03.fact227 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact229 : TopologyByExample.TDSpace (sp65) :=
  propLogic30 _ _ _ Shared03.fact1431 Shared00.fact1338 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact230 : T1Space (sp65) :=
  propLogic30 _ _ _ Shared03.fact1261 Shared00.fact1341 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact231 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1330 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact232 : ¬(T2Space (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1342 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact233 : TopologyByExample.DSpace (sp65) :=
  propLogic30 _ _ _ Shared03.fact1425 Shared00.fact1327 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact234 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1343 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact235 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1336 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact236 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1308 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact237 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1334 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact238 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1309 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact239 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1311 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact240 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared03.fact1256 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact241 : ¬(CompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared03.fact1421 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact242 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic28 _ _ _ Shared03.fact1233 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact243 : ¬(PrespectralSpace (sp65)) :=
  propLogic28 _ _ _ Shared03.fact1422 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact244 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1313 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact245 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1333 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact246 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1344 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact247 : ¬(Finite (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1328 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact248 : Countable (sp65) :=
  propLogic30 _ _ _ Shared03.fact1242 Shared00.fact1324 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact249 : ¬(FirstCountableTopology (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1329 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact250 : ¬(SecondCountableTopology (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1335 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact251 : ¬(BaireSpace (sp65)) :=
  propLogic33 _ _ _ Shared00.fact1310 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact252 : T0Space (sp65) :=
  propLogic30 _ _ _ Shared03.fact1277 Shared00.fact1340 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact253 : TopologyByExample.TDSpace (sp74) :=
  propLogic30 _ _ _ Shared03.fact1431 Shared03.fact254 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp79)))
private theorem fact254 : ¬(T1Space (sp74)) :=
  propLogic33 _ _ _ Shared03.fact1405 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp79)))
private theorem fact255 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact1404 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp79)))
private theorem fact256 : ¬(T2Space (sp74)) :=
  propLogic33 _ _ _ Shared03.fact1407 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp79)))
private theorem fact257 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp79)))
private theorem fact258 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact262 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp79)))
private theorem fact259 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact250 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp79)))
private theorem fact260 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic33 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp79)))
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact242 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp79)))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact197 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp79)))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact200 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp79)))
private theorem fact264 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic28 _ _ _ Shared03.fact1256 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp79)))
private theorem fact265 : ¬(CompactSpace (sp74)) :=
  propLogic28 _ _ _ Shared03.fact1421 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp79)))
private theorem fact266 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic28 _ _ _ Shared03.fact1233 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp79)))
private theorem fact267 : ¬(PrespectralSpace (sp74)) :=
  propLogic28 _ _ _ Shared03.fact1422 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp79)))
private theorem fact268 : ¬(TopologyByExample.CoherentSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact203 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp79)))
private theorem fact269 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact239 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp79)))
private theorem fact270 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact1410 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp79)))
private theorem fact271 : ¬(Finite (sp74)) :=
  propLogic33 _ _ _ Shared03.fact228 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp79)))
private theorem fact272 : Countable (sp74) :=
  propLogic30 _ _ _ Shared03.fact1242 Shared03.fact222 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp79)))
private theorem fact273 : FirstCountableTopology (sp74) :=
  propLogic30 _ _ _ Shared03.fact1412 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp79)))
private theorem fact274 : SecondCountableTopology (sp74) :=
  propLogic30 _ _ _ Shared03.fact1430 Shared03.fact245 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp79)))
private theorem fact275 : ¬(BaireSpace (sp74)) :=
  propLogic33 _ _ _ Shared03.fact1401 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp79)))
private theorem fact276 : T0Space (sp74) :=
  propLogic30 _ _ _ Shared03.fact1277 Shared03.fact257 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp79)))
private theorem fact277 : TopologyByExample.TDSpace (sp82) :=
  propLogic61 _ _ _ Shared02.fact1119 Shared02.fact1301 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact278 : T1Space (sp82) :=
  propLogic61 _ _ _ Shared03.fact44 Shared02.fact1304 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact279 : ¬(TopologyByExample.KCSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact82 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact280 : ¬(T2Space (sp82)) :=
  propLogic24 _ _ _ Shared03.fact59 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact281 : TopologyByExample.DSpace (sp82) :=
  propLogic61 _ _ _ Shared03.fact1149 Shared02.fact1294 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact51 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact52 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact284 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic24 _ _ _ Shared03.fact1147 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact285 : ¬(TopologyByExample.ScottTopologySpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact1168 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact1151 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact287 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact1150 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition288 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h580 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty ℚ := by
  have h582 : Nonempty ℚ := inferInstance
  exact h582
private theorem fact290 : ¬(TopologyByExample.CoreCompactSpace (sp84)) :=
  have _h581 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h583 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1256 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact291 : ¬(TopologyByExample.CoreCompactSpace (sp82)) :=
  propLogic18 _ _ _ fact290 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact292 : ¬(CompactSpace (sp84)) :=
  have _h588 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h589 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1421 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact293 : ¬(CompactSpace (sp82)) :=
  propLogic18 _ _ _ fact292 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact294 : ¬(LocallyCompactSpace (sp84)) :=
  have _h594 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h595 : Nonempty ℚ := condition289
  propLogic69 _ _ _ Shared03.fact1233 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact295 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic18 _ _ _ fact294 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact296 : ¬(PrespectralSpace (sp84)) :=
  have _h600 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h601 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1422 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact297 : ¬(PrespectralSpace (sp82)) :=
  propLogic18 _ _ _ fact296 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact298 : ¬(TopologyByExample.CoherentSpace (sp82)) :=
  propLogic18 _ _ _ Shared02.fact1286 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp84)) :=
  have _h608 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h609 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1427 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact300 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic18 _ _ _ fact299 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact301 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact70 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact302 : ¬(Finite (sp82)) :=
  propLogic24 _ _ _ Shared03.fact79 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact303 : Countable (sp82) :=
  propLogic61 _ _ _ Shared03.fact67 Shared02.fact1290 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact304 : FirstCountableTopology (sp84) :=
  propLogic3 _ _ _ Shared03.fact230 Shared03.fact1412 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact305 : FirstCountableTopology (sp82) :=
  propLogic61 _ _ _ Shared03.fact58 fact304 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact306 : SecondCountableTopology (sp84) :=
  propLogic3 _ _ _ Shared03.fact218 Shared03.fact1430 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact307 : SecondCountableTopology (sp82) :=
  propLogic61 _ _ _ Shared03.fact57 fact306 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact308 : ¬(BaireSpace (sp82)) :=
  propLogic24 _ _ _ Shared03.fact1154 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact309 : T0Space (sp82) :=
  propLogic61 _ _ _ Shared03.fact89 Shared02.fact1303 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact310 : ¬(AlexandrovDiscrete (sp84)) :=
  have _h631 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h632 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1411 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact311 : ¬(TopologyByExample.ScottTopologySpace (sp84)) :=
  have _h635 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h636 : Nonempty ℚ := condition289
  propLogic70 _ _ _ _ _ Shared03.fact1429 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact312 : ¬(TopologyByExample.BSpace (sp84)) :=
  have _h639 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h640 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1418 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact313 : ¬(TopologyByExample.CSpace (sp84)) :=
  have _h643 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h644 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1417 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact314 : ¬(Finite (sp84)) :=
  have _h647 : Nonempty TopologyByExample.TwoLimitSequence := condition288
  have _h648 : Nonempty ℚ := condition289
  propLogic34 _ _ _ Shared03.fact1426 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact315 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic24 _ _ _ Shared03.fact266 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact316 : ¬(T1Space (sp54)) :=
  propLogic24 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact317 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic24 _ _ _ Shared03.fact1329 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact318 : ¬(T2Space (sp54)) :=
  propLogic24 _ _ _ Shared03.fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact319 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact320 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact262 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact321 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact250 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact322 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic24 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact323 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact242 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact324 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact197 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact325 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact200 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact326 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic61 _ _ _ Shared03.fact299 Shared03.fact216 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact327 : CompactSpace (sp54) :=
  propLogic61 _ _ _ Shared03.fact1099 Shared03.fact208 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact328 : LocallyCompactSpace (sp54) :=
  propLogic61 _ _ _ Shared03.fact298 Shared03.fact236 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact329 : PrespectralSpace (sp54) :=
  propLogic61 _ _ _ Shared03.fact1101 Shared03.fact1402 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact330 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact203 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact331 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact332 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic24 _ _ _ Shared03.fact1347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact333 : ¬(Finite (sp54)) :=
  propLogic24 _ _ _ Shared03.fact323 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact334 : Countable (sp54) :=
  propLogic61 _ _ _ Shared03.fact311 Shared03.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact335 : FirstCountableTopology (sp54) :=
  propLogic61 _ _ _ Shared03.fact1108 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact336 : SecondCountableTopology (sp54) :=
  propLogic61 _ _ _ Shared03.fact1107 Shared03.fact245 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact337 : ¬(BaireSpace (sp54)) :=
  propLogic18 _ _ _ Shared03.fact1401 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact338 : T0Space (sp54) :=
  propLogic61 _ _ _ Shared03.fact265 Shared03.fact257 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp79)))
private theorem fact339 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic33 _ _ _ Shared01.fact1299 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact340 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ _ fact339 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact341 : ¬(T1Space (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1537 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact342 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1525 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact343 : ¬(T2Space (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1539 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1540 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1534 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic33 _ _ _ Shared01.fact1274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact347 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic18 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic33 _ _ _ Shared01.fact1277 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact349 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic18 _ _ _ fact348 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact350 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic28 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact351 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic18 _ _ _ fact350 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact352 : LocallyCompactSpace (sp39) :=
  propLogic30 _ _ _ Shared03.fact1637 Shared01.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact353 : LocallyCompactSpace (sp6) :=
  propLogic61 _ _ _ Shared00.fact1526 fact352 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact354 : ¬(PrespectralSpace (sp39)) :=
  propLogic33 _ _ _ Shared01.fact1288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact355 : ¬(PrespectralSpace (sp6)) :=
  propLogic18 _ _ _ fact354 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact356 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic33 _ _ _ Shared03.fact1596 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact357 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ _ fact356 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact358 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1527 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact359 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1547 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact360 : ¬(Finite (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1521 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact361 : ¬(Countable (sp6)) :=
  propLogic24 _ _ _ Shared00.fact1518 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp39)))
private theorem fact362 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic33 _ _ _ fact339 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h749 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h751 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h751
private theorem fact365 : ¬(T1Space (sp77)) :=
  have _h750 : Nonempty TopologyByExample.PosetTwoZeros := condition363
  have _h752 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition364
  propLogic32 _ _ _ Shared03.fact1310 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact366 : ¬(T1Space (sp39)) :=
  propLogic33 _ _ _ fact365 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact367 : ¬(T1Space (sp24)) :=
  propLogic33 _ _ _ fact366 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact368 : ¬(TopologyByExample.KCSpace (sp77)) :=
  have _h759 : Nonempty TopologyByExample.PosetTwoZeros := condition363
  have _h760 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition364
  propLogic65 _ _ _ Shared01.fact937 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact369 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic33 _ _ _ fact368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact370 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic33 _ _ _ fact369 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact371 : ¬(T2Space (sp77)) :=
  have _h767 : Nonempty TopologyByExample.PosetTwoZeros := condition363
  have _h768 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition364
  propLogic32 _ _ _ Shared01.fact946 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact372 : ¬(T2Space (sp39)) :=
  propLogic33 _ _ _ fact371 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact373 : ¬(T2Space (sp24)) :=
  propLogic33 _ _ _ fact372 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact374 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
private theorem fact375 : TopologyByExample.DSpace (sp77) :=
  propLogic3 _ _ _ Shared03.fact977 Shared03.fact1590 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact376 : TopologyByExample.DSpace (sp39) :=
  propLogic30 _ _ _ fact374 fact375 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact377 : TopologyByExample.DSpace (sp24) :=
  propLogic30 _ _ _ Shared03.fact1389 fact376 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact378 : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
private theorem fact379 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact380 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic3 _ _ _ Shared03.fact1343 Shared03.fact1592 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact381 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic30 _ _ _ fact379 fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact382 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic30 _ _ _ Shared02.fact1541 fact381 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact383 : TopologyByExample.SoberSpace (sp77) :=
  propLogic3 _ _ _ Shared03.fact1336 Shared03.fact1591 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact384 : TopologyByExample.SoberSpace (sp39) :=
  propLogic30 _ _ _ fact378 fact383 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact385 : TopologyByExample.SoberSpace (sp24) :=
  propLogic30 _ _ _ Shared01.fact570 fact384 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact386 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic33 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact387 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic30 _ _ _ Shared03.fact1482 Shared03.fact1648 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact388 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic33 _ _ _ fact348 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact389 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic33 _ _ _ fact350 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact390 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic30 _ _ _ Shared03.fact1378 Shared03.fact1641 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact391 : ¬(CompactSpace (sp24)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact392 : LocallyCompactSpace (sp24) :=
  propLogic30 _ _ _ Shared03.fact1377 fact352 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact393 : ¬(PrespectralSpace (sp24)) :=
  propLogic33 _ _ _ fact354 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact394 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic33 _ _ _ fact356 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp77)) :=
  have _h815 : Nonempty TopologyByExample.PosetTwoZeros := condition363
  have _h816 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition364
  propLogic32 _ _ _ Shared01.fact948 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic33 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic33 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact399 : ¬(Finite (sp24)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact400 : ¬(Countable (sp24)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact401 : ¬(FirstCountableTopology (sp24)) :=
  propLogic33 _ _ _ Shared03.fact1645 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact402 : ¬(SecondCountableTopology (sp24)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact403 : BaireSpace (sp24) :=
  propLogic30 _ _ _ Shared03.fact1457 Shared03.fact1628 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact404 : T0Space (sp24) :=
  propLogic30 _ _ _ Shared03.fact1399 Shared03.fact1654 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp39)))
private theorem fact405 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic18 _ _ _ fact339 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact406 : ¬(T1Space (sp13)) :=
  propLogic24 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic24 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact408 : ¬(T2Space (sp13)) :=
  propLogic24 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic24 _ _ _ Shared03.fact1620 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic24 _ _ _ Shared03.fact1621 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact411 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic18 _ _ _ fact346 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact412 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ _ fact348 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact413 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ _ fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact414 : LocallyCompactSpace (sp13) :=
  propLogic61 _ _ _ Shared03.fact1634 fact352 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact415 : ¬(PrespectralSpace (sp13)) :=
  propLogic18 _ _ _ fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact416 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic18 _ _ _ fact356 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact417 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic33 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic24 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact420 : ¬(Finite (sp13)) :=
  propLogic24 _ _ _ Shared02.fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact421 : ¬(Countable (sp77)) :=
  have _h867 : Nonempty TopologyByExample.PosetTwoZeros := condition363
  have _h868 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition364
  propLogic34 _ _ _ Shared01.fact1270 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact422 : ¬(Countable (sp39)) :=
  propLogic33 _ _ _ fact421 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact423 : ¬(Countable (sp13)) :=
  propLogic18 _ _ _ fact422 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp39)))
private theorem fact424 : ¬(Finite (sp77)) :=
  have _h874 : Nonempty TopologyByExample.PosetTwoZeros := condition363
  have _h875 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition364
  propLogic32 _ _ _ Shared02.fact1729 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact425 : ¬(Finite (sp39)) :=
  propLogic33 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp77)))
private theorem fact426 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic18 _ _ _ fact41 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact427 : ¬(T1Space (sp26)) :=
  propLogic24 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact428 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic24 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact429 : ¬(T2Space (sp26)) :=
  propLogic24 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact430 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1603 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact431 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1620 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact432 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic24 _ _ _ Shared03.fact1621 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact433 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ _ fact50 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact434 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic61 _ _ _ Shared03.fact1611 fact52 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact435 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ _ fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact436 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ _ fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact437 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic61 _ _ _ Shared03.fact1635 fact59 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact438 : ¬(CompactSpace (sp26)) :=
  propLogic18 _ _ _ fact61 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact439 : LocallyCompactSpace (sp26) :=
  propLogic61 _ _ _ Shared03.fact1634 fact63 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact440 : PrespectralSpace (sp26) :=
  propLogic61 _ _ _ Shared02.fact1550 fact65 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact441 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic18 _ _ _ fact67 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact442 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ _ fact69 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact443 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic24 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact444 : ¬(Finite (sp26)) :=
  propLogic24 _ _ _ Shared02.fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact445 : ¬(Countable (sp26)) :=
  propLogic18 _ _ _ fact73 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact446 : ¬(FirstCountableTopology (sp26)) :=
  propLogic18 _ _ _ fact75 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact447 : ¬(SecondCountableTopology (sp26)) :=
  propLogic18 _ _ _ fact77 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact448 : BaireSpace (sp59) :=
  propLogic30 _ _ _ Shared03.fact1627 Shared02.fact1542 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact449 : BaireSpace (sp26) :=
  propLogic61 _ _ _ Shared03.fact1587 fact448 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact450 : T0Space (sp26) :=
  propLogic61 _ _ _ Shared03.fact1619 fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact451 : ¬(T1Space (sp59)) :=
  propLogic33 _ _ _ Shared00.fact1217 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact452 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic33 _ _ _ Shared00.fact1196 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact453 : ¬(T2Space (sp59)) :=
  propLogic33 _ _ _ Shared00.fact1219 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact454 : TopologyByExample.DSpace (sp59) :=
  propLogic30 _ _ _ fact374 Shared00.fact1190 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact455 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic30 _ _ _ fact379 Shared00.fact1221 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact456 : TopologyByExample.SoberSpace (sp59) :=
  propLogic30 _ _ _ fact378 Shared00.fact1208 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact457 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic33 _ _ _ Shared00.fact1225 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact458 : ¬(Finite (sp59)) :=
  propLogic33 _ _ _ Shared00.fact1191 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact459 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic34 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact460 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic33 _ _ _ fact459 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact461 : ¬(T1Space (sp42)) :=
  propLogic28 _ _ _ Shared03.fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic28 _ _ _ Shared01.fact937 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact463 : ¬(T2Space (sp42)) :=
  propLogic28 _ _ _ Shared01.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact464 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1603 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact465 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic33 _ _ _ fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1620 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic33 _ _ _ fact466 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic32 _ _ _ Shared03.fact1621 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact469 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic33 _ _ _ fact468 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact470 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic34 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact471 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic33 _ _ _ fact470 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact472 : TopologyByExample.ScottTopologySpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1611 Shared03.fact1647 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact473 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact978 fact472 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic34 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic33 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic34 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic33 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact478 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1635 Shared03.fact1638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact479 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact1291 fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact480 : CompactSpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1599 Shared03.fact1631 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact481 : CompactSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact1321 fact480 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact482 : LocallyCompactSpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1634 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact483 : LocallyCompactSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact1290 fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact484 : PrespectralSpace (sp68) :=
  propLogic60 _ _ _ Shared02.fact1550 Shared03.fact1636 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact485 : PrespectralSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact1288 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact486 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact957 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact487 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact1299 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic28 _ _ _ Shared01.fact948 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact489 : ¬(Finite (sp42)) :=
  propLogic28 _ _ _ Shared02.fact1729 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact490 : ¬(Countable (sp68)) :=
  propLogic34 _ _ _ fact113 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact491 : ¬(Countable (sp42)) :=
  propLogic33 _ _ _ fact490 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact492 : ¬(FirstCountableTopology (sp68)) :=
  propLogic34 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact493 : ¬(FirstCountableTopology (sp42)) :=
  propLogic33 _ _ _ fact492 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact494 : ¬(SecondCountableTopology (sp68)) :=
  propLogic34 _ _ _ Shared03.fact1650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact495 : ¬(SecondCountableTopology (sp42)) :=
  propLogic33 _ _ _ fact494 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact496 : BaireSpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1587 Shared03.fact1627 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact497 : BaireSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact1317 fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact498 : T0Space (sp68) :=
  propLogic60 _ _ _ Shared03.fact1619 Shared03.fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact499 : T0Space (sp42) :=
  propLogic30 _ _ _ Shared03.fact995 fact498 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp68)))
private theorem fact500 : ¬(TopologyByExample.TDSpace (sp73)) :=
  propLogic34 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact501 : ¬(T1Space (sp73)) :=
  propLogic32 _ _ _ Shared03.fact1310 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact502 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic32 _ _ _ Shared01.fact937 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact503 : ¬(T2Space (sp73)) :=
  propLogic32 _ _ _ Shared01.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact504 : TopologyByExample.DSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact977 fact374 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact505 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact1343 fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact506 : TopologyByExample.SoberSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact1336 fact378 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact507 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic34 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact508 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic34 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact509 : CompactSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact1321 Shared03.fact1631 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact510 : PrespectralSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact1288 Shared03.fact1636 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact511 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic32 _ _ _ Shared03.fact1299 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic32 _ _ _ Shared01.fact948 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact513 : ¬(Finite (sp73)) :=
  propLogic32 _ _ _ Shared02.fact1729 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact514 : ¬(Countable (sp73)) :=
  propLogic34 _ _ _ fact113 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact515 : BaireSpace (sp73) :=
  propLogic60 _ _ _ Shared03.fact1317 Shared03.fact1627 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact516 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1435 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (sp68)))
private theorem fact517 : ¬(T1Space (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1437 («conditional_rule.sum-t1» (X := (sp81)) (Y := (sp68)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1430 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (sp68)))
private theorem fact519 : ¬(T2Space (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1439 («conditional_rule.sum-t2» (X := (sp81)) (Y := (sp68)))
private theorem fact520 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic18 _ _ _ fact464 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (sp68)))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic18 _ _ _ fact466 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (sp68)))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic18 _ _ _ fact468 («conditional_rule.sum-sober» (X := (sp81)) (Y := (sp68)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1413 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (sp68)))
private theorem fact524 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic61 _ _ _ Shared01.fact1433 fact472 («conditional_rule.sum-scott» (X := (sp81)) (Y := (sp68)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1414 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (sp68)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic18 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (sp68)))
private theorem fact527 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic61 _ _ _ Shared01.fact1423 fact478 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (sp68)))
private theorem fact528 : ¬(CompactSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1421 («conditional_rule.sum-compact» (X := (sp81)) (Y := (sp68)))
private theorem fact529 : LocallyCompactSpace (sp17) :=
  propLogic61 _ _ _ Shared01.fact1431 fact482 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (sp68)))
private theorem fact530 : ¬(PrespectralSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1422 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (sp68)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1887 fact139 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact532 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic61 _ _ _ Shared01.fact1420 fact531 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (sp68)))
private theorem fact533 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1432 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (sp68)))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1442 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (sp68)))
private theorem fact535 : ¬(Finite (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1425 («conditional_rule.sum-finite» (X := (sp81)) (Y := (sp68)))
private theorem fact536 : ¬(Countable (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1424 («conditional_rule.sum-countable» (X := (sp81)) (Y := (sp68)))
private theorem fact537 : ¬(FirstCountableTopology (sp17)) :=
  propLogic18 _ _ _ fact492 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (sp68)))
private theorem fact538 : ¬(SecondCountableTopology (sp17)) :=
  propLogic24 _ _ _ Shared01.fact1434 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (sp68)))
private theorem fact539 : BaireSpace (sp17) :=
  propLogic61 _ _ _ Shared01.fact1417 fact496 («conditional_rule.sum-baire» (X := (sp81)) (Y := (sp68)))
private theorem fact540 : T0Space (sp17) :=
  propLogic61 _ _ _ Shared01.fact1436 fact498 («conditional_rule.sum-t0» (X := (sp81)) (Y := (sp68)))
private theorem fact541 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic18 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic33 _ _ _ fact541 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact543 : ¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact544 : ¬(T1Space (sp66)) :=
  propLogic18 _ _ _ fact543 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact545 : ¬(T1Space (sp48)) :=
  propLogic33 _ _ _ fact544 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact546 : ¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact547 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic29 _ _ _ Shared03.fact1630 fact546 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact548 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic18 _ _ _ fact547 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact549 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic33 _ _ _ fact548 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact550 : ¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact543 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact551 : ¬(T2Space (sp66)) :=
  propLogic18 _ _ _ fact550 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact552 : ¬(T2Space (sp48)) :=
  propLogic33 _ _ _ fact551 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact553 : TopologyByExample.DSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1590 fact374 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact554 : TopologyByExample.DSpace (sp48) :=
  propLogic30 _ _ _ Shared03.fact1389 fact553 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact555 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1592 fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact556 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic30 _ _ _ Shared02.fact1541 fact555 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact557 : TopologyByExample.SoberSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1591 fact378 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact558 : TopologyByExample.SoberSpace (sp48) :=
  propLogic30 _ _ _ Shared01.fact570 fact557 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic18 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact560 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic33 _ _ _ fact559 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact561 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1612 Shared03.fact1647 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact562 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic30 _ _ _ Shared03.fact1482 fact561 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact563 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic18 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact564 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic33 _ _ _ fact563 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic18 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic33 _ _ _ fact565 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1639 Shared03.fact1638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact568 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic30 _ _ _ Shared03.fact1378 fact567 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact569 : ¬(CompactSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact570 : LocallyCompactSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1589 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact571 : LocallyCompactSpace (sp48) :=
  propLogic30 _ _ _ Shared03.fact1377 fact570 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact572 : ¬(PrespectralSpace (sp66)) :=
  propLogic24 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact573 : ¬(PrespectralSpace (sp48)) :=
  propLogic33 _ _ _ fact572 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact574 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1885 fact139 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact575 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic30 _ _ _ Shared01.fact553 fact574 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact577 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic56 _ _ _ _ Shared03.fact1653 Shared03.fact1630 fact113 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact578 : ¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic18 _ _ _ fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact580 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic33 _ _ _ fact579 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact581 : ¬(Finite (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact582 : ¬(Countable (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact583 : ¬(FirstCountableTopology (sp66)) :=
  propLogic18 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact584 : ¬(FirstCountableTopology (sp48)) :=
  propLogic33 _ _ _ fact583 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact585 : ¬(SecondCountableTopology (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact586 : BaireSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1881 Shared03.fact1627 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact587 : BaireSpace (sp48) :=
  propLogic30 _ _ _ Shared03.fact1457 fact586 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact588 : T0Space (sp66) :=
  propLogic61 _ _ _ Shared03.fact1623 Shared03.fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact589 : T0Space (sp48) :=
  propLogic30 _ _ _ Shared03.fact1399 fact588 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact590 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic33 _ _ _ fact459 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact591 : ¬(T1Space (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact592 : ¬(T1Space (sp37)) :=
  propLogic33 _ _ _ fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic33 _ _ _ fact593 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact595 : ¬(T2Space (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact596 : ¬(T2Space (sp37)) :=
  propLogic33 _ _ _ fact595 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact597 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic33 _ _ _ fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic33 _ _ _ fact466 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic33 _ _ _ fact468 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic33 _ _ _ fact470 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact601 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1612 fact472 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic33 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic33 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact604 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1639 fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact605 : CompactSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1600 fact480 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact606 : LocallyCompactSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1589 fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact607 : ¬(PrespectralSpace (sp37)) :=
  propLogic28 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1885 fact531 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic28 _ _ _ Shared00.fact2009 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic33 _ _ _ fact610 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact612 : ¬(Finite (sp68)) :=
  propLogic32 _ _ _ Shared02.fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact613 : ¬(Finite (sp37)) :=
  propLogic33 _ _ _ fact612 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact614 : ¬(Countable (sp37)) :=
  propLogic33 _ _ _ fact490 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact615 : ¬(FirstCountableTopology (sp37)) :=
  propLogic33 _ _ _ fact492 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact616 : ¬(SecondCountableTopology (sp37)) :=
  propLogic33 _ _ _ fact494 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact617 : BaireSpace (sp37) :=
  propLogic30 _ _ _ Shared03.fact1881 fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact618 : T0Space (sp37) :=
  propLogic30 _ _ _ Shared03.fact1623 fact498 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp68)))
private theorem fact619 : CompactSpace (sp66) :=
  propLogic61 _ _ _ Shared03.fact1600 Shared03.fact1631 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic24 _ _ _ Shared00.fact2009 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact621 : ¬(Finite (sp66)) :=
  propLogic18 _ _ _ fact546 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact622 : ¬(Countable (sp66)) :=
  propLogic18 _ _ _ fact113 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact623 : ¬(SecondCountableTopology (sp66)) :=
  propLogic18 _ _ _ Shared03.fact1650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact624 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic33 _ _ _ fact459 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact625 : ¬(T1Space (sp52)) :=
  propLogic33 _ _ _ fact591 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact626 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic33 _ _ _ fact593 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact627 : ¬(T2Space (sp52)) :=
  propLogic33 _ _ _ fact595 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact628 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic33 _ _ _ fact464 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact629 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic33 _ _ _ fact466 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact630 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic33 _ _ _ fact468 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic33 _ _ _ fact470 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact632 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact1482 fact472 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic33 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic33 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact635 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact1378 fact478 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact636 : ¬(CompactSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact637 : LocallyCompactSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact1377 fact482 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact638 : PrespectralSpace (sp52) :=
  propLogic30 _ _ _ Shared02.fact1552 fact484 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact639 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic30 _ _ _ Shared01.fact553 fact531 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic33 _ _ _ fact610 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact642 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact643 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact644 : ¬(FirstCountableTopology (sp52)) :=
  propLogic33 _ _ _ fact492 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact645 : ¬(SecondCountableTopology (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact646 : BaireSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact1457 fact496 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact647 : T0Space (sp52) :=
  propLogic30 _ _ _ Shared03.fact1399 fact498 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp68)))
private theorem fact648 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic18 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact649 : ¬(T1Space (sp80)) :=
  propLogic18 _ _ _ fact543 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp80)) :=
  propLogic18 _ _ _ fact547 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact651 : ¬(T2Space (sp80)) :=
  propLogic18 _ _ _ fact550 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact652 : TopologyByExample.DSpace (sp80) :=
  propLogic61 _ _ _ Shared03.fact1389 fact374 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact653 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic61 _ _ _ Shared02.fact1541 fact379 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact654 : TopologyByExample.SoberSpace (sp80) :=
  propLogic61 _ _ _ Shared01.fact570 fact378 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic18 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact656 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic61 _ _ _ Shared03.fact1482 Shared03.fact1647 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic18 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic18 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic61 _ _ _ Shared03.fact1378 Shared03.fact1638 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact660 : ¬(CompactSpace (sp80)) :=
  propLogic24 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact661 : LocallyCompactSpace (sp80) :=
  propLogic61 _ _ _ Shared03.fact1377 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact662 : PrespectralSpace (sp80) :=
  propLogic61 _ _ _ Shared02.fact1552 Shared03.fact1636 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact663 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic61 _ _ _ Shared01.fact553 fact139 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic24 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic18 _ _ _ fact578 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact666 : ¬(Finite (sp80)) :=
  propLogic24 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact667 : ¬(Countable (sp80)) :=
  propLogic24 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact668 : ¬(FirstCountableTopology (sp80)) :=
  propLogic18 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact669 : ¬(SecondCountableTopology (sp80)) :=
  propLogic24 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact670 : BaireSpace (sp80) :=
  propLogic61 _ _ _ Shared03.fact1457 Shared03.fact1627 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact671 : T0Space (sp80) :=
  propLogic61 _ _ _ Shared03.fact1399 Shared03.fact1653 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact672 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic33 _ _ _ fact459 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact673 : ¬(T1Space (sp23)) :=
  propLogic28 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact675 : ¬(T2Space (sp23)) :=
  propLogic28 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact676 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic33 _ _ _ fact464 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic33 _ _ _ fact466 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic33 _ _ _ fact468 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic33 _ _ _ fact470 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact680 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact745 fact472 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic33 _ _ _ fact474 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic33 _ _ _ fact476 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact725 fact478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact684 : CompactSpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact716 fact480 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact685 : LocallyCompactSpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact741 fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact686 : PrespectralSpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact720 fact484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact687 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact713 fact531 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic28 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact690 : ¬(Finite (sp23)) :=
  propLogic28 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact691 : ¬(Countable (sp23)) :=
  propLogic28 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact692 : ¬(FirstCountableTopology (sp23)) :=
  propLogic33 _ _ _ fact492 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact693 : ¬(SecondCountableTopology (sp23)) :=
  propLogic28 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact694 : BaireSpace (sp23) :=
  propLogic30 _ _ _ Shared03.fact709 fact496 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact695 : T0Space (sp23) :=
  propLogic30 _ _ _ Shared03.fact759 fact498 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp68)))
private theorem fact696 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic34 _ _ _ fact40 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact697 : ¬(T1Space (sp56)) :=
  propLogic32 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic32 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact699 : ¬(T2Space (sp56)) :=
  propLogic32 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact700 : TopologyByExample.DSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact728 fact374 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact701 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact766 fact379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact702 : TopologyByExample.SoberSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact753 fact378 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic34 _ _ _ fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact704 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact745 Shared03.fact1647 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic34 _ _ _ fact54 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic34 _ _ _ fact8 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact725 Shared03.fact1638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact708 : CompactSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact716 Shared03.fact1631 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact709 : LocallyCompactSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact741 Shared03.fact1637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact710 : PrespectralSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact720 Shared03.fact1636 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact711 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact713 fact139 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic32 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic32 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact714 : ¬(Finite (sp56)) :=
  propLogic32 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact715 : ¬(Countable (sp56)) :=
  propLogic32 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact716 : ¬(FirstCountableTopology (sp56)) :=
  propLogic34 _ _ _ Shared03.fact1644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact717 : ¬(SecondCountableTopology (sp56)) :=
  propLogic32 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact718 : BaireSpace (sp56) :=
  propLogic60 _ _ _ Shared03.fact709 Shared03.fact1627 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact719 : T0Space (sp56) :=
  propLogic60 _ _ _ Shared03.fact759 Shared03.fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact720 : TopologicalSpace.NoetherianSpace (sp68) :=
  propLogic60 _ _ _ Shared03.fact1598 Shared03.fact1630 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact721 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1485 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact722 : ¬(T1Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1488 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact723 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1473 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact724 : ¬(T2Space (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1490 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact725 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1452 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact726 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1455 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact727 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1460 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact728 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic61 _ _ _ Shared03.fact1635 Shared03.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic61 _ _ _ Shared03.fact1467 fact728 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact730 : ¬(CompactSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1463 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact731 : LocallyCompactSpace (sp44) :=
  propLogic61 _ _ _ Shared03.fact1634 Shared01.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact732 : LocallyCompactSpace (sp7) :=
  propLogic61 _ _ _ Shared03.fact1474 fact731 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact733 : ¬(PrespectralSpace (sp44)) :=
  propLogic18 _ _ _ Shared01.fact1288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact734 : ¬(PrespectralSpace (sp7)) :=
  propLogic18 _ _ _ fact733 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact735 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1476 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact736 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1494 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact737 : ¬(Finite (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1469 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact738 : ¬(Countable (sp7)) :=
  propLogic24 _ _ _ Shared03.fact1468 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact739 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic33 _ _ _ Shared01.fact1299 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact740 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic33 _ _ _ fact739 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact741 : ¬(T1Space (sp41)) :=
  propLogic33 _ _ _ fact365 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact742 : ¬(T1Space (sp25)) :=
  propLogic33 _ _ _ fact741 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic33 _ _ _ fact368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact744 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic33 _ _ _ fact743 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact745 : ¬(T2Space (sp41)) :=
  propLogic33 _ _ _ fact371 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact746 : ¬(T2Space (sp25)) :=
  propLogic33 _ _ _ fact745 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact747 : TopologyByExample.DSpace (sp41) :=
  propLogic30 _ _ _ Shared02.fact1932 fact375 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact748 : TopologyByExample.DSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact1389 fact747 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact749 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic30 _ _ _ Shared02.fact1054 fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact750 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic30 _ _ _ Shared02.fact1541 fact749 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact751 : TopologyByExample.SoberSpace (sp41) :=
  propLogic30 _ _ _ Shared02.fact1053 fact383 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact752 : TopologyByExample.SoberSpace (sp25) :=
  propLogic30 _ _ _ Shared01.fact570 fact751 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic33 _ _ _ Shared01.fact1274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact754 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic33 _ _ _ fact753 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact755 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact979 Shared03.fact1613 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact756 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact1482 fact755 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic33 _ _ _ Shared01.fact1277 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact758 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic33 _ _ _ fact757 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact759 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic28 _ _ _ Shared03.fact1453 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic33 _ _ _ fact759 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact1466 Shared03.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact1378 fact761 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact763 : ¬(CompactSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact764 : LocallyCompactSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact1465 Shared01.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact765 : LocallyCompactSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact1377 fact764 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact766 : ¬(PrespectralSpace (sp41)) :=
  propLogic33 _ _ _ Shared01.fact1288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact767 : ¬(PrespectralSpace (sp25)) :=
  propLogic33 _ _ _ fact766 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact768 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic33 _ _ _ Shared03.fact1596 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact769 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic33 _ _ _ fact768 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic33 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic33 _ _ _ fact771 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact773 : ¬(Finite (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact774 : ¬(Countable (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact775 : FirstCountableTopology (sp41) :=
  propLogic30 _ _ _ Shared03.fact970 Shared03.fact1609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact776 : FirstCountableTopology (sp25) :=
  propLogic30 _ _ _ Shared03.fact1393 fact775 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact777 : ¬(SecondCountableTopology (sp25)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact778 : BaireSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact1458 Shared03.fact1594 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact779 : BaireSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact1457 fact778 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact780 : T0Space (sp41) :=
  propLogic30 _ _ _ Shared03.fact996 Shared03.fact1624 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact781 : T0Space (sp25) :=
  propLogic30 _ _ _ Shared03.fact1399 fact780 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact782 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic18 _ _ _ Shared01.fact1299 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact783 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic33 _ _ _ fact782 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact784 : ¬(T1Space (sp44)) :=
  propLogic24 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact785 : ¬(T1Space (sp28)) :=
  propLogic33 _ _ _ fact784 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic24 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact787 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic33 _ _ _ fact786 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact788 : ¬(T2Space (sp44)) :=
  propLogic24 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact789 : ¬(T2Space (sp28)) :=
  propLogic33 _ _ _ fact788 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact790 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic33 _ _ _ Shared03.fact1604 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic33 _ _ _ Shared03.fact1626 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic33 _ _ _ Shared03.fact1622 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact793 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic18 _ _ _ Shared01.fact1274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact794 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic33 _ _ _ fact793 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact795 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic30 _ _ _ Shared03.fact1482 Shared03.fact1614 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact796 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic18 _ _ _ Shared01.fact1277 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact797 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic33 _ _ _ fact796 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact798 : TopologyByExample.CSpace (sp44) :=
  propLogic61 _ _ _ Shared02.fact1611 Shared01.fact1284 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact799 : TopologyByExample.CSpace (sp28) :=
  propLogic30 _ _ _ Shared03.fact1481 fact798 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact800 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic30 _ _ _ Shared03.fact1378 fact728 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact801 : ¬(CompactSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact802 : LocallyCompactSpace (sp28) :=
  propLogic30 _ _ _ Shared03.fact1377 fact731 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact803 : ¬(PrespectralSpace (sp28)) :=
  propLogic33 _ _ _ fact733 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact804 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic33 _ _ _ Shared03.fact1597 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact805 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact806 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic24 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic33 _ _ _ fact806 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact808 : ¬(Finite (sp28)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact809 : ¬(Countable (sp28)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact810 : FirstCountableTopology (sp28) :=
  propLogic30 _ _ _ Shared03.fact1393 Shared03.fact1610 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact811 : ¬(SecondCountableTopology (sp28)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact812 : BaireSpace (sp28) :=
  propLogic30 _ _ _ Shared03.fact1457 Shared03.fact1595 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact813 : T0Space (sp28) :=
  propLogic30 _ _ _ Shared03.fact1399 Shared03.fact1625 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp44)))
private theorem fact814 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic33 _ _ _ Shared01.fact1299 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact815 : ¬(T1Space (sp61)) :=
  propLogic33 _ _ _ fact365 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact816 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic33 _ _ _ fact368 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact817 : ¬(T2Space (sp61)) :=
  propLogic33 _ _ _ fact371 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact818 : TopologyByExample.DSpace (sp61) :=
  propLogic30 _ _ _ Shared03.fact1389 fact375 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact819 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic30 _ _ _ Shared02.fact1541 fact380 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact820 : TopologyByExample.SoberSpace (sp61) :=
  propLogic30 _ _ _ Shared01.fact570 fact383 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact821 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic33 _ _ _ Shared01.fact1274 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact822 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic30 _ _ _ Shared03.fact1482 Shared03.fact1613 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact823 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic33 _ _ _ Shared01.fact1277 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact824 : TopologyByExample.CSpace (sp61) :=
  propLogic30 _ _ _ Shared03.fact1481 Shared01.fact1284 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact825 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic30 _ _ _ Shared03.fact1378 Shared03.fact1640 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact826 : ¬(CompactSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact827 : LocallyCompactSpace (sp61) :=
  propLogic30 _ _ _ Shared03.fact1377 Shared01.fact1293 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact828 : ¬(PrespectralSpace (sp61)) :=
  propLogic33 _ _ _ Shared01.fact1288 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact829 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic33 _ _ _ Shared03.fact1596 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact830 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact831 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic33 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact832 : ¬(Finite (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact833 : ¬(Countable (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact834 : FirstCountableTopology (sp61) :=
  propLogic30 _ _ _ Shared03.fact1393 Shared03.fact1609 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact835 : ¬(SecondCountableTopology (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact836 : BaireSpace (sp61) :=
  propLogic30 _ _ _ Shared03.fact1457 Shared03.fact1594 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact837 : T0Space (sp61) :=
  propLogic30 _ _ _ Shared03.fact1399 Shared03.fact1624 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp77)))
private theorem fact838 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic18 _ _ _ fact739 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact839 : ¬(T1Space (sp9)) :=
  propLogic24 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact840 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic24 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact841 : ¬(T2Space (sp9)) :=
  propLogic24 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact842 : TopologyByExample.DSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact728 fact747 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact843 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact766 fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact844 : TopologyByExample.SoberSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact753 fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact845 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic18 _ _ _ fact753 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact846 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact745 fact755 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact847 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic18 _ _ _ fact757 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact848 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic18 _ _ _ fact759 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact849 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact725 fact761 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact850 : CompactSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact1953 Shared03.fact1601 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact851 : CompactSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact716 fact850 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact852 : LocallyCompactSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact741 fact764 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact853 : ¬(PrespectralSpace (sp9)) :=
  propLogic18 _ _ _ fact766 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact854 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic18 _ _ _ fact768 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact855 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic24 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact856 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic24 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact857 : ¬(Finite (sp9)) :=
  propLogic24 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact858 : ¬(Countable (sp9)) :=
  propLogic24 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact859 : FirstCountableTopology (sp9) :=
  propLogic61 _ _ _ Shared03.fact735 fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact860 : ¬(SecondCountableTopology (sp9)) :=
  propLogic24 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact861 : BaireSpace (sp9) :=
  propLogic61 _ _ _ Shared03.fact709 fact778 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact862 : T0Space (sp9) :=
  propLogic61 _ _ _ Shared03.fact759 fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp41)))
private theorem fact863 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact1298 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact864 : ¬(T1Space (sp33)) :=
  propLogic33 _ _ _ Shared02.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact865 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic33 _ _ _ Shared02.fact988 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact866 : ¬(T2Space (sp33)) :=
  propLogic33 _ _ _ Shared02.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact867 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1840 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact868 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1859 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact869 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1854 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact870 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic28 _ _ _ Shared01.fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact871 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1850 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact872 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact1276 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact873 : TopologyByExample.CSpace (sp33) :=
  propLogic30 _ _ _ Shared03.fact1588 Shared03.fact1829 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact874 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic30 _ _ _ Shared03.fact1639 Shared03.fact1836 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact875 : CompactSpace (sp33) :=
  propLogic30 _ _ _ Shared03.fact1600 Shared02.fact976 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact876 : LocallyCompactSpace (sp33) :=
  propLogic30 _ _ _ Shared03.fact1589 Shared03.fact1846 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact877 : ¬(PrespectralSpace (sp33)) :=
  propLogic28 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact878 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1831 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact879 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1848 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact880 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic33 _ _ _ Shared02.fact1005 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact881 : ¬(Finite (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1842 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact882 : ¬(Countable (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1838 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact883 : FirstCountableTopology (sp33) :=
  propLogic30 _ _ _ Shared03.fact1608 Shared03.fact1844 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact884 : ¬(SecondCountableTopology (sp33)) :=
  propLogic33 _ _ _ Shared03.fact1852 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact885 : BaireSpace (sp33) :=
  propLogic30 _ _ _ Shared03.fact1881 Shared02.fact967 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact886 : T0Space (sp33) :=
  propLogic30 _ _ _ Shared03.fact1623 Shared03.fact1857 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact887 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic18 _ _ _ Shared01.fact1299 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact888 : ¬(T1Space (sp31)) :=
  propLogic24 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact889 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic24 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact890 : ¬(T2Space (sp31)) :=
  propLogic24 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact891 : TopologyByExample.DSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact728 fact375 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact892 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact766 fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact893 : TopologyByExample.SoberSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact753 fact383 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact894 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic18 _ _ _ Shared01.fact1274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact895 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact745 Shared03.fact1613 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact896 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic18 _ _ _ Shared01.fact1277 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact897 : TopologyByExample.CSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact712 Shared01.fact1284 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact898 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact725 Shared03.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact899 : CompactSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact716 Shared03.fact1601 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact900 : LocallyCompactSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact741 Shared01.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact901 : ¬(PrespectralSpace (sp31)) :=
  propLogic18 _ _ _ Shared01.fact1288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact902 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic18 _ _ _ Shared03.fact1596 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact903 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic24 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic24 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact905 : ¬(Finite (sp31)) :=
  propLogic24 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact906 : ¬(Countable (sp31)) :=
  propLogic24 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact907 : FirstCountableTopology (sp31) :=
  propLogic61 _ _ _ Shared03.fact735 Shared03.fact1609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact908 : ¬(SecondCountableTopology (sp31)) :=
  propLogic24 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact909 : BaireSpace (sp31) :=
  propLogic61 _ _ _ Shared03.fact709 Shared03.fact1594 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact910 : T0Space (sp31) :=
  propLogic61 _ _ _ Shared03.fact759 Shared03.fact1624 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp77)))
private theorem fact911 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1435 («conditional_rule.sum-t-d» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact912 : ¬(T1Space (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1437 («conditional_rule.sum-t1» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact913 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1430 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact914 : ¬(T2Space (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1439 («conditional_rule.sum-t2» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact915 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1413 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1414 («conditional_rule.sum-b-space» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic18 _ _ _ Shared02.fact1749 («conditional_rule.sum-c-space» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic61 _ _ _ Shared01.fact1423 Shared02.fact1755 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact919 : ¬(CompactSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1421 («conditional_rule.sum-compact» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact920 : LocallyCompactSpace (sp19) :=
  propLogic61 _ _ _ Shared01.fact1431 Shared02.fact1763 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact921 : ¬(PrespectralSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1422 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact922 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1432 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact923 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1442 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact924 : ¬(Finite (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1425 («conditional_rule.sum-finite» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact925 : ¬(Countable (sp19)) :=
  propLogic24 _ _ _ Shared01.fact1424 («conditional_rule.sum-countable» (X := (sp81)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact926 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1450 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact927 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic33 _ _ _ fact926 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact928 : ¬(T1Space (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1487 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact929 : ¬(T1Space (sp51)) :=
  propLogic33 _ _ _ fact928 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1472 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact931 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic33 _ _ _ fact930 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact932 : ¬(T2Space (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1489 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact933 : ¬(T2Space (sp51)) :=
  propLogic33 _ _ _ fact932 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact934 : TopologyByExample.DSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1590 Shared02.fact1932 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact935 : TopologyByExample.DSpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1389 fact934 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact936 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1592 Shared02.fact1054 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact937 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic30 _ _ _ Shared02.fact1541 fact936 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact938 : TopologyByExample.SoberSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1591 Shared02.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact939 : TopologyByExample.SoberSpace (sp51) :=
  propLogic30 _ _ _ Shared01.fact570 fact938 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1451 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact941 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic33 _ _ _ fact940 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact942 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1612 Shared03.fact979 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact943 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1482 fact942 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact944 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1454 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact945 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic33 _ _ _ fact944 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact946 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1453 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic33 _ _ _ fact946 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact948 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1639 Shared03.fact1466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact949 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1378 fact948 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact950 : ¬(CompactSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact951 : LocallyCompactSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1589 Shared03.fact1465 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact952 : LocallyCompactSpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1377 fact951 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact953 : ¬(PrespectralSpace (sp67)) :=
  propLogic24 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact954 : ¬(PrespectralSpace (sp51)) :=
  propLogic33 _ _ _ fact953 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact955 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1885 Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact956 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic30 _ _ _ Shared01.fact553 fact955 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic33 _ _ _ fact958 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact960 : ¬(Finite (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact961 : ¬(Countable (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact962 : FirstCountableTopology (sp67) :=
  propLogic61 _ _ _ Shared03.fact1608 Shared03.fact970 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact963 : FirstCountableTopology (sp51) :=
  propLogic30 _ _ _ Shared03.fact1393 fact962 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact964 : ¬(SecondCountableTopology (sp51)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact965 : BaireSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1881 Shared03.fact1458 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact966 : BaireSpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1457 fact965 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact967 : T0Space (sp67) :=
  propLogic61 _ _ _ Shared03.fact1623 Shared03.fact996 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact968 : T0Space (sp51) :=
  propLogic30 _ _ _ Shared03.fact1399 fact967 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp67)))
private theorem fact969 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic24 _ _ _ Shared01.fact1298 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact970 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic33 _ _ _ fact969 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact971 : ¬(T1Space (sp69)) :=
  propLogic18 _ _ _ Shared02.fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact972 : ¬(T1Space (sp55)) :=
  propLogic33 _ _ _ fact971 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic18 _ _ _ Shared02.fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact974 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic33 _ _ _ fact973 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact975 : ¬(T2Space (sp69)) :=
  propLogic18 _ _ _ Shared02.fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact976 : ¬(T2Space (sp55)) :=
  propLogic33 _ _ _ fact975 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact977 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact1603 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact978 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic33 _ _ _ fact977 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact979 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact1620 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact980 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic33 _ _ _ fact979 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact981 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic18 _ _ _ Shared03.fact1621 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact982 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic33 _ _ _ fact981 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact983 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic24 _ _ _ Shared01.fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic33 _ _ _ fact983 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact985 : TopologyByExample.ScottTopologySpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1612 Shared03.fact1611 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact986 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic30 _ _ _ Shared03.fact1482 fact985 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic24 _ _ _ Shared01.fact1276 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic33 _ _ _ fact987 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact989 : TopologyByExample.CSpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1588 Shared02.fact1611 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact990 : TopologyByExample.CSpace (sp55) :=
  propLogic30 _ _ _ Shared03.fact1481 fact989 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact991 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1639 Shared03.fact1635 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact992 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic30 _ _ _ Shared03.fact1378 fact991 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact993 : ¬(CompactSpace (sp55)) :=
  propLogic28 _ _ _ Shared03.fact1462 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact994 : LocallyCompactSpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1589 Shared03.fact1634 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact995 : LocallyCompactSpace (sp55) :=
  propLogic30 _ _ _ Shared03.fact1377 fact994 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact996 : ¬(PrespectralSpace (sp69)) :=
  propLogic24 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact997 : ¬(PrespectralSpace (sp55)) :=
  propLogic33 _ _ _ fact996 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact998 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1885 Shared03.fact1887 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact999 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic30 _ _ _ Shared01.fact553 fact998 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic28 _ _ _ Shared03.fact1475 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1001 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic18 _ _ _ Shared02.fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic33 _ _ _ fact1001 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1003 : ¬(Finite (sp55)) :=
  propLogic28 _ _ _ Shared03.fact1461 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1004 : ¬(Countable (sp55)) :=
  propLogic28 _ _ _ Shared03.fact1380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1005 : FirstCountableTopology (sp69) :=
  propLogic61 _ _ _ Shared03.fact1608 Shared03.fact1606 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1006 : FirstCountableTopology (sp55) :=
  propLogic30 _ _ _ Shared03.fact1393 fact1005 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1007 : ¬(SecondCountableTopology (sp55)) :=
  propLogic28 _ _ _ Shared03.fact1396 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1008 : BaireSpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1881 Shared03.fact1587 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1009 : BaireSpace (sp55) :=
  propLogic30 _ _ _ Shared03.fact1457 fact1008 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1010 : T0Space (sp69) :=
  propLogic61 _ _ _ Shared03.fact1623 Shared03.fact1619 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1011 : T0Space (sp55) :=
  propLogic30 _ _ _ Shared03.fact1399 fact1010 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp69)))
private theorem fact1012 : TopologyByExample.DSpace (sp81) :=
  propLogic61 _ _ _ Shared03.fact1389 Shared03.fact1590 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1013 : TopologyByExample.WellFilteredSpace (sp81) :=
  propLogic61 _ _ _ Shared02.fact1541 Shared03.fact1592 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1014 : TopologyByExample.SoberSpace (sp81) :=
  propLogic61 _ _ _ Shared01.fact570 Shared03.fact1591 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic18 _ _ _ fact926 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1016 : ¬(T1Space (sp22)) :=
  propLogic24 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic24 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1018 : ¬(T2Space (sp22)) :=
  propLogic24 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1019 : TopologyByExample.DSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact728 fact934 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1020 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact766 fact936 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1021 : TopologyByExample.SoberSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact753 fact938 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic18 _ _ _ fact940 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1023 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact745 fact942 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ _ fact944 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ _ fact946 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact725 fact948 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1027 : CompactSpace (sp67) :=
  propLogic61 _ _ _ Shared03.fact1600 Shared03.fact1953 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1028 : CompactSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact716 fact1027 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1029 : LocallyCompactSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact741 fact951 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1030 : ¬(PrespectralSpace (sp22)) :=
  propLogic18 _ _ _ fact953 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1031 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact713 fact955 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic24 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic24 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1034 : ¬(Finite (sp22)) :=
  propLogic24 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1035 : ¬(Countable (sp22)) :=
  propLogic24 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1036 : FirstCountableTopology (sp22) :=
  propLogic61 _ _ _ Shared03.fact735 fact962 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1037 : ¬(SecondCountableTopology (sp22)) :=
  propLogic24 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1038 : BaireSpace (sp22) :=
  propLogic61 _ _ _ Shared03.fact709 fact965 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1039 : T0Space (sp22) :=
  propLogic61 _ _ _ Shared03.fact759 fact967 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp67)))
private theorem fact1040 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic24 _ _ _ Shared01.fact1298 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1041 : ¬(T1Space (sp64)) :=
  propLogic18 _ _ _ Shared03.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1043 : ¬(T2Space (sp64)) :=
  propLogic18 _ _ _ Shared03.fact488 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1044 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1045 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact478 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1046 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact485 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic24 _ _ _ Shared01.fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact474 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic24 _ _ _ Shared01.fact1276 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1050 : TopologyByExample.CSpace (sp64) :=
  propLogic61 _ _ _ Shared03.fact1588 Shared03.fact464 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic61 _ _ _ Shared03.fact1639 Shared03.fact470 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1052 : CompactSpace (sp64) :=
  propLogic61 _ _ _ Shared03.fact1600 Shared03.fact467 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1053 : LocallyCompactSpace (sp64) :=
  propLogic61 _ _ _ Shared03.fact1589 Shared03.fact469 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1054 : ¬(PrespectralSpace (sp64)) :=
  propLogic24 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1055 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic61 _ _ _ Shared03.fact1885 Shared03.fact466 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic24 _ _ _ Shared00.fact2009 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic18 _ _ _ Shared03.fact489 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1058 : ¬(Finite (sp64)) :=
  propLogic18 _ _ _ Shared03.fact475 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1059 : ¬(Countable (sp64)) :=
  propLogic18 _ _ _ Shared03.fact472 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1060 : FirstCountableTopology (sp64) :=
  propLogic61 _ _ _ Shared03.fact1608 Shared03.fact476 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1061 : ¬(SecondCountableTopology (sp64)) :=
  propLogic18 _ _ _ Shared03.fact484 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1062 : BaireSpace (sp64) :=
  propLogic61 _ _ _ Shared03.fact1881 Shared03.fact463 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1063 : T0Space (sp64) :=
  propLogic61 _ _ _ Shared03.fact1623 Shared03.fact477 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1064 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact1298 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1065 : ¬(T1Space (sp58)) :=
  propLogic32 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic32 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1067 : ¬(T2Space (sp58)) :=
  propLogic32 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1068 : TopologyByExample.DSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact728 Shared03.fact1590 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1069 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact766 Shared03.fact1592 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1070 : TopologyByExample.SoberSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact753 Shared03.fact1591 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1071 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic34 _ _ _ Shared01.fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1072 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact745 Shared03.fact1612 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1073 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact1276 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1074 : TopologyByExample.CSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact712 Shared03.fact1588 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1075 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact725 Shared03.fact1639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1076 : CompactSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact716 Shared03.fact1600 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1077 : LocallyCompactSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact741 Shared03.fact1589 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1078 : ¬(PrespectralSpace (sp58)) :=
  propLogic34 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1079 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact713 Shared03.fact1885 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic32 _ _ _ Shared03.fact729 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1081 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic32 _ _ _ Shared03.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1082 : ¬(Finite (sp58)) :=
  propLogic32 _ _ _ Shared03.fact730 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1083 : ¬(Countable (sp58)) :=
  propLogic32 _ _ _ Shared03.fact727 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1084 : FirstCountableTopology (sp58) :=
  propLogic60 _ _ _ Shared03.fact735 Shared03.fact1608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1085 : ¬(SecondCountableTopology (sp58)) :=
  propLogic32 _ _ _ Shared03.fact747 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1086 : BaireSpace (sp58) :=
  propLogic60 _ _ _ Shared03.fact709 Shared03.fact1881 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1087 : T0Space (sp58) :=
  propLogic60 _ _ _ Shared03.fact759 Shared03.fact1623 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1088 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1425 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1089 : ¬(T1Space (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1427 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1090 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1420 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1091 : ¬(T2Space (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1428 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1092 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1410 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1411 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1414 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1095 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared02.fact1417 fact728 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1096 : ¬(CompactSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1415 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1097 : LocallyCompactSpace (sp3) :=
  propLogic60 _ _ _ Shared02.fact1421 fact731 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1098 : ¬(PrespectralSpace (sp3)) :=
  propLogic34 _ _ _ fact733 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1422 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1429 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1101 : ¬(Finite (sp3)) :=
  propLogic32 _ _ _ Shared02.fact1418 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1102 : ¬(Countable (sp44)) :=
  propLogic18 _ _ _ fact421 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact1103 : ¬(Countable (sp3)) :=
  propLogic34 _ _ _ fact1102 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp44)))
private theorem fact1104 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic18 _ _ _ fact739 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1105 : ¬(T1Space (sp16)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1106 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1107 : ¬(T2Space (sp16)) :=
  propLogic24 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1108 : TopologyByExample.DSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact781 fact747 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1109 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact799 fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1110 : TopologyByExample.SoberSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact793 fact751 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic18 _ _ _ fact753 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1112 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact791 fact755 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ _ fact757 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic18 _ _ _ fact759 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1115 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact302 fact761 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1116 : ¬(CompactSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1117 : LocallyCompactSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact301 fact764 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1118 : ¬(PrespectralSpace (sp16)) :=
  propLogic18 _ _ _ fact766 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1119 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic18 _ _ _ fact768 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1122 : ¬(Finite (sp16)) :=
  propLogic24 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1123 : ¬(Countable (sp41)) :=
  propLogic33 _ _ _ fact421 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact1124 : ¬(Countable (sp16)) :=
  propLogic18 _ _ _ fact1123 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1125 : FirstCountableTopology (sp16) :=
  propLogic61 _ _ _ Shared03.fact783 fact775 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1126 : SecondCountableTopology (sp41) :=
  propLogic30 _ _ _ Shared03.fact969 Shared03.fact1617 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact1127 : SecondCountableTopology (sp16) :=
  propLogic61 _ _ _ Shared03.fact792 fact1126 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1128 : BaireSpace (sp16) :=
  propLogic61 _ _ _ Shared03.fact775 fact778 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1129 : T0Space (sp16) :=
  propLogic61 _ _ _ Shared03.fact360 fact780 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1130 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ _ fact782 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1131 : ¬(T1Space (sp20)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1132 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1133 : ¬(T2Space (sp20)) :=
  propLogic24 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1134 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic18 _ _ _ Shared03.fact1604 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1135 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ _ Shared03.fact1626 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1136 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ _ Shared03.fact1622 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1137 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ _ fact793 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1138 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact791 Shared03.fact1614 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1139 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ _ fact796 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1140 : TopologyByExample.CSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact777 fact798 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1141 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact302 fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1142 : ¬(CompactSpace (sp20)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1143 : LocallyCompactSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact301 fact731 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1144 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ _ fact733 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1145 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ _ Shared03.fact1597 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1146 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1147 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic24 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1148 : ¬(Finite (sp20)) :=
  propLogic24 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1149 : ¬(Countable (sp20)) :=
  propLogic18 _ _ _ fact1102 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1150 : FirstCountableTopology (sp20) :=
  propLogic61 _ _ _ Shared03.fact783 Shared03.fact1610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1151 : SecondCountableTopology (sp20) :=
  propLogic61 _ _ _ Shared03.fact792 Shared03.fact1618 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1152 : BaireSpace (sp20) :=
  propLogic61 _ _ _ Shared03.fact775 Shared03.fact1595 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1153 : T0Space (sp20) :=
  propLogic61 _ _ _ Shared03.fact360 Shared03.fact1625 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1154 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic18 _ _ _ Shared01.fact1299 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1155 : ¬(T1Space (sp50)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1156 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1157 : ¬(T2Space (sp50)) :=
  propLogic24 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1158 : TopologyByExample.DSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact781 fact375 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1159 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact799 fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1160 : TopologyByExample.SoberSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact793 fact383 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1161 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic18 _ _ _ Shared01.fact1274 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1162 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact791 Shared03.fact1613 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic18 _ _ _ Shared01.fact1277 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1164 : TopologyByExample.CSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact777 Shared01.fact1284 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1165 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact302 Shared03.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1166 : ¬(CompactSpace (sp50)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1167 : LocallyCompactSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact301 Shared01.fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1168 : ¬(PrespectralSpace (sp50)) :=
  propLogic18 _ _ _ Shared01.fact1288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1169 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic18 _ _ _ Shared03.fact1596 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1170 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1171 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic24 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1172 : ¬(Finite (sp50)) :=
  propLogic24 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1173 : ¬(Countable (sp50)) :=
  propLogic18 _ _ _ fact421 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1174 : FirstCountableTopology (sp50) :=
  propLogic61 _ _ _ Shared03.fact783 Shared03.fact1609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1175 : SecondCountableTopology (sp50) :=
  propLogic61 _ _ _ Shared03.fact792 Shared03.fact1617 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1176 : BaireSpace (sp50) :=
  propLogic61 _ _ _ Shared03.fact775 Shared03.fact1594 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1177 : T0Space (sp50) :=
  propLogic61 _ _ _ Shared03.fact360 Shared03.fact1624 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp77)))
private theorem fact1178 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic33 _ _ _ fact782 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1179 : ¬(T1Space (sp15)) :=
  propLogic33 _ _ _ fact784 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1180 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic33 _ _ _ fact786 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1181 : ¬(T2Space (sp15)) :=
  propLogic33 _ _ _ fact788 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1182 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic33 _ _ _ fact793 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1183 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic33 _ _ _ fact796 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1184 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic28 _ _ _ Shared03.fact1453 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1185 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1466 fact728 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1186 : LocallyCompactSpace (sp15) :=
  propLogic30 _ _ _ Shared03.fact1465 fact731 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1187 : ¬(PrespectralSpace (sp15)) :=
  propLogic33 _ _ _ fact733 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic18 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic33 _ _ _ fact1188 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic33 _ _ _ fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1191 : ¬(Finite (sp44)) :=
  propLogic24 _ _ _ Shared02.fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp77)))
private theorem fact1192 : ¬(Finite (sp15)) :=
  propLogic33 _ _ _ fact1191 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1193 : ¬(Countable (sp15)) :=
  propLogic33 _ _ _ fact1102 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1194 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic33 _ _ _ Shared01.fact1294 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact1195 : ¬(Finite (sp41)) :=
  propLogic33 _ _ _ fact424 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp77)))
private theorem fact1196 : ¬(TopologyByExample.TDSpace (sp76)) :=
  propLogic34 _ _ _ Shared01.fact1298 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1197 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic32 _ _ _ fact1196 («conditional_rule.sum-t-d» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1198 : ¬(T1Space (sp76)) :=
  propLogic32 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1199 : ¬(T1Space (sp14)) :=
  propLogic32 _ _ _ fact1198 («conditional_rule.sum-t1» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1200 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic32 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1201 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic32 _ _ _ fact1200 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1202 : ¬(T2Space (sp76)) :=
  propLogic32 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1203 : ¬(T2Space (sp14)) :=
  propLogic32 _ _ _ fact1202 («conditional_rule.sum-t2» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic34 _ _ _ Shared01.fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1205 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic32 _ _ _ fact1204 («conditional_rule.sum-alexandrov» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic34 _ _ _ Shared01.fact1276 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1207 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic32 _ _ _ fact1206 («conditional_rule.sum-b-space» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1208 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic34 _ _ _ Shared02.fact1749 («conditional_rule.sum-c-space» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1209 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic60 _ _ _ Shared03.fact302 Shared03.fact1639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1210 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic60 _ _ _ fact1209 Shared02.fact1755 («conditional_rule.sum-core-compact» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1211 : ¬(CompactSpace (sp76)) :=
  propLogic32 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1212 : ¬(CompactSpace (sp14)) :=
  propLogic32 _ _ _ fact1211 («conditional_rule.sum-compact» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1213 : LocallyCompactSpace (sp76) :=
  propLogic60 _ _ _ Shared03.fact301 Shared03.fact1589 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1214 : LocallyCompactSpace (sp14) :=
  propLogic60 _ _ _ fact1213 Shared02.fact1763 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1215 : ¬(PrespectralSpace (sp76)) :=
  propLogic34 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1216 : ¬(PrespectralSpace (sp14)) :=
  propLogic32 _ _ _ fact1215 («conditional_rule.sum-compact-open-basis» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1217 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic32 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1218 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic32 _ _ _ fact1217 («conditional_rule.sum-noetherian» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1219 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic32 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1220 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic32 _ _ _ fact1219 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1221 : ¬(Finite (sp76)) :=
  propLogic32 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1222 : ¬(Finite (sp14)) :=
  propLogic32 _ _ _ fact1221 («conditional_rule.sum-finite» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1223 : ¬(Countable (sp76)) :=
  propLogic34 _ _ _ Shared01.fact1270 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1224 : ¬(Countable (sp14)) :=
  propLogic32 _ _ _ fact1223 («conditional_rule.sum-countable» (X := (sp76)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1225 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic18 _ _ _ fact926 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1226 : ¬(T1Space (sp40)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1227 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1228 : ¬(T2Space (sp40)) :=
  propLogic24 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1229 : TopologyByExample.DSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact781 fact934 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1230 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact799 fact936 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1231 : TopologyByExample.SoberSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact793 fact938 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1232 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic18 _ _ _ fact940 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1233 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact791 fact942 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1234 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic18 _ _ _ fact944 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1235 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic18 _ _ _ fact946 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1236 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact302 fact948 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1237 : ¬(CompactSpace (sp40)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1238 : LocallyCompactSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact301 fact951 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1239 : ¬(PrespectralSpace (sp40)) :=
  propLogic18 _ _ _ fact953 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1240 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact778 fact955 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1241 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1242 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic24 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1243 : ¬(Finite (sp40)) :=
  propLogic24 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1244 : ¬(Countable (sp67)) :=
  propLogic24 _ _ _ Shared01.fact1270 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1245 : ¬(Countable (sp40)) :=
  propLogic18 _ _ _ fact1244 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1246 : FirstCountableTopology (sp40) :=
  propLogic61 _ _ _ Shared03.fact783 fact962 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1247 : SecondCountableTopology (sp67) :=
  propLogic61 _ _ _ Shared03.fact1607 Shared03.fact969 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1248 : SecondCountableTopology (sp40) :=
  propLogic61 _ _ _ Shared03.fact792 fact1247 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1249 : BaireSpace (sp40) :=
  propLogic61 _ _ _ Shared03.fact775 fact965 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1250 : T0Space (sp40) :=
  propLogic61 _ _ _ Shared03.fact360 fact967 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp67)))
private theorem fact1251 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic18 _ _ _ fact969 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1252 : ¬(T1Space (sp43)) :=
  propLogic24 _ _ _ Shared03.fact797 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1254 : ¬(T2Space (sp43)) :=
  propLogic24 _ _ _ Shared03.fact798 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1255 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic18 _ _ _ fact977 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1256 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic18 _ _ _ fact979 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1257 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic18 _ _ _ fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1258 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic18 _ _ _ fact983 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1259 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic61 _ _ _ Shared03.fact791 fact985 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1260 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic18 _ _ _ fact987 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1261 : TopologyByExample.CSpace (sp43) :=
  propLogic61 _ _ _ Shared03.fact777 fact989 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1262 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic61 _ _ _ Shared03.fact302 fact991 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1263 : ¬(CompactSpace (sp43)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1264 : LocallyCompactSpace (sp43) :=
  propLogic61 _ _ _ Shared03.fact301 fact994 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1265 : ¬(PrespectralSpace (sp43)) :=
  propLogic18 _ _ _ fact996 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1266 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic61 _ _ _ Shared03.fact778 fact998 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic24 _ _ _ Shared03.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1268 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic24 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1269 : ¬(Finite (sp43)) :=
  propLogic24 _ _ _ Shared03.fact782 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1270 : ¬(Countable (sp69)) :=
  propLogic24 _ _ _ Shared01.fact1270 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(Countable (sp43)) :=
  propLogic18 _ _ _ fact1270 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1272 : FirstCountableTopology (sp43) :=
  propLogic61 _ _ _ Shared03.fact783 fact1005 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1273 : SecondCountableTopology (sp69) :=
  propLogic61 _ _ _ Shared03.fact1607 Shared03.fact1616 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : SecondCountableTopology (sp43) :=
  propLogic61 _ _ _ Shared03.fact792 fact1273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1275 : BaireSpace (sp43) :=
  propLogic61 _ _ _ Shared03.fact775 fact1008 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1276 : T0Space (sp43) :=
  propLogic61 _ _ _ Shared03.fact360 fact1010 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp69)))
private theorem fact1277 : TopologyByExample.DSpace (sp76) :=
  propLogic60 _ _ _ Shared03.fact781 Shared03.fact1590 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1278 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic60 _ _ _ Shared03.fact799 Shared03.fact1592 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1279 : TopologyByExample.SoberSpace (sp76) :=
  propLogic60 _ _ _ Shared03.fact793 Shared03.fact1591 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1280 : TopologyByExample.CSpace (sp76) :=
  propLogic60 _ _ _ Shared03.fact777 Shared03.fact1588 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1918 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1282 : ¬(T1Space (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1920 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1912 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1284 : ¬(T2Space (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1921 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1285 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1895 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1896 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1287 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic33 _ _ _ Shared02.fact1749 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1288 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic30 _ _ _ Shared03.fact1639 Shared02.fact1755 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1289 : LocallyCompactSpace (sp38) :=
  propLogic30 _ _ _ Shared03.fact1589 Shared02.fact1763 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1290 : ¬(PrespectralSpace (sp38)) :=
  propLogic28 _ _ _ Shared01.fact1275 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic28 _ _ _ Shared00.fact2009 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1293 : ¬(Finite (sp38)) :=
  propLogic33 _ _ _ Shared00.fact1910 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1294 : ¬(Countable (sp38)) :=
  propLogic28 _ _ _ Shared01.fact1270 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1295 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic24 _ _ _ Shared00.fact2009 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1296 : ¬(Finite (sp67)) :=
  propLogic18 _ _ _ Shared03.fact1471 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1297 : CompactSpace (sp69) :=
  propLogic61 _ _ _ Shared03.fact1600 Shared03.fact1599 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic24 _ _ _ Shared00.fact2009 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1299 : ¬(Finite (sp69)) :=
  propLogic18 _ _ _ Shared02.fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1300 : ¬(Finite TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ Shared01.fact1270 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1301 : TopologyByExample.TDSpace (sp62) :=
  propLogic23 _ _ fact277 («conditional_rule.closed-extension-t-d» (X := (sp82)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1302 : Nonempty (CofiniteTopology ℕ) := by
  have h2633 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2633
  have h2632 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2633
    exact (inferInstance))
  exact h2632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1303 : Nonempty (sp82) := by
  have h2634 : Nonempty (CofiniteTopology ℕ) := condition1302
  let : Nonempty (CofiniteTopology ℕ) := h2634
  have h2631 : Nonempty (sp82) := inferInstance
  exact h2631
private theorem fact1304 : ¬(T1Space (sp62)) :=
  have _h2635 : Nonempty (sp82) := condition1303
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp82)))
private theorem fact1305 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2638 : Nonempty (sp82) := condition1303
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp82)))
private theorem fact1306 : ¬(T2Space (sp62)) :=
  have _h2641 : Nonempty (sp82) := condition1303
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp82)))
private theorem fact1307 : TopologyByExample.DSpace (sp62) :=
  propLogic23 _ _ fact281 («conditional_rule.closed-extension-d-space» (X := (sp82)))
private theorem fact1308 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic20 _ _ fact282 («conditional_rule.closed-extension-well-filtered» (X := (sp82)))
private theorem fact1309 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic20 _ _ fact283 («conditional_rule.closed-extension-sober» (X := (sp82)))
private theorem fact1310 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic19 _ _ fact284 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp82)))
private theorem fact1311 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic27 _ _ _ fact285 («conditional_rule.closed-extension-scott» (X := (sp82)))
private theorem fact1312 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic20 _ _ fact286 («conditional_rule.closed-extension-b-space» (X := (sp82)))
private theorem fact1313 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic20 _ _ fact287 («conditional_rule.closed-extension-c-space» (X := (sp82)))
private theorem fact1314 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic20 _ _ fact291 («conditional_rule.closed-extension-core-compact» (X := (sp82)))
private theorem fact1315 : ¬(CompactSpace (sp62)) :=
  propLogic20 _ _ fact293 («conditional_rule.closed-extension-compact» (X := (sp82)))
private theorem fact1316 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic20 _ _ fact295 («conditional_rule.closed-extension-locally-compact» (X := (sp82)))
private theorem fact1317 : ¬(PrespectralSpace (sp62)) :=
  propLogic20 _ _ fact297 («conditional_rule.closed-extension-compact-open-basis» (X := (sp82)))
private theorem fact1318 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic20 _ _ fact298 («conditional_rule.closed-extension-coherent» (X := (sp82)))
private theorem fact1319 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic20 _ _ fact300 («conditional_rule.closed-extension-noetherian» (X := (sp82)))
private theorem fact1320 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2670 : Nonempty (sp82) := condition1303
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact1321 : ¬(Finite (sp62)) :=
  propLogic20 _ _ fact302 («conditional_rule.closed-extension-finite» (X := (sp82)))
private theorem fact1322 : Countable (sp62) :=
  propLogic23 _ _ fact303 («conditional_rule.closed-extension-countable» (X := (sp82)))
private theorem fact1323 : FirstCountableTopology (sp62) :=
  propLogic23 _ _ fact305 («conditional_rule.closed-extension-first-countable» (X := (sp82)))
private theorem fact1324 : SecondCountableTopology (sp62) :=
  propLogic23 _ _ fact307 («conditional_rule.closed-extension-second-countable» (X := (sp82)))
private theorem fact1325 : BaireSpace (sp62) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp82)))
private theorem fact1326 : T0Space (sp62) :=
  propLogic23 _ _ fact309 («conditional_rule.closed-extension-t0» (X := (sp82)))
private theorem fact1327 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic20 _ _ fact315 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1328 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2688 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2688
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1329 : Nonempty (sp54) := by
  have h2689 : Nonempty TopologyByExample.NatTopScottSpace := condition1328
  let : Nonempty TopologyByExample.NatTopScottSpace := h2689
  have h2687 : Nonempty (sp54) := inferInstance
  exact h2687
private theorem fact1330 : ¬(T1Space (sp30)) :=
  have _h2690 : Nonempty (sp54) := condition1329
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1331 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2693 : Nonempty (sp54) := condition1329
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1332 : ¬(T2Space (sp30)) :=
  have _h2696 : Nonempty (sp54) := condition1329
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1333 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic20 _ _ fact319 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1334 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic20 _ _ fact320 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1335 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic20 _ _ fact321 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1336 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ fact322 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1337 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic27 _ _ _ fact323 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1338 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic20 _ _ fact324 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1339 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic20 _ _ fact325 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1340 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic23 _ _ fact326 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1341 : CompactSpace (sp30) :=
  propLogic23 _ _ fact327 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1342 : LocallyCompactSpace (sp30) :=
  propLogic23 _ _ fact328 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1343 : PrespectralSpace (sp30) :=
  propLogic23 _ _ fact329 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1344 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic20 _ _ fact330 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1345 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic20 _ _ fact331 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1346 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2725 : Nonempty (sp54) := condition1329
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1347 : ¬(Finite (sp30)) :=
  propLogic20 _ _ fact333 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1348 : Countable (sp30) :=
  propLogic23 _ _ fact334 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1349 : FirstCountableTopology (sp30) :=
  propLogic23 _ _ fact335 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1350 : SecondCountableTopology (sp30) :=
  propLogic23 _ _ fact336 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1351 : BaireSpace (sp30) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1352 : T0Space (sp30) :=
  propLogic23 _ _ fact338 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1353 : PrespectralSpace (TopologyByExample.ClosedExtension (sp79)) :=
  propLogic23 _ _ Shared03.fact1402 («conditional_rule.closed-extension-compact-open-basis» (X := (sp79)))
private theorem fact1354 : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.scottTopologySpace
private theorem fact1355 : T0Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.t0Space
private theorem fact1356 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.wellFilteredSpace
private theorem fact1357 : ¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_soberSpace
private theorem fact1358 : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic119 _ _ _ _ fact1355 fact1356 fact1357 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1359 : ¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1358 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1360 : ¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic5 _ _ _ fact1354 fact1359 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1361 : ¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1360 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1362 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_coherentSpace
private theorem fact1363 : ¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1362 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1364 : ¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1357 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1365 : TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
  propLogic3 _ _ _ fact1355 fact1356 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1366 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic120 _ _ _ _ fact1355 fact1356 fact1357 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1367 : ¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1366 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1368 : ¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1367 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1369 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic120 _ _ _ _ fact1355 fact1356 fact1357 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1370 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_compactSpace
private theorem fact1371 : ¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1366 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1372 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1370 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1373 : PreirreducibleSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.preirreducibleSpace
private theorem fact1374 : LocallyConnectedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
  propLogic2 _ _ fact1373 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1375 : ¬(ParacompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic5 _ _ _ fact1373 fact1370 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1376 : ¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic17 _ _ _ fact1374 fact1375 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1377 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1370 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1378 : ¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_countable
private theorem fact1379 : ¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1358 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1380 : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.baireSpace
private theorem fact1381 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1360 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1382 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic6 _ _ fact1381 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1383 : ¬(T1Space (sp35)) :=
  propLogic0 _ _ fact1382 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp35)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1362 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1385 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic6 _ _ fact1384 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1386 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic0 _ _ fact1385 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp35)))
private theorem fact1387 : TopologyByExample.PathPreconnectedSpace (sp35) :=
  propLogic9 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1388 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := by
  have h2794 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := inferInstance
  exact h2794
private theorem fact1389 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  have _h2795 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := condition1388
  propLogic8 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1390 : ¬(TopologyByExample.ArcConnectedSpace (sp35)) :=
  propLogic7 _ _ fact1389 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1391 : ¬(T2Space (sp35)) :=
  propLogic5 _ _ _ fact1387 fact1390 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp35)))
private theorem fact1392 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic11 _ _ fact1365 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1393 : TopologyByExample.DSpace (sp35) :=
  propLogic11 _ _ fact1392 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1394 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic11 _ _ fact1356 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1395 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic11 _ _ fact1394 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1396 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1357 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1397 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic6 _ _ fact1396 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1398 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1359 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic7 _ _ fact1398 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1400 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic11 _ _ fact1354 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1401 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic16 _ _ _ fact1400 fact1392 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1402 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1368 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic6 _ _ fact1402 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1404 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1367 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1405 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic6 _ _ fact1404 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1406 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1369 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1407 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic6 _ _ fact1406 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1408 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1409 : CompactSpace (sp35) :=
  propLogic11 _ _ fact1408 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1410 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1366 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1411 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic6 _ _ fact1410 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1412 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1371 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1413 : ¬(PrespectralSpace (sp35)) :=
  propLogic6 _ _ fact1412 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1372 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1415 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic6 _ _ fact1414 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1416 : LocallyPathConnectedSpace (sp35) :=
  propLogic9 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1417 : LocallyConnectedSpace (sp35) :=
  propLogic12 _ _ fact1416 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp35)))
private theorem fact1418 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic9 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1419 : CountablyCompactSpace (sp35) :=
  propLogic11 _ _ fact1418 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1420 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1358 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1421 : ¬(FirstCountableTopology (sp35)) :=
  propLogic6 _ _ fact1420 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1422 : ¬(PerfectlyNormalSpace (sp35)) :=
  propLogic17 _ _ _ fact1419 fact1421 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp35)))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic17 _ _ _ fact1417 fact1422 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp35)))
private theorem fact1424 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1377 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1425 : ¬(Finite (sp35)) :=
  propLogic6 _ _ fact1424 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1426 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1378 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1427 : ¬(Countable (sp35)) :=
  propLogic6 _ _ fact1426 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1428 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic6 _ _ fact1379 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1429 : ¬(SecondCountableTopology (sp35)) :=
  propLogic6 _ _ fact1428 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1430 : BaireSpace (sp35) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1431 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic11 _ _ fact1355 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1432 : T0Space (sp35) :=
  propLogic11 _ _ fact1431 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1433 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact879 («conditional_rule.sum-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1434 : ¬(T1Space (sp57)) :=
  propLogic24 _ _ _ Shared00.fact1414 («conditional_rule.sum-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact1416 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1436 : ¬(T2Space (sp57)) :=
  propLogic24 _ _ _ Shared00.fact1417 («conditional_rule.sum-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1437 : TopologyByExample.DSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact860 fact1365 («conditional_rule.sum-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1438 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact859 fact1356 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1439 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic18 _ _ _ fact1357 («conditional_rule.sum-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1440 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic24 _ _ _ Shared01.fact838 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1441 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact876 fact1354 («conditional_rule.sum-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1442 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact841 («conditional_rule.sum-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1443 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact840 («conditional_rule.sum-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1444 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact836 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1445 : ¬(CompactSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact862 («conditional_rule.sum-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1446 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact837 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1447 : ¬(PrespectralSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact851 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1448 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic18 _ _ _ fact1362 («conditional_rule.sum-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1449 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact874 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact1418 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1451 : ¬(Finite (sp57)) :=
  propLogic24 _ _ _ Shared01.fact863 («conditional_rule.sum-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1452 : ¬(Countable (sp57)) :=
  propLogic24 _ _ _ Shared01.fact854 («conditional_rule.sum-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1453 : ¬(FirstCountableTopology (sp57)) :=
  propLogic18 _ _ _ fact1358 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1454 : ¬(SecondCountableTopology (sp57)) :=
  propLogic18 _ _ _ fact1379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1455 : ¬(BaireSpace (sp57)) :=
  propLogic24 _ _ _ Shared01.fact843 («conditional_rule.sum-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1456 : T0Space (sp57) :=
  propLogic61 _ _ _ Shared01.fact856 fact1355 («conditional_rule.sum-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1457 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic32 _ _ _ fact1382 («conditional_rule.sum-t-d» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1458 : ¬(T1Space (sp2)) :=
  propLogic32 _ _ _ fact1383 («conditional_rule.sum-t1» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic32 _ _ _ fact1386 («conditional_rule.sum-kc-space» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1460 : ¬(T2Space (sp2)) :=
  propLogic32 _ _ _ fact1391 («conditional_rule.sum-t2» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1461 : TopologyByExample.DSpace (sp2) :=
  propLogic60 _ _ _ fact1393 Shared01.fact861 («conditional_rule.sum-d-space» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1462 : TopologyByExample.WellFilteredSpace (sp2) :=
  propLogic60 _ _ _ fact1395 Shared01.fact885 («conditional_rule.sum-well-filtered» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1463 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic32 _ _ _ fact1397 («conditional_rule.sum-sober» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic32 _ _ _ fact1399 («conditional_rule.sum-alexandrov» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1465 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic60 _ _ _ fact1401 Shared01.fact877 («conditional_rule.sum-scott» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1466 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic32 _ _ _ fact1403 («conditional_rule.sum-b-space» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1467 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic32 _ _ _ fact1405 («conditional_rule.sum-c-space» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1468 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic32 _ _ _ fact1407 («conditional_rule.sum-core-compact» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1469 : CompactSpace (sp2) :=
  propLogic60 _ _ _ fact1409 Shared01.fact850 («conditional_rule.sum-compact» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1470 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic32 _ _ _ fact1411 («conditional_rule.sum-locally-compact» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1471 : ¬(PrespectralSpace (sp2)) :=
  propLogic32 _ _ _ fact1413 («conditional_rule.sum-compact-open-basis» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1472 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic32 _ _ _ fact1385 («conditional_rule.sum-coherent» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic32 _ _ _ fact1415 («conditional_rule.sum-noetherian» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic32 _ _ _ fact1423 («conditional_rule.sum-zero-dimensional» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1475 : ¬(Finite (sp2)) :=
  propLogic32 _ _ _ fact1425 («conditional_rule.sum-finite» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1476 : ¬(Countable (sp2)) :=
  propLogic32 _ _ _ fact1427 («conditional_rule.sum-countable» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1477 : ¬(FirstCountableTopology (sp2)) :=
  propLogic32 _ _ _ fact1421 («conditional_rule.sum-first-countable» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1478 : ¬(SecondCountableTopology (sp2)) :=
  propLogic32 _ _ _ fact1429 («conditional_rule.sum-second-countable» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1479 : ¬(BaireSpace (sp2)) :=
  propLogic34 _ _ _ Shared01.fact844 («conditional_rule.sum-baire» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1480 : T0Space (sp2) :=
  propLogic60 _ _ _ fact1432 Shared01.fact881 («conditional_rule.sum-t0» (X := (sp35)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1481 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact185 («conditional_rule.sum-t-d» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1482 : ¬(T1Space (sp1)) :=
  propLogic34 _ _ _ Shared00.fact187 («conditional_rule.sum-t1» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1483 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact180 («conditional_rule.sum-kc-space» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1484 : ¬(T2Space (sp1)) :=
  propLogic34 _ _ _ Shared00.fact188 («conditional_rule.sum-t2» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1485 : TopologyByExample.DSpace (sp1) :=
  propLogic60 _ _ _ fact377 Shared01.fact1404 («conditional_rule.sum-d-space» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1486 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic60 _ _ _ fact382 Shared01.fact1411 («conditional_rule.sum-well-filtered» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1487 : TopologyByExample.SoberSpace (sp1) :=
  propLogic60 _ _ _ fact385 Shared00.fact184 («conditional_rule.sum-sober» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1488 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic34 _ _ _ Shared00.fact169 («conditional_rule.sum-alexandrov» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1489 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic60 _ _ _ fact387 Shared01.fact1406 («conditional_rule.sum-scott» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1490 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact170 («conditional_rule.sum-b-space» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1491 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact172 («conditional_rule.sum-c-space» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1492 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact176 («conditional_rule.sum-core-compact» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1493 : ¬(CompactSpace (sp1)) :=
  propLogic34 _ _ _ Shared01.fact1400 («conditional_rule.sum-compact» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1494 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact181 («conditional_rule.sum-locally-compact» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1495 : ¬(PrespectralSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact175 («conditional_rule.sum-compact-open-basis» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1496 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic32 _ _ _ fact394 («conditional_rule.sum-coherent» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1497 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact182 («conditional_rule.sum-noetherian» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1498 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact190 («conditional_rule.sum-zero-dimensional» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1499 : ¬(Finite (sp1)) :=
  propLogic34 _ _ _ Shared00.fact179 («conditional_rule.sum-finite» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1500 : ¬(Countable (sp1)) :=
  propLogic34 _ _ _ Shared01.fact1402 («conditional_rule.sum-countable» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1501 : ¬(FirstCountableTopology (sp1)) :=
  propLogic32 _ _ _ fact401 («conditional_rule.sum-first-countable» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1502 : ¬(SecondCountableTopology (sp1)) :=
  propLogic32 _ _ _ fact402 («conditional_rule.sum-second-countable» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1503 : BaireSpace (sp1) :=
  propLogic60 _ _ _ fact403 Shared01.fact1393 («conditional_rule.sum-baire» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1504 : T0Space (sp1) :=
  propLogic60 _ _ _ fact404 Shared01.fact1409 («conditional_rule.sum-t0» (X := (sp24)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1505 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact880 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1506 : ¬(T1Space (sp21)) :=
  propLogic24 _ _ _ Shared01.fact882 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1507 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact872 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1508 : ¬(T2Space (sp21)) :=
  propLogic24 _ _ _ Shared01.fact883 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1509 : TopologyByExample.DSpace (sp21) :=
  propLogic61 _ _ _ Shared01.fact861 fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1510 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic61 _ _ _ Shared01.fact885 fact505 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1511 : TopologyByExample.SoberSpace (sp21) :=
  propLogic61 _ _ _ Shared01.fact878 fact506 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic24 _ _ _ Shared01.fact839 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1513 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic61 _ _ _ Shared01.fact877 Shared01.fact914 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1514 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact842 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1515 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact845 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1516 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact853 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1517 : CompactSpace (sp21) :=
  propLogic61 _ _ _ Shared01.fact850 fact509 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1518 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact873 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1519 : ¬(PrespectralSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1520 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic18 _ _ _ fact14 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1521 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact875 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1522 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact886 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1523 : ¬(Finite (sp21)) :=
  propLogic24 _ _ _ Shared01.fact864 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1524 : ¬(Countable (sp21)) :=
  propLogic24 _ _ _ Shared01.fact855 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1525 : ¬(FirstCountableTopology (sp21)) :=
  propLogic18 _ _ _ Shared01.fact905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1526 : ¬(SecondCountableTopology (sp21)) :=
  propLogic18 _ _ _ Shared01.fact918 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1527 : ¬(BaireSpace (sp21)) :=
  propLogic24 _ _ _ Shared01.fact844 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1528 : T0Space (sp21) :=
  propLogic61 _ _ _ Shared01.fact881 Shared01.fact925 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) (Y := (sp73)))
private theorem fact1529 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact77 («conditional_rule.sum-t-d» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1530 : ¬(T1Space (sp0)) :=
  propLogic34 _ _ _ Shared00.fact78 («conditional_rule.sum-t1» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1531 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact80 («conditional_rule.sum-kc-space» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1532 : ¬(T2Space (sp0)) :=
  propLogic34 _ _ _ Shared00.fact89 («conditional_rule.sum-t2» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1533 : TopologyByExample.DSpace (sp0) :=
  propLogic60 _ _ _ fact376 Shared00.fact58 («conditional_rule.sum-d-space» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1534 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic60 _ _ _ fact381 Shared00.fact91 («conditional_rule.sum-well-filtered» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1535 : TopologyByExample.SoberSpace (sp0) :=
  propLogic60 _ _ _ fact384 Shared00.fact86 («conditional_rule.sum-sober» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic34 _ _ _ Shared00.fact24 («conditional_rule.sum-alexandrov» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1537 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic60 _ _ _ Shared03.fact1648 Shared00.fact84 («conditional_rule.sum-scott» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1538 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact31 («conditional_rule.sum-b-space» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1539 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact34 («conditional_rule.sum-c-space» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1540 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1541 : CompactSpace (sp0) :=
  propLogic60 _ _ _ Shared03.fact1632 Shared00.fact41 («conditional_rule.sum-compact» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1542 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact82 («conditional_rule.sum-locally-compact» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1543 : ¬(PrespectralSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact44 («conditional_rule.sum-compact-open-basis» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1544 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic32 _ _ _ fact356 («conditional_rule.sum-coherent» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1545 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact72 («conditional_rule.sum-noetherian» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1546 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact92 («conditional_rule.sum-zero-dimensional» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1547 : ¬(Finite (sp0)) :=
  propLogic34 _ _ _ Shared00.fact62 («conditional_rule.sum-finite» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1548 : ¬(Countable (sp0)) :=
  propLogic34 _ _ _ Shared00.fact51 («conditional_rule.sum-countable» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1549 : ¬(FirstCountableTopology (sp0)) :=
  propLogic32 _ _ _ Shared03.fact1645 («conditional_rule.sum-first-countable» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1550 : ¬(SecondCountableTopology (sp0)) :=
  propLogic32 _ _ _ Shared03.fact1651 («conditional_rule.sum-second-countable» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1551 : BaireSpace (sp0) :=
  propLogic60 _ _ _ Shared03.fact1628 Shared00.fact32 («conditional_rule.sum-baire» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1552 : T0Space (sp0) :=
  propLogic60 _ _ _ Shared03.fact1654 Shared00.fact88 («conditional_rule.sum-t0» (X := (sp39)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1553 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact77 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1554 : ¬(T1Space (sp5)) :=
  propLogic34 _ _ _ Shared00.fact78 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1555 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact80 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1556 : ¬(T2Space (sp5)) :=
  propLogic34 _ _ _ Shared00.fact89 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1557 : TopologyByExample.DSpace (sp5) :=
  propLogic60 _ _ _ fact553 Shared00.fact58 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1558 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic60 _ _ _ fact555 Shared00.fact91 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1559 : TopologyByExample.SoberSpace (sp5) :=
  propLogic60 _ _ _ fact557 Shared00.fact86 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic34 _ _ _ Shared00.fact24 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1561 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic60 _ _ _ fact561 Shared00.fact84 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact31 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact34 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1564 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1565 : CompactSpace (sp5) :=
  propLogic60 _ _ _ fact619 Shared00.fact41 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1566 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact82 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1567 : ¬(PrespectralSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact44 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1568 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic60 _ _ _ fact574 Shared00.fact39 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact72 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact92 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1571 : ¬(Finite (sp5)) :=
  propLogic34 _ _ _ Shared00.fact62 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1572 : ¬(Countable (sp5)) :=
  propLogic34 _ _ _ Shared00.fact51 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1573 : ¬(FirstCountableTopology (sp5)) :=
  propLogic32 _ _ _ fact583 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1574 : ¬(SecondCountableTopology (sp5)) :=
  propLogic32 _ _ _ fact623 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1575 : BaireSpace (sp5) :=
  propLogic60 _ _ _ fact586 Shared00.fact32 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1576 : T0Space (sp5) :=
  propLogic60 _ _ _ fact588 Shared00.fact88 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic1 _ _ Shared02.fact1968 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp78)))
private theorem fact1578 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic29 _ _ _ Shared02.fact1974 fact1577 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp78)))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic51 _ _ _ Shared02.fact1954 Shared02.fact1972 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (sp78)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic1 _ _ fact1579 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp78)))
private theorem fact1581 : ¬(PrespectralSpace (sp78)) :=
  propLogic1 _ _ Shared02.fact1969 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp78)))
private theorem fact1582 : TopologyByExample.UniqueSequentialLimitsSpace (sp78) :=
  propLogic2 _ _ Shared02.fact1960 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp78)))
private theorem fact1583 : ¬(Finite (sp78)) :=
  propLogic1 _ _ Shared02.fact1972 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (sp78)))
private theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic54 _ _ _ fact1582 fact1583 (fun _ _ ↦ «conditional_rule.noetherian-unique-sequential-limits-implies-finite» (X := (sp78)))
private theorem fact1585 : LocallyConnectedSpace (sp78) :=
  propLogic2 _ _ Shared02.fact1953 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp78)))
private theorem fact1586 : TopologicalSpace.SeparableSpace (sp78) :=
  propLogic2 _ _ Shared02.fact1954 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp78)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic118 _ _ _ _ fact1585 fact1586 Shared02.fact1972 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (sp78)))
private theorem fact1588 : TopologyByExample.TDSpace (sp34) :=
  propLogic60 _ _ _ Shared02.fact1244 Shared02.fact1974 («conditional_rule.sum-t-d» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1589 : T1Space (sp34) :=
  propLogic60 _ _ _ Shared02.fact1246 Shared02.fact1956 («conditional_rule.sum-t1» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1590 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1238 («conditional_rule.sum-kc-space» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1591 : ¬(T2Space (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1247 («conditional_rule.sum-t2» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1592 : TopologyByExample.DSpace (sp34) :=
  propLogic60 _ _ _ Shared02.fact1235 Shared02.fact1971 («conditional_rule.sum-d-space» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1593 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic60 _ _ _ Shared02.fact1248 Shared02.fact1967 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1594 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact1973 («conditional_rule.sum-sober» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1595 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1226 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1596 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1241 («conditional_rule.sum-scott» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1597 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1227 («conditional_rule.sum-b-space» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1598 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1229 («conditional_rule.sum-c-space» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1599 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1233 («conditional_rule.sum-core-compact» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1600 : CompactSpace (sp34) :=
  propLogic60 _ _ _ Shared02.fact1231 Shared02.fact1962 («conditional_rule.sum-compact» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1601 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1239 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1602 : ¬(PrespectralSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1232 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1603 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1230 («conditional_rule.sum-coherent» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1604 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1240 («conditional_rule.sum-noetherian» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1605 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1249 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1606 : ¬(Finite (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1236 («conditional_rule.sum-finite» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1607 : ¬(Countable (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1234 («conditional_rule.sum-countable» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1608 : ¬(FirstCountableTopology (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1237 («conditional_rule.sum-first-countable» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1609 : ¬(SecondCountableTopology (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1242 («conditional_rule.sum-second-countable» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1610 : ¬(BaireSpace (sp34)) :=
  propLogic32 _ _ _ Shared02.fact1228 («conditional_rule.sum-baire» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1611 : T0Space (sp34) :=
  propLogic60 _ _ _ Shared02.fact1245 Shared02.fact1963 («conditional_rule.sum-t0» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1612 : TopologyByExample.TDSpace (sp36) :=
  propLogic60 _ _ _ Shared01.fact1740 Shared02.fact1974 («conditional_rule.sum-t-d» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1613 : T1Space (sp36) :=
  propLogic60 _ _ _ Shared01.fact1744 Shared02.fact1956 («conditional_rule.sum-t1» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1614 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1728 («conditional_rule.sum-kc-space» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1615 : ¬(T2Space (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1746 («conditional_rule.sum-t2» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1616 : TopologyByExample.DSpace (sp36) :=
  propLogic60 _ _ _ Shared01.fact1721 Shared02.fact1971 («conditional_rule.sum-d-space» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1617 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic60 _ _ _ Shared01.fact1750 Shared02.fact1967 («conditional_rule.sum-well-filtered» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1618 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic34 _ _ _ Shared02.fact1973 («conditional_rule.sum-sober» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1619 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1690 («conditional_rule.sum-alexandrov» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1620 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1736 («conditional_rule.sum-scott» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1621 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1696 («conditional_rule.sum-b-space» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1622 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1704 («conditional_rule.sum-c-space» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1623 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1714 («conditional_rule.sum-core-compact» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1624 : CompactSpace (sp36) :=
  propLogic60 _ _ _ Shared01.fact1708 Shared02.fact1962 («conditional_rule.sum-compact» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1625 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1729 («conditional_rule.sum-locally-compact» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1626 : ¬(PrespectralSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1710 («conditional_rule.sum-compact-open-basis» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1627 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1706 («conditional_rule.sum-coherent» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1628 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1733 («conditional_rule.sum-noetherian» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1629 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1753 («conditional_rule.sum-zero-dimensional» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1630 : ¬(Finite (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1725 («conditional_rule.sum-finite» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1631 : Countable (sp36) :=
  propLogic60 _ _ _ Shared01.fact1716 Shared02.fact1954 («conditional_rule.sum-countable» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1632 : ¬(FirstCountableTopology (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1726 («conditional_rule.sum-first-countable» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1633 : ¬(SecondCountableTopology (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1738 («conditional_rule.sum-second-countable» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1634 : ¬(BaireSpace (sp36)) :=
  propLogic32 _ _ _ Shared01.fact1703 («conditional_rule.sum-baire» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1635 : T0Space (sp36) :=
  propLogic60 _ _ _ Shared01.fact1743 Shared02.fact1963 («conditional_rule.sum-t0» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1636 : TopologyByExample.TDSpace (sp45) :=
  propLogic61 _ _ _ Shared02.fact1974 Shared03.fact890 («conditional_rule.sum-t-d» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1637 : T1Space (sp45) :=
  propLogic61 _ _ _ Shared02.fact1956 Shared03.fact881 («conditional_rule.sum-t1» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1638 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact884 («conditional_rule.sum-kc-space» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1639 : ¬(T2Space (sp45)) :=
  propLogic18 _ _ _ Shared03.fact892 («conditional_rule.sum-t2» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1640 : TopologyByExample.DSpace (sp45) :=
  propLogic61 _ _ _ Shared02.fact1971 Shared03.fact882 («conditional_rule.sum-d-space» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1641 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic61 _ _ _ Shared02.fact1967 Shared03.fact893 («conditional_rule.sum-well-filtered» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1642 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic24 _ _ _ Shared02.fact1973 («conditional_rule.sum-sober» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1643 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic18 _ _ _ Shared03.fact870 («conditional_rule.sum-alexandrov» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1644 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact887 («conditional_rule.sum-scott» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1645 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact873 («conditional_rule.sum-b-space» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1646 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact872 («conditional_rule.sum-c-space» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1647 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact879 («conditional_rule.sum-core-compact» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1648 : CompactSpace (sp45) :=
  propLogic61 _ _ _ Shared02.fact1962 Shared03.fact876 («conditional_rule.sum-compact» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1649 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact871 («conditional_rule.sum-locally-compact» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1650 : ¬(PrespectralSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact877 («conditional_rule.sum-compact-open-basis» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1651 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic61 _ _ _ Shared02.fact1961 Shared03.fact875 («conditional_rule.sum-coherent» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1652 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact885 («conditional_rule.sum-noetherian» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1653 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic18 _ _ _ Shared03.fact894 («conditional_rule.sum-zero-dimensional» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1654 : ¬(Finite (sp45)) :=
  propLogic18 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1655 : Countable (sp45) :=
  propLogic61 _ _ _ Shared02.fact1954 Shared03.fact880 («conditional_rule.sum-countable» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1656 : ¬(FirstCountableTopology (sp45)) :=
  propLogic18 _ _ _ Shared03.fact869 («conditional_rule.sum-first-countable» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1657 : ¬(SecondCountableTopology (sp45)) :=
  propLogic18 _ _ _ Shared03.fact888 («conditional_rule.sum-second-countable» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1658 : ¬(BaireSpace (sp45)) :=
  propLogic24 _ _ _ Shared02.fact1959 («conditional_rule.sum-baire» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1659 : T0Space (sp45) :=
  propLogic61 _ _ _ Shared02.fact1963 Shared03.fact891 («conditional_rule.sum-t0» (X := (sp78)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact1660 : TopologyByExample.TDSpace (sp75) :=
  propLogic60 _ _ _ Shared03.fact86 Shared01.fact1911 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1661 : T1Space (sp75) :=
  propLogic60 _ _ _ Shared03.fact45 Shared01.fact1905 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1662 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact83 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1663 : ¬(T2Space (sp75)) :=
  propLogic32 _ _ _ Shared03.fact91 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1664 : TopologyByExample.DSpace (sp75) :=
  propLogic60 _ _ _ Shared03.fact50 Shared01.fact1906 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1665 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact92 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1666 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact53 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1667 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic32 _ _ _ Shared03.fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1668 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact87 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1669 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact55 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1670 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact54 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1671 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
private theorem fact1672 : LocallyCompactSpace unitInterval :=
  propLogic31 _ _ _ fact1671 Shared01.fact1900 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
private theorem fact1673 : TopologyByExample.CoreCompactSpace unitInterval :=
  propLogic12 _ _ fact1672 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (unitInterval)))
private theorem fact1674 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic60 _ _ _ Shared03.fact75 fact1673 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1675 : CompactSpace (sp75) :=
  propLogic60 _ _ _ Shared03.fact63 Shared01.fact1900 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1676 : LocallyCompactSpace (sp75) :=
  propLogic60 _ _ _ Shared03.fact84 fact1672 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1677 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
private theorem fact1678 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic0 _ _ fact1677 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
private theorem fact1679 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic0 _ _ fact1678 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
private theorem fact1680 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic48 _ _ _ Shared01.fact1912 fact1679 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
private theorem fact1681 : ¬(PrespectralSpace unitInterval) :=
  propLogic51 _ _ _ Shared01.fact1909 fact1680 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (unitInterval)))
private theorem fact1682 : ¬(PrespectralSpace (sp75)) :=
  propLogic34 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1683 : ¬(TopologyByExample.CoherentSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact85 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1685 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic32 _ _ _ Shared03.fact93 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1686 : ¬(Finite (sp75)) :=
  propLogic32 _ _ _ Shared03.fact80 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1687 : ¬(Countable (sp75)) :=
  propLogic34 _ _ _ Shared01.fact1902 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1688 : FirstCountableTopology (sp75) :=
  propLogic60 _ _ _ Shared03.fact81 Shared01.fact1908 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1689 : SecondCountableTopology (sp75) :=
  propLogic60 _ _ _ Shared03.fact88 Shared01.fact1910 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1690 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ Shared01.fact1900 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
private theorem fact1691 : RegularSpace unitInterval :=
  propLogic2 _ _ Shared01.fact1903 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
private theorem fact1692 : BaireSpace unitInterval :=
  propLogic3 _ _ _ fact1690 fact1691 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (unitInterval)))
private theorem fact1693 : BaireSpace (sp75) :=
  propLogic60 _ _ _ Shared03.fact56 fact1692 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1694 : T0Space (sp75) :=
  propLogic60 _ _ _ Shared03.fact90 Shared01.fact1912 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1695 : TopologyByExample.TDSpace (sp70) :=
  propLogic60 _ _ _ Shared01.fact55 Shared01.fact1911 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1696 : T1Space (sp70) :=
  propLogic60 _ _ _ Shared01.fact2 Shared01.fact1905 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1697 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact51 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1698 : ¬(T2Space (sp70)) :=
  propLogic32 _ _ _ Shared01.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1699 : TopologyByExample.DSpace (sp70) :=
  propLogic60 _ _ _ Shared01.fact8 Shared01.fact1906 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1700 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact66 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1701 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact12 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1702 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic32 _ _ _ Shared01.fact7 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1703 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact56 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1704 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact14 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1705 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1706 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic60 _ _ _ Shared01.fact35 fact1673 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1707 : CompactSpace (sp70) :=
  propLogic60 _ _ _ Shared01.fact20 Shared01.fact1900 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1708 : LocallyCompactSpace (sp70) :=
  propLogic60 _ _ _ Shared01.fact53 fact1672 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1709 : ¬(PrespectralSpace (sp70)) :=
  propLogic34 _ _ _ fact1681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1710 : ¬(TopologyByExample.CoherentSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact17 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1711 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact54 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1712 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic32 _ _ _ Shared01.fact67 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1713 : ¬(Finite (sp70)) :=
  propLogic32 _ _ _ Shared01.fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1714 : ¬(Countable (sp70)) :=
  propLogic32 _ _ _ Shared01.fact41 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1715 : FirstCountableTopology (sp70) :=
  propLogic60 _ _ _ Shared01.fact48 Shared01.fact1908 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1716 : ¬(SecondCountableTopology (sp70)) :=
  propLogic32 _ _ _ Shared01.fact58 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1717 : BaireSpace (sp70) :=
  propLogic60 _ _ _ Shared01.fact15 fact1692 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1718 : T0Space (sp70) :=
  propLogic60 _ _ _ Shared01.fact61 Shared01.fact1912 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) (Y := (unitInterval)))
private theorem fact1719 : TopologyByExample.TDSpace (sp4) :=
  propLogic60 _ _ _ fact1695 Shared03.fact658 («conditional_rule.sum-t-d» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1720 : T1Space (sp4) :=
  propLogic60 _ _ _ fact1696 Shared03.fact650 («conditional_rule.sum-t1» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1721 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1722 : ¬(T2Space (sp4)) :=
  propLogic34 _ _ _ Shared03.fact660 («conditional_rule.sum-t2» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1723 : TopologyByExample.DSpace (sp4) :=
  propLogic60 _ _ _ fact1699 Shared03.fact651 («conditional_rule.sum-d-space» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1724 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact661 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1725 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact657 («conditional_rule.sum-sober» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1726 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic34 _ _ _ Shared03.fact640 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1727 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact656 («conditional_rule.sum-scott» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1728 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact642 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1729 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact644 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1730 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic60 _ _ _ fact1706 Shared03.fact648 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1731 : CompactSpace (sp4) :=
  propLogic60 _ _ _ fact1707 Shared03.fact646 («conditional_rule.sum-compact» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1732 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact639 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1733 : ¬(PrespectralSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact641 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1734 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact645 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1735 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact655 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1736 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact662 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1737 : ¬(Finite (sp4)) :=
  propLogic34 _ _ _ Shared03.fact652 («conditional_rule.sum-finite» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1738 : ¬(Countable (sp4)) :=
  propLogic32 _ _ _ fact1714 («conditional_rule.sum-countable» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1739 : FirstCountableTopology (sp4) :=
  propLogic60 _ _ _ fact1715 Shared03.fact653 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1740 : ¬(SecondCountableTopology (sp4)) :=
  propLogic32 _ _ _ fact1716 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1741 : BaireSpace (sp4) :=
  propLogic60 _ _ _ fact1717 Shared03.fact643 («conditional_rule.sum-baire» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1742 : T0Space (sp4) :=
  propLogic60 _ _ _ fact1718 Shared03.fact659 («conditional_rule.sum-t0» (X := (sp70)) (Y := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))
private theorem fact1743 : TopologyByExample.TDSpace TopologyByExample.UltrafilterCofinite :=
  propLogic12 _ _ Shared00.fact1988 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1744 : ¬(AlexandrovDiscrete TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ Shared00.fact1985 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1745 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.UltrafilterCofinite) :=
  propLogic29 _ _ _ fact1743 fact1744 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1746 : ¬(TopologyByExample.CSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ Shared00.fact1985 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1747 : ¬(TopologyByExample.BSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1746 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1748 : ¬(TotallySeparatedSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic0 _ _ Shared00.fact1994 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1749 : ¬(ZeroDimensionalSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic48 _ _ _ Shared00.fact1998 fact1748 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1750 : ¬(SecondCountableTopology TopologyByExample.UltrafilterCofinite) :=
  propLogic0 _ _ Shared00.fact1995 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterCofinite)))
private theorem fact1751 : T1Space (sp11) :=
  propLogic23 _ _ fact1589 («conditional_rule.alexandroff-duplicate-t1» (X := (sp34)))
private theorem fact1752 : TopologyByExample.TDSpace (sp11) :=
  propLogic12 _ _ fact1751 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1753 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic20 _ _ fact1590 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp34)))
private theorem fact1754 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ fact1591 («conditional_rule.alexandroff-duplicate-t2» (X := (sp34)))
private theorem fact1755 : TopologyByExample.DSpace (sp11) :=
  propLogic12 _ _ fact1751 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp11)))
private theorem fact1756 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic23 _ _ fact1593 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp34)))
private theorem fact1757 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic19 _ _ fact1594 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp34)))
private theorem fact1758 : ¬(FirstCountableTopology (sp11)) :=
  propLogic144 _ _ _ fact1608 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp34)))
private theorem fact1759 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic1 _ _ fact1758 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp11)))
private theorem fact1760 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic29 _ _ _ fact1752 fact1759 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp11)))
private theorem fact1761 : ¬(PrespectralSpace (sp11)) :=
  propLogic20 _ _ fact1602 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp34)))
private theorem fact1762 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic1 _ _ fact1761 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp11)))
private theorem fact1763 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic20 _ _ fact1601 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp34)))
private theorem fact1764 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic1 _ _ fact1763 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp11)))
private theorem fact1765 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic20 _ _ fact1599 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp34)))
private theorem fact1766 : CompactSpace (sp11) :=
  propLogic23 _ _ fact1600 («conditional_rule.alexandroff-duplicate-compact» (X := (sp34)))
private theorem fact1767 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic19 _ _ fact1603 («conditional_rule.alexandroff-duplicate-coherent» (X := (sp34)))
private theorem fact1768 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic0 _ _ fact1767 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp11)))
private theorem fact1769 : LindelofSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ Shared03.fact1105 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1770 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ Shared03.fact1367 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1771 : ¬(CompletelyRegularSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic114 _ _ _ _ Shared03.fact1041 fact1769 fact1770 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1772 : Nonempty (OnePoint ℚ) := by
  have h3559 : Nonempty (OnePoint ℚ) := inferInstance
  exact h3559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1773 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h3561 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h3561
private theorem fact1774 : ¬(CompletelyRegularSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h3560 : Nonempty (OnePoint ℚ) := condition1772
  have _h3562 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1773
  propLogic34 _ _ _ fact1771 («conditional_rule.product-completely-regular» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1775 : ¬(CompletelyRegularSpace (sp34)) :=
  propLogic32 _ _ _ fact1774 («conditional_rule.sum-completely-regular» (X := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := (sp78)))
private theorem fact1776 : ¬(CompletelyRegularSpace (sp11)) :=
  propLogic20 _ _ fact1775 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp34)))
private theorem fact1777 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic0 _ _ fact1776 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp11)))
private theorem fact1778 : ¬(Finite (sp11)) :=
  propLogic20 _ _ fact1606 («conditional_rule.alexandroff-duplicate-finite» (X := (sp34)))
private theorem fact1779 : ¬(Countable (sp11)) :=
  propLogic20 _ _ fact1607 («conditional_rule.alexandroff-duplicate-countable» (X := (sp34)))
private theorem fact1780 : ¬(SecondCountableTopology (sp11)) :=
  propLogic0 _ _ fact1758 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp11)))
private theorem fact1781 : BaireSpace (sp11) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp34)))
private theorem fact1782 : T0Space (sp11) :=
  propLogic23 _ _ fact1611 («conditional_rule.alexandroff-duplicate-t0» (X := (sp34)))
private theorem fact1783 : T1Space (sp12) :=
  propLogic23 _ _ fact1613 («conditional_rule.alexandroff-duplicate-t1» (X := (sp36)))
private theorem fact1784 : TopologyByExample.TDSpace (sp12) :=
  propLogic12 _ _ fact1783 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp12)))
private theorem fact1785 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic20 _ _ fact1614 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp36)))
private theorem fact1786 : ¬(T2Space (sp12)) :=
  propLogic20 _ _ fact1615 («conditional_rule.alexandroff-duplicate-t2» (X := (sp36)))
private theorem fact1787 : TopologyByExample.DSpace (sp12) :=
  propLogic12 _ _ fact1783 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1788 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic23 _ _ fact1617 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp36)))
private theorem fact1789 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic19 _ _ fact1618 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp36)))
private theorem fact1790 : ¬(FirstCountableTopology (sp12)) :=
  propLogic144 _ _ _ fact1632 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp36)))
private theorem fact1791 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic1 _ _ fact1790 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp12)))
private theorem fact1792 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic29 _ _ _ fact1784 fact1791 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp12)))
private theorem fact1793 : ¬(PrespectralSpace (sp12)) :=
  propLogic20 _ _ fact1626 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp36)))
private theorem fact1794 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic1 _ _ fact1793 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp12)))
private theorem fact1795 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic20 _ _ fact1625 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp36)))
private theorem fact1796 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic1 _ _ fact1795 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp12)))
private theorem fact1797 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic20 _ _ fact1623 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp36)))
private theorem fact1798 : CompactSpace (sp12) :=
  propLogic23 _ _ fact1624 («conditional_rule.alexandroff-duplicate-compact» (X := (sp36)))
private theorem fact1799 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic19 _ _ fact1627 («conditional_rule.alexandroff-duplicate-coherent» (X := (sp36)))
private theorem fact1800 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic0 _ _ fact1799 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp12)))
private theorem fact1801 : ¬(CompletelyRegularSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic32 _ _ _ Shared02.fact656 («conditional_rule.sum-completely-regular» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1802 : ¬(CompletelyRegularSpace (sp36)) :=
  propLogic32 _ _ _ fact1801 («conditional_rule.sum-completely-regular» (X := ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (sp78)))
private theorem fact1803 : ¬(CompletelyRegularSpace (sp12)) :=
  propLogic20 _ _ fact1802 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp36)))
private theorem fact1804 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic0 _ _ fact1803 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp12)))
private theorem fact1805 : ¬(Finite (sp12)) :=
  propLogic20 _ _ fact1630 («conditional_rule.alexandroff-duplicate-finite» (X := (sp36)))
private theorem fact1806 : Countable (sp12) :=
  propLogic23 _ _ fact1631 («conditional_rule.alexandroff-duplicate-countable» (X := (sp36)))
private theorem fact1807 : ¬(SecondCountableTopology (sp12)) :=
  propLogic0 _ _ fact1790 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp12)))
private theorem fact1808 : BaireSpace (sp12) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp36)))
private theorem fact1809 : T0Space (sp12) :=
  propLogic23 _ _ fact1635 («conditional_rule.alexandroff-duplicate-t0» (X := (sp36)))
private theorem fact1810 : T1Space (sp49) :=
  propLogic11 _ _ Shared02.fact1956 («conditional_rule.alexandroff-duplicate-t1» (X := (sp78)))
private theorem fact1811 : TopologyByExample.TDSpace (sp49) :=
  propLogic12 _ _ fact1810 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp49)))
private theorem fact1812 : TopologyByExample.KCSpace (sp49) :=
  propLogic11 _ _ Shared02.fact1960 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp78)))
private theorem fact1813 : ¬(T2Space (sp49)) :=
  propLogic6 _ _ Shared02.fact1975 («conditional_rule.alexandroff-duplicate-t2» (X := (sp78)))
private theorem fact1814 : TopologyByExample.DSpace (sp49) :=
  propLogic12 _ _ fact1810 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp49)))
private theorem fact1815 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic11 _ _ Shared02.fact1967 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp78)))
private theorem fact1816 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic7 _ _ Shared02.fact1973 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp78)))
private theorem fact1817 : ¬(FirstCountableTopology (sp49)) :=
  propLogic103 _ _ _ Shared02.fact1968 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp78)))
private theorem fact1818 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic1 _ _ fact1817 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp49)))
private theorem fact1819 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ fact1811 fact1818 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp49)))
private theorem fact1820 : ¬(PrespectralSpace (sp49)) :=
  propLogic6 _ _ fact1581 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp78)))
private theorem fact1821 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic1 _ _ fact1820 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp49)))
private theorem fact1822 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic6 _ _ Shared02.fact1969 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp78)))
private theorem fact1823 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic1 _ _ fact1822 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp49)))
private theorem fact1824 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic6 _ _ Shared02.fact1970 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp78)))
private theorem fact1825 : CompactSpace (sp49) :=
  propLogic11 _ _ Shared02.fact1962 («conditional_rule.alexandroff-duplicate-compact» (X := (sp78)))
private theorem fact1826 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic12 _ _ fact1812 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp49)))
private theorem fact1827 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic0 _ _ fact1820 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (sp49)))
private theorem fact1828 : ¬(CompletelyRegularSpace (sp49)) :=
  propLogic6 _ _ Shared02.fact1966 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp78)))
private theorem fact1829 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic0 _ _ fact1828 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp49)))
private theorem fact1830 : ¬(Finite (sp49)) :=
  propLogic6 _ _ fact1583 («conditional_rule.alexandroff-duplicate-finite» (X := (sp78)))
private theorem fact1831 : Countable (sp49) :=
  propLogic11 _ _ Shared02.fact1954 («conditional_rule.alexandroff-duplicate-countable» (X := (sp78)))
private theorem fact1832 : ¬(SecondCountableTopology (sp49)) :=
  propLogic0 _ _ fact1817 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp49)))
private theorem fact1833 : BaireSpace (sp49) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp78)))
private theorem fact1834 : T0Space (sp49) :=
  propLogic11 _ _ Shared02.fact1963 («conditional_rule.alexandroff-duplicate-t0» (X := (sp78)))
private theorem fact1835 : TopologyByExample.TDSpace (sp83) :=
  propLogic60 _ _ _ Shared00.fact517 Shared01.fact1911 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1836 : T1Space (sp83) :=
  propLogic60 _ _ _ Shared00.fact504 Shared01.fact1905 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1837 : ¬(TopologyByExample.KCSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1838 : ¬(T2Space (sp83)) :=
  propLogic32 _ _ _ Shared00.fact520 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1839 : TopologyByExample.DSpace (sp83) :=
  propLogic60 _ _ _ Shared00.fact505 Shared01.fact1906 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1840 : TopologyByExample.WellFilteredSpace unitInterval :=
  propLogic2 _ _ Shared01.fact1909 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (unitInterval)))
private theorem fact1841 : TopologyByExample.WellFilteredSpace (sp83) :=
  propLogic60 _ _ _ Shared00.fact522 fact1840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1842 : TopologyByExample.SoberSpace unitInterval :=
  propLogic12 _ _ Shared01.fact1904 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (unitInterval)))
private theorem fact1843 : TopologyByExample.SoberSpace (sp83) :=
  propLogic60 _ _ _ Shared00.fact516 fact1842 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1844 : ¬(AlexandrovDiscrete (sp83)) :=
  propLogic32 _ _ _ Shared00.fact481 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1845 : ¬(TopologyByExample.ScottTopologySpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact514 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1846 : ¬(TopologyByExample.BSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1847 : ¬(TopologyByExample.CSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1848 : ¬(TopologyByExample.CoreCompactSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact502 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1849 : CompactSpace (sp83) :=
  propLogic60 _ _ _ Shared00.fact499 Shared01.fact1900 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1850 : ¬(LocallyCompactSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1851 : ¬(PrespectralSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1852 : ¬(TopologyByExample.CoherentSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact498 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1853 : ¬(TopologicalSpace.NoetherianSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact513 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1854 : ¬(ZeroDimensionalSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact523 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1855 : ¬(Finite (sp83)) :=
  propLogic32 _ _ _ Shared00.fact508 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1856 : ¬(Countable (sp83)) :=
  propLogic34 _ _ _ Shared01.fact1902 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1857 : FirstCountableTopology (sp83) :=
  propLogic60 _ _ _ Shared00.fact509 Shared01.fact1908 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1858 : SecondCountableTopology (sp83) :=
  propLogic60 _ _ _ Shared00.fact515 Shared01.fact1910 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1859 : ¬(BaireSpace (sp83)) :=
  propLogic32 _ _ _ Shared00.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1860 : T0Space (sp83) :=
  propLogic60 _ _ _ Shared00.fact519 Shared01.fact1912 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (ℚ))) (Y := (unitInterval)))
private theorem fact1861 : TopologyByExample.TDSpace (sp63) :=
  propLogic60 _ _ _ Shared02.fact441 Shared01.fact1911 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1862 : T1Space (sp63) :=
  propLogic60 _ _ _ Shared02.fact432 Shared01.fact1905 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1863 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact436 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1864 : ¬(T2Space (sp63)) :=
  propLogic32 _ _ _ Shared02.fact443 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1865 : TopologyByExample.DSpace (sp63) :=
  propLogic60 _ _ _ Shared02.fact433 Shared01.fact1906 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1866 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic60 _ _ _ Shared02.fact445 fact1840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1867 : TopologyByExample.SoberSpace (sp63) :=
  propLogic60 _ _ _ Shared02.fact440 fact1842 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1868 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic32 _ _ _ Shared02.fact423 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1869 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact438 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1870 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact425 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1871 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact427 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1872 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact430 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1873 : CompactSpace (sp63) :=
  propLogic60 _ _ _ Shared02.fact429 Shared01.fact1900 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1874 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact422 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1875 : ¬(PrespectralSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1876 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact428 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1877 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact437 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1878 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact446 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1879 : ¬(Finite (sp63)) :=
  propLogic32 _ _ _ Shared02.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1880 : ¬(Countable (sp63)) :=
  propLogic34 _ _ _ Shared01.fact1902 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1881 : FirstCountableTopology (sp63) :=
  propLogic60 _ _ _ Shared02.fact435 Shared01.fact1908 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1882 : SecondCountableTopology (sp63) :=
  propLogic60 _ _ _ Shared02.fact439 Shared01.fact1910 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1883 : BaireSpace (sp63) :=
  propLogic60 _ _ _ Shared02.fact426 fact1692 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1884 : T0Space (sp63) :=
  propLogic60 _ _ _ Shared02.fact442 Shared01.fact1912 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) (Y := (unitInterval)))
private theorem fact1885 : TopologyByExample.TDSpace (sp8) :=
  propLogic60 _ _ _ Shared02.fact1503 fact1811 («conditional_rule.sum-t-d» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1886 : T1Space (sp8) :=
  propLogic60 _ _ _ Shared02.fact1508 fact1810 («conditional_rule.sum-t1» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1887 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact1500 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1888 : ¬(T2Space (sp8)) :=
  propLogic34 _ _ _ fact1813 («conditional_rule.sum-t2» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1889 : TopologyByExample.DSpace (sp8) :=
  propLogic60 _ _ _ Shared02.fact1498 fact1814 («conditional_rule.sum-d-space» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1890 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic60 _ _ _ Shared02.fact1511 fact1815 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1891 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic34 _ _ _ fact1816 («conditional_rule.sum-sober» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1892 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic34 _ _ _ fact1818 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1893 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic34 _ _ _ fact1819 («conditional_rule.sum-scott» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1894 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic34 _ _ _ fact1821 («conditional_rule.sum-b-space» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1895 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic34 _ _ _ fact1823 («conditional_rule.sum-c-space» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1896 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic34 _ _ _ fact1824 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1897 : ¬(CompactSpace (sp8)) :=
  propLogic32 _ _ _ Shared02.fact1488 («conditional_rule.sum-compact» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1898 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic34 _ _ _ fact1822 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1899 : ¬(PrespectralSpace (sp8)) :=
  propLogic34 _ _ _ fact1820 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1900 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic60 _ _ _ Shared02.fact1485 fact1826 («conditional_rule.sum-coherent» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1901 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic34 _ _ _ fact1827 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1902 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic34 _ _ _ fact1829 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1903 : ¬(Finite (sp8)) :=
  propLogic34 _ _ _ fact1830 («conditional_rule.sum-finite» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1904 : Countable (sp8) :=
  propLogic60 _ _ _ Shared02.fact1492 fact1831 («conditional_rule.sum-countable» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1905 : ¬(FirstCountableTopology (sp8)) :=
  propLogic34 _ _ _ fact1817 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1906 : ¬(SecondCountableTopology (sp8)) :=
  propLogic34 _ _ _ fact1832 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1907 : BaireSpace (sp8) :=
  propLogic60 _ _ _ Shared02.fact1478 fact1833 («conditional_rule.sum-baire» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1908 : T0Space (sp8) :=
  propLogic60 _ _ _ Shared02.fact1507 fact1834 («conditional_rule.sum-t0» (X := ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1909 : TopologyByExample.TDSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact1883 fact1811 («conditional_rule.sum-t-d» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1910 : T1Space (sp10) :=
  propLogic60 _ _ _ Shared00.fact1891 fact1810 («conditional_rule.sum-t1» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1911 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic32 _ _ _ Shared00.fact1879 («conditional_rule.sum-kc-space» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1912 : ¬(T2Space (sp10)) :=
  propLogic34 _ _ _ fact1813 («conditional_rule.sum-t2» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1913 : TopologyByExample.DSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact1877 fact1814 («conditional_rule.sum-d-space» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1914 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact1894 fact1815 («conditional_rule.sum-well-filtered» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1915 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic34 _ _ _ fact1816 («conditional_rule.sum-sober» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1916 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic34 _ _ _ fact1818 («conditional_rule.sum-alexandrov» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1917 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic34 _ _ _ fact1819 («conditional_rule.sum-scott» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1918 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic34 _ _ _ fact1821 («conditional_rule.sum-b-space» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1919 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic34 _ _ _ fact1823 («conditional_rule.sum-c-space» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1920 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic34 _ _ _ fact1824 («conditional_rule.sum-core-compact» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1921 : CompactSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact1864 fact1825 («conditional_rule.sum-compact» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1922 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic34 _ _ _ fact1822 («conditional_rule.sum-locally-compact» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1923 : ¬(PrespectralSpace (sp10)) :=
  propLogic34 _ _ _ fact1820 («conditional_rule.sum-compact-open-basis» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1924 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact1861 fact1826 («conditional_rule.sum-coherent» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1925 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic34 _ _ _ fact1827 («conditional_rule.sum-noetherian» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1926 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic34 _ _ _ fact1829 («conditional_rule.sum-zero-dimensional» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1927 : ¬(Finite (sp10)) :=
  propLogic34 _ _ _ fact1830 («conditional_rule.sum-finite» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1928 : ¬(Countable (sp10)) :=
  propLogic32 _ _ _ Shared00.fact1870 («conditional_rule.sum-countable» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1929 : ¬(FirstCountableTopology (sp10)) :=
  propLogic34 _ _ _ fact1817 («conditional_rule.sum-first-countable» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1930 : ¬(SecondCountableTopology (sp10)) :=
  propLogic34 _ _ _ fact1832 («conditional_rule.sum-second-countable» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1931 : BaireSpace (sp10) :=
  propLogic60 _ _ _ Shared00.fact1855 fact1833 («conditional_rule.sum-baire» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1932 : T0Space (sp10) :=
  propLogic60 _ _ _ Shared00.fact1889 fact1834 («conditional_rule.sum-t0» (X := ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) (Y := (sp49)))
private theorem fact1933 : TopologyByExample.TDSpace (sp18) :=
  propLogic60 _ _ _ Shared03.fact890 fact1811 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1934 : T1Space (sp18) :=
  propLogic60 _ _ _ Shared03.fact881 fact1810 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1935 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic32 _ _ _ Shared03.fact884 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1936 : ¬(T2Space (sp18)) :=
  propLogic34 _ _ _ fact1813 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1937 : TopologyByExample.DSpace (sp18) :=
  propLogic60 _ _ _ Shared03.fact882 fact1814 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1938 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic60 _ _ _ Shared03.fact893 fact1815 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1939 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic34 _ _ _ fact1816 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1940 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic34 _ _ _ fact1818 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1941 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic34 _ _ _ fact1819 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1942 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic34 _ _ _ fact1821 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1943 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic34 _ _ _ fact1823 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1944 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic34 _ _ _ fact1824 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1945 : CompactSpace (sp18) :=
  propLogic60 _ _ _ Shared03.fact876 fact1825 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1946 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic34 _ _ _ fact1822 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1947 : ¬(PrespectralSpace (sp18)) :=
  propLogic34 _ _ _ fact1820 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1948 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic60 _ _ _ Shared03.fact875 fact1826 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1949 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic34 _ _ _ fact1827 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1950 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic34 _ _ _ fact1829 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1951 : ¬(Finite (sp18)) :=
  propLogic34 _ _ _ fact1830 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1952 : Countable (sp18) :=
  propLogic60 _ _ _ Shared03.fact880 fact1831 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1953 : ¬(FirstCountableTopology (sp18)) :=
  propLogic34 _ _ _ fact1817 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1954 : ¬(SecondCountableTopology (sp18)) :=
  propLogic34 _ _ _ fact1832 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1955 : BaireSpace (sp18) :=
  propLogic60 _ _ _ Shared03.fact874 fact1833 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
private theorem fact1956 : T0Space (sp18) :=
  propLogic60 _ _ _ Shared03.fact891 fact1834 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp49)))
-- 00000000100101000000000: sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact0, fact1, fact2, fact3, Shared01.fact902, fact4, fact5, fact6, Shared01.fact915, fact7, fact10, Shared01.fact899, Shared00.fact1752, fact12, fact13, fact15, fact16, fact17, fact18, fact19, Shared01.fact906, Shared01.fact919, fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (10496 : Nat).testBit i.val) :=
  Core.mk_realises 10496 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false Shared01.fact902) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_true Shared01.fact915) (dec_false fact7) (dec_false fact10) (dec_true Shared01.fact899) (dec_false Shared00.fact1752) (dec_true fact12) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false Shared01.fact906) (dec_false Shared01.fact919) (dec_false fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, Shared01.fact926, realises32⟩
-- 00000000100111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) := ⟨fact21, fact24, fact25, fact26, Shared01.fact903, fact27, fact28, fact29, Shared01.fact916, fact30, fact31, Shared01.fact900, Shared01.fact887, fact32, fact33, fact34, fact35, fact36, fact37, fact38, Shared01.fact907, Shared01.fact920, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) = (fun i ↦ (14592 : Nat).testBit i.val) :=
  Core.mk_realises 14592 (dec_false fact21) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false Shared01.fact903) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true Shared01.fact916) (dec_false fact30) (dec_false fact31) (dec_true Shared01.fact900) (dec_true Shared01.fact887) (dec_true fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false Shared01.fact907) (dec_false Shared01.fact920) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))), inferInstance, Shared01.fact927, realises40⟩
-- 00000000100101100000000: sum(nat-upper-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact51, fact53, fact56, fact58, fact60, fact62, fact64, fact66, fact68, fact70, fact71, fact72, fact74, fact76, fact78, fact79⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (26880 : Nat).testBit i.val) :=
  Core.mk_realises 26880 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact51) (dec_true fact53) (dec_false fact56) (dec_false fact58) (dec_true fact60) (dec_false fact62) (dec_true fact64) (dec_true fact66) (dec_false fact68) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact79)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact81, realises48⟩
-- 00000000100111100000000: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact83, fact84, fact85, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact109, fact110, fact111, fact112, fact115, fact117, fact119, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (30976 : Nat).testBit i.val) :=
  Core.mk_realises 30976 (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_true fact96) (dec_false fact98) (dec_false fact100) (dec_true fact102) (dec_true fact104) (dec_true fact106) (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact123, realises56⟩
-- 00000000100101010000000: sum(real-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (43264 : Nat).testBit i.val) :=
  Core.mk_realises 43264 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_true fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact148, realises95⟩
-- 00000000100111010000000: open-extension(sum(real-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact149, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (47360 : Nat).testBit i.val) :=
  Core.mk_realises 47360 (dec_false fact149) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact173, realises103⟩
-- 00000000100101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact174, fact176, fact178, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact193, fact194, fact196, fact197, fact198, fact199, fact200, fact201⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (59648 : Nat).testBit i.val) :=
  Core.mk_realises 59648 (dec_false fact174) (dec_false fact176) (dec_false fact178) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_true fact190) (dec_true fact191) (dec_true fact193) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59648 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact202, realises111⟩
-- 00000000100111110000000: sum(either-or, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (63744 : Nat).testBit i.val) :=
  Core.mk_realises 63744 (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_true fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63744 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact226, realises119⟩
-- 00000000100111111000000: sum(nat-upper-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact82, fact175, fact177, fact179, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact192, fact227, fact195, fact228, fact114, fact116, fact118, fact120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (129280 : Nat).testBit i.val) :=
  Core.mk_realises 129280 (dec_false fact82) (dec_false fact175) (dec_false fact177) (dec_false fact179) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_true fact95) (dec_false fact97) (dec_false fact99) (dec_true fact101) (dec_true fact103) (dec_true fact105) (dec_true fact107) (dec_true fact192) (dec_true fact227) (dec_false fact195) (dec_false fact228) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact122, realises127⟩
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact252, realises135⟩
-- 10000000000000000001110: sum(rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness421 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises421 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  Core.mk_realises 3670017 (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact276, realises421⟩
-- 11001000000000000001110: sum(cofinite-naturals, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness424 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact291, fact293, fact295, fact297, fact298, fact300, fact301, fact302, fact303, fact305, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises424 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  Core.mk_realises 3670035 (dec_true fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_true fact305) (dec_true fact307) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact309, realises424⟩
-- 11001110000000000001110: product(two-limit-sequence, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness427 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) := ⟨Shared02.fact1301, Shared02.fact1304, Shared02.fact1296, Shared02.fact1306, Shared02.fact1294, Shared02.fact1309, Shared02.fact1298, fact310, fact311, fact312, fact313, fact290, fact292, fact294, fact296, Shared02.fact1286, fact299, Shared02.fact1312, fact314, Shared02.fact1290, fact304, fact306, Shared02.fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises427 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (ℚ)) = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  Core.mk_realises 3670131 (dec_true Shared02.fact1301) (dec_true Shared02.fact1304) (dec_false Shared02.fact1296) (dec_false Shared02.fact1306) (dec_true Shared02.fact1294) (dec_true Shared02.fact1309) (dec_true Shared02.fact1298) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false Shared02.fact1286) (dec_false fact299) (dec_false Shared02.fact1312) (dec_false fact314) (dec_true Shared02.fact1290) (dec_true fact304) (dec_true fact306) (dec_false Shared02.fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow427 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (ℚ)), inferInstance, Shared02.fact1303, realises427⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_true fact327) (dec_true fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_true fact335) (dec_true fact336) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact338, realises444⟩
-- 10000000000111100001110: product(two-limit-sequence, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness445 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact254, Shared03.fact1405, Shared03.fact1404, Shared03.fact1407, Shared03.fact225, Shared03.fact262, Shared03.fact250, Shared03.fact192, Shared03.fact242, Shared03.fact197, Shared03.fact200, Shared03.fact216, Shared03.fact208, Shared03.fact236, Shared03.fact1402, Shared03.fact203, Shared03.fact239, Shared03.fact1410, Shared03.fact228, Shared03.fact222, Shared03.fact232, Shared03.fact245, Shared03.fact1401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises445 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  Core.mk_realises 3700737 (dec_true Shared03.fact254) (dec_false Shared03.fact1405) (dec_false Shared03.fact1404) (dec_false Shared03.fact1407) (dec_false Shared03.fact225) (dec_false Shared03.fact262) (dec_false Shared03.fact250) (dec_false Shared03.fact192) (dec_false Shared03.fact242) (dec_false Shared03.fact197) (dec_false Shared03.fact200) (dec_true Shared03.fact216) (dec_true Shared03.fact208) (dec_true Shared03.fact236) (dec_true Shared03.fact1402) (dec_false Shared03.fact203) (dec_false Shared03.fact239) (dec_false Shared03.fact1410) (dec_false Shared03.fact228) (dec_true Shared03.fact222) (dec_true Shared03.fact232) (dec_true Shared03.fact245) (dec_false Shared03.fact1401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow445 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact257, realises445⟩
-- 00000000100101000000001: sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness534 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact340, fact341, fact342, fact343, Shared02.fact1798, fact344, fact345, fact347, Shared02.fact1807, fact349, fact351, Shared02.fact1796, Shared02.fact1787, fact353, fact355, fact357, fact358, fact359, fact360, fact361, Shared02.fact1801, Shared02.fact1809, Shared02.fact1785⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises534 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  Core.mk_realises 4204800 (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false Shared02.fact1798) (dec_false fact344) (dec_false fact345) (dec_false fact347) (dec_true Shared02.fact1807) (dec_false fact349) (dec_false fact351) (dec_true Shared02.fact1796) (dec_false Shared02.fact1787) (dec_true fact353) (dec_false fact355) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false Shared02.fact1801) (dec_false Shared02.fact1809) (dec_true Shared02.fact1785)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow534 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared02.fact1815, realises534⟩
-- 00001110100101000000001: sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness535 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact362, fact367, fact370, fact373, fact377, fact382, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact398, fact399, fact400, fact401, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises535 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  Core.mk_realises 4204912 (dec_false fact362) (dec_false fact367) (dec_false fact370) (dec_false fact373) (dec_true fact377) (dec_true fact382) (dec_true fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow535 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact404, realises535⟩
-- 00000000100111000000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness547 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact405, fact406, fact407, fact408, Shared03.fact1643, fact409, fact410, fact411, Shared03.fact1649, fact412, fact413, Shared03.fact1642, Shared03.fact1633, fact414, fact415, fact416, fact418, fact419, fact420, fact423, Shared03.fact1646, Shared03.fact1652, Shared03.fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises547 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  Core.mk_realises 4208896 (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false Shared03.fact1643) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true Shared03.fact1649) (dec_false fact412) (dec_false fact413) (dec_true Shared03.fact1642) (dec_true Shared03.fact1633) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact423) (dec_false Shared03.fact1646) (dec_false Shared03.fact1652) (dec_true Shared03.fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow547 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared03.fact1655, realises547⟩
-- 00001110100111000000001: sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness548 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact339, fact366, fact369, fact372, fact376, fact381, fact384, fact346, Shared03.fact1648, fact348, fact350, Shared03.fact1641, Shared03.fact1632, fact352, fact354, fact356, fact417, fact397, fact425, fact422, Shared03.fact1645, Shared03.fact1651, Shared03.fact1628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises548 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  Core.mk_realises 4209008 (dec_false fact339) (dec_false fact366) (dec_false fact369) (dec_false fact372) (dec_true fact376) (dec_true fact381) (dec_true fact384) (dec_false fact346) (dec_true Shared03.fact1648) (dec_false fact348) (dec_false fact350) (dec_true Shared03.fact1641) (dec_true Shared03.fact1632) (dec_true fact352) (dec_false fact354) (dec_false fact356) (dec_false fact417) (dec_false fact397) (dec_false fact425) (dec_false fact422) (dec_false Shared03.fact1645) (dec_false Shared03.fact1651) (dec_true Shared03.fact1628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow548 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared03.fact1654, realises548⟩
-- 00000000100101100000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness560 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises560 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  Core.mk_realises 4221184 (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow560 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact450, realises560⟩
-- 00001110100101100000001: sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness561 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact41, fact451, fact452, fact453, fact454, fact455, fact456, fact50, fact52, fact55, fact57, fact59, fact61, fact63, fact65, fact67, fact69, fact457, fact458, fact73, fact75, fact77, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises561 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  Core.mk_realises 4221296 (dec_false fact41) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_false fact50) (dec_true fact52) (dec_false fact55) (dec_false fact57) (dec_true fact59) (dec_false fact61) (dec_true fact63) (dec_true fact65) (dec_false fact67) (dec_false fact69) (dec_false fact457) (dec_false fact458) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_true fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow561 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact80, realises561⟩
-- 00000000100111100000001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness573 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact460, fact461, fact462, fact463, fact465, fact467, fact469, fact471, fact473, fact475, fact477, fact479, fact481, fact483, fact485, fact486, fact487, fact488, fact489, fact491, fact493, fact495, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises573 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  Core.mk_realises 4225280 (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact465) (dec_false fact467) (dec_false fact469) (dec_false fact471) (dec_true fact473) (dec_false fact475) (dec_false fact477) (dec_true fact479) (dec_true fact481) (dec_true fact483) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_true fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow573 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact499, realises573⟩
-- 00001110100111100000001: sum(poset-two-zeros, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness574 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, Shared01.fact914, fact508, fact9, Shared01.fact898, fact509, fact11, fact510, fact14, fact511, fact512, fact513, fact514, Shared01.fact905, Shared01.fact918, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises574 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  Core.mk_realises 4225392 (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_true fact505) (dec_true fact506) (dec_false fact507) (dec_true Shared01.fact914) (dec_false fact508) (dec_false fact9) (dec_true Shared01.fact898) (dec_true fact509) (dec_true fact11) (dec_true fact510) (dec_false fact14) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false Shared01.fact905) (dec_false Shared01.fact918) (dec_true fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow574 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, Shared01.fact925, realises574⟩
-- 00000000100101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness617 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises617 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  Core.mk_realises 4237568 (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow617 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact540, realises617⟩
-- 00001110100101010000001: sum(discrete-reals, sum(unit-interval-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness618 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact542, fact545, fact549, fact552, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact569, fact571, fact573, fact575, fact576, fact580, fact581, fact582, fact584, fact585, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises618 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  Core.mk_realises 4237680 (dec_false fact542) (dec_false fact545) (dec_false fact549) (dec_false fact552) (dec_true fact554) (dec_true fact556) (dec_true fact558) (dec_false fact560) (dec_true fact562) (dec_false fact564) (dec_false fact566) (dec_true fact568) (dec_false fact569) (dec_true fact571) (dec_false fact573) (dec_true fact575) (dec_false fact576) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact584) (dec_false fact585) (dec_true fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow618 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact589, realises618⟩
-- 00000000100111010000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness630 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact590, fact592, fact594, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact611, fact613, fact614, fact615, fact616, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises630 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  Core.mk_realises 4241664 (dec_false fact590) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_true fact605) (dec_true fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow630 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact618, realises630⟩
-- 00001110100111010000001: sum(unit-interval-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness631 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact541, fact544, fact548, fact551, fact553, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact619, fact570, fact572, fact574, fact620, fact579, fact621, fact622, fact583, fact623, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises631 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  Core.mk_realises 4241776 (dec_false fact541) (dec_false fact544) (dec_false fact548) (dec_false fact551) (dec_true fact553) (dec_true fact555) (dec_true fact557) (dec_false fact559) (dec_true fact561) (dec_false fact563) (dec_false fact565) (dec_true fact567) (dec_true fact619) (dec_true fact570) (dec_false fact572) (dec_true fact574) (dec_false fact620) (dec_false fact579) (dec_false fact621) (dec_false fact622) (dec_false fact583) (dec_false fact623) (dec_true fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow631 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact588, realises631⟩
-- 00000000100101110000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness642 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises642 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  Core.mk_realises 4253952 (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow642 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact647, realises642⟩
-- 00001110100101110000001: sum(discrete-reals, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness643 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises643 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  Core.mk_realises 4254064 (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow643 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact671, realises643⟩
-- 00000000100111110000001: sum(either-or, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness654 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises654 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  Core.mk_realises 4258048 (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow654 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact695, realises654⟩
-- 00001110100111110000001: sum(either-or, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness655 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises655 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  Core.mk_realises 4258160 (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow655 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact719, realises655⟩
-- 00000000100111111000001: sum(nat-two-tops-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness665 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact459, fact591, fact593, fact595, fact464, fact466, fact468, fact470, fact472, fact474, fact476, fact478, fact480, fact482, fact484, fact531, fact720, fact610, fact612, fact490, fact492, fact494, fact496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises665 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  Core.mk_realises 4323584 (dec_false fact459) (dec_false fact591) (dec_false fact593) (dec_false fact595) (dec_false fact464) (dec_false fact466) (dec_false fact468) (dec_false fact470) (dec_true fact472) (dec_false fact474) (dec_false fact476) (dec_true fact478) (dec_true fact480) (dec_true fact482) (dec_true fact484) (dec_true fact531) (dec_true fact720) (dec_false fact610) (dec_false fact612) (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_true fact496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow665 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact498, realises665⟩
-- 00001110100111111000001: two-omega-one-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness666 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace) := ⟨fact40, fact543, fact547, fact550, fact374, fact379, fact378, fact49, Shared03.fact1647, fact54, fact8, Shared03.fact1638, Shared03.fact1631, Shared03.fact1637, Shared03.fact1636, fact139, Shared03.fact1630, fact578, fact546, fact113, Shared03.fact1644, Shared03.fact1650, Shared03.fact1627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises666 : Core.studyRow (TopologyByExample.TwoOmegaOneTopScottSpace) = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  Core.mk_realises 4323696 (dec_false fact40) (dec_false fact543) (dec_false fact547) (dec_false fact550) (dec_true fact374) (dec_true fact379) (dec_true fact378) (dec_false fact49) (dec_true Shared03.fact1647) (dec_false fact54) (dec_false fact8) (dec_true Shared03.fact1638) (dec_true Shared03.fact1631) (dec_true Shared03.fact1637) (dec_true Shared03.fact1636) (dec_true fact139) (dec_true Shared03.fact1630) (dec_false fact578) (dec_false fact546) (dec_false fact113) (dec_false Shared03.fact1644) (dec_false Shared03.fact1650) (dec_true Shared03.fact1627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow666 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoOmegaOneTopScottSpace), inferInstance, Shared03.fact1653, realises666⟩
-- 00000000100101000000101: sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness763 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact721, fact722, fact723, fact724, Shared00.fact1820, Shared00.fact1839, Shared00.fact1833, fact725, Shared00.fact1829, fact726, fact727, fact729, fact730, fact732, fact734, Shared00.fact1818, fact735, fact736, fact737, fact738, Shared00.fact1825, Shared00.fact1831, Shared00.fact1815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises763 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  Core.mk_realises 5253376 (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false Shared00.fact1820) (dec_false Shared00.fact1839) (dec_false Shared00.fact1833) (dec_false fact725) (dec_true Shared00.fact1829) (dec_false fact726) (dec_false fact727) (dec_true fact729) (dec_false fact730) (dec_true fact732) (dec_false fact734) (dec_false Shared00.fact1818) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true Shared00.fact1825) (dec_false Shared00.fact1831) (dec_true Shared00.fact1815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow763 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared00.fact1837, realises763⟩
-- 00001110100101000000101: sum(discrete-reals, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness764 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact740, fact742, fact744, fact746, fact748, fact750, fact752, fact754, fact756, fact758, fact760, fact762, fact763, fact765, fact767, fact769, fact770, fact772, fact773, fact774, fact776, fact777, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises764 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  Core.mk_realises 5253488 (dec_false fact740) (dec_false fact742) (dec_false fact744) (dec_false fact746) (dec_true fact748) (dec_true fact750) (dec_true fact752) (dec_false fact754) (dec_true fact756) (dec_false fact758) (dec_false fact760) (dec_true fact762) (dec_false fact763) (dec_true fact765) (dec_false fact767) (dec_false fact769) (dec_false fact770) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact776) (dec_false fact777) (dec_true fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow764 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact781, realises764⟩
-- 00000000101101000000101: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness766 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact783, fact785, fact787, fact789, fact790, fact791, fact792, fact794, fact795, fact797, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact807, fact808, fact809, fact810, fact811, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises766 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  Core.mk_realises 5254400 (dec_false fact783) (dec_false fact785) (dec_false fact787) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact794) (dec_true fact795) (dec_false fact797) (dec_true fact799) (dec_true fact800) (dec_false fact801) (dec_true fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_true fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow766 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact813, realises766⟩
-- 00001110101101000000101: sum(discrete-reals, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness767 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises767 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  Core.mk_realises 5254512 (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_true fact836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow767 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact837, realises767⟩
-- 00001110100111000000101: sum(either-or, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness776 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises776 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  Core.mk_realises 5257584 (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_true fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_true fact861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow776 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact862, realises776⟩
-- 00000000001111000000101: sum(unit-interval-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness777 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises777 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  Core.mk_realises 5258240 (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_true fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow777 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact886, realises777⟩
-- 00001110101111000000101: sum(either-or, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness779 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises779 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  Core.mk_realises 5258608 (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_true fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow779 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact910, realises779⟩
-- 00000000100101010000101: sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness832 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact911, fact912, fact913, fact914, Shared01.fact1812, Shared01.fact1820, Shared01.fact1817, fact915, Shared01.fact1814, fact916, fact917, fact918, fact919, fact920, fact921, Shared01.fact1810, fact922, fact923, fact924, fact925, Shared01.fact1813, Shared01.fact1815, Shared01.fact1809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises832 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  Core.mk_realises 5286144 (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false Shared01.fact1812) (dec_false Shared01.fact1820) (dec_false Shared01.fact1817) (dec_false fact915) (dec_true Shared01.fact1814) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_true fact920) (dec_false fact921) (dec_true Shared01.fact1810) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true Shared01.fact1813) (dec_false Shared01.fact1815) (dec_true Shared01.fact1809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow832 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared01.fact1818, realises832⟩
-- 00001110100101010000101: sum(discrete-reals, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness833 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact927, fact929, fact931, fact933, fact935, fact937, fact939, fact941, fact943, fact945, fact947, fact949, fact950, fact952, fact954, fact956, fact957, fact959, fact960, fact961, fact963, fact964, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises833 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  Core.mk_realises 5286256 (dec_false fact927) (dec_false fact929) (dec_false fact931) (dec_false fact933) (dec_true fact935) (dec_true fact937) (dec_true fact939) (dec_false fact941) (dec_true fact943) (dec_false fact945) (dec_false fact947) (dec_true fact949) (dec_false fact950) (dec_true fact952) (dec_false fact954) (dec_true fact956) (dec_false fact957) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact963) (dec_false fact964) (dec_true fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow833 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact968, realises833⟩
-- 00000000101101010000101: sum(discrete-reals, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness835 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact970, fact972, fact974, fact976, fact978, fact980, fact982, fact984, fact986, fact988, fact990, fact992, fact993, fact995, fact997, fact999, fact1000, fact1002, fact1003, fact1004, fact1006, fact1007, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises835 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  Core.mk_realises 5287168 (dec_false fact970) (dec_false fact972) (dec_false fact974) (dec_false fact976) (dec_false fact978) (dec_false fact980) (dec_false fact982) (dec_false fact984) (dec_true fact986) (dec_false fact988) (dec_true fact990) (dec_true fact992) (dec_false fact993) (dec_true fact995) (dec_false fact997) (dec_true fact999) (dec_false fact1000) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1006) (dec_false fact1007) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow835 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1011, realises835⟩
-- 00001110101101010000101: sum(discrete-reals, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness836 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared01.fact1435, Shared01.fact1437, Shared01.fact1430, Shared01.fact1439, fact1012, fact1013, fact1014, Shared01.fact1413, Shared01.fact1433, Shared01.fact1414, Shared01.fact1418, Shared01.fact1423, Shared01.fact1421, Shared01.fact1431, Shared01.fact1422, Shared01.fact1420, Shared01.fact1432, Shared01.fact1442, Shared01.fact1425, Shared01.fact1424, Shared01.fact1426, Shared01.fact1434, Shared01.fact1417⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises836 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  Core.mk_realises 5287280 (dec_false Shared01.fact1435) (dec_false Shared01.fact1437) (dec_false Shared01.fact1430) (dec_false Shared01.fact1439) (dec_true fact1012) (dec_true fact1013) (dec_true fact1014) (dec_false Shared01.fact1413) (dec_true Shared01.fact1433) (dec_false Shared01.fact1414) (dec_true Shared01.fact1418) (dec_true Shared01.fact1423) (dec_false Shared01.fact1421) (dec_true Shared01.fact1431) (dec_false Shared01.fact1422) (dec_true Shared01.fact1420) (dec_false Shared01.fact1432) (dec_false Shared01.fact1442) (dec_false Shared01.fact1425) (dec_false Shared01.fact1424) (dec_true Shared01.fact1426) (dec_false Shared01.fact1434) (dec_true Shared01.fact1417)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow836 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared01.fact1436, realises836⟩
-- 00001110100111010000101: sum(either-or, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness845 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises845 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  Core.mk_realises 5290352 (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_true fact1020) (dec_true fact1021) (dec_false fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_true fact1038)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow845 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1039, realises845⟩
-- 00000000001111010000101: sum(unit-interval-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness846 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises846 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  Core.mk_realises 5291008 (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_true fact1051) (dec_true fact1052) (dec_true fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_false fact1061) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow846 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1063, realises846⟩
-- 00001110101111010000101: sum(either-or, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness848 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises848 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  Core.mk_realises 5291376 (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_true fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074) (dec_true fact1075) (dec_true fact1076) (dec_true fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_true fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow848 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1087, realises848⟩
-- 00000000100101000000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness910 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1088, fact1089, fact1090, fact1091, Shared02.fact1822, Shared02.fact1838, Shared02.fact1834, fact1092, Shared02.fact1829, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, Shared02.fact1820, fact1099, fact1100, fact1101, fact1103, Shared02.fact1827, Shared02.fact1832, Shared02.fact1817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises910 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  Core.mk_realises 7350528 (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false Shared02.fact1822) (dec_false Shared02.fact1838) (dec_false Shared02.fact1834) (dec_false fact1092) (dec_true Shared02.fact1829) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_false Shared02.fact1820) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1103) (dec_true Shared02.fact1827) (dec_true Shared02.fact1832) (dec_true Shared02.fact1817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow910 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared02.fact1836, realises910⟩
-- 00001110100101000000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness911 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1124, fact1125, fact1127, fact1128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises911 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  Core.mk_realises 7350640 (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1124) (dec_true fact1125) (dec_true fact1127) (dec_true fact1128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow911 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1129, realises911⟩
-- 00000000101101000000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness913 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises913 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  Core.mk_realises 7351552 (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_true fact1140) (dec_true fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow913 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1153, realises913⟩
-- 00001110101101000000111: sum(khalimsky-line, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness914 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises914 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  Core.mk_realises 7351664 (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_true fact1160) (dec_false fact1161) (dec_true fact1162) (dec_false fact1163) (dec_true fact1164) (dec_true fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow914 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1177, realises914⟩
-- 00000000100111000000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness922 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1178, fact1179, fact1180, fact1181, Shared03.fact1955, Shared03.fact1961, Shared03.fact1959, fact1182, Shared03.fact1957, fact1183, fact1184, fact1185, Shared03.fact1954, fact1186, fact1187, Shared03.fact1952, fact1189, fact1190, fact1192, fact1193, Shared03.fact1956, Shared03.fact1958, Shared03.fact1951⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises922 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  Core.mk_realises 7354624 (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false Shared03.fact1955) (dec_false Shared03.fact1961) (dec_false Shared03.fact1959) (dec_false fact1182) (dec_true Shared03.fact1957) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true Shared03.fact1954) (dec_true fact1186) (dec_false fact1187) (dec_false Shared03.fact1952) (dec_false fact1189) (dec_false fact1190) (dec_false fact1192) (dec_false fact1193) (dec_true Shared03.fact1956) (dec_true Shared03.fact1958) (dec_true Shared03.fact1951)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow922 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared03.fact1960, realises922⟩
-- 00001110100111000000111: sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness923 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact739, fact741, fact743, fact745, fact747, fact749, fact751, fact753, fact755, fact757, fact759, fact761, fact850, fact764, fact766, fact768, fact1194, fact771, fact1195, fact1123, fact775, fact1126, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises923 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  Core.mk_realises 7354736 (dec_false fact739) (dec_false fact741) (dec_false fact743) (dec_false fact745) (dec_true fact747) (dec_true fact749) (dec_true fact751) (dec_false fact753) (dec_true fact755) (dec_false fact757) (dec_false fact759) (dec_true fact761) (dec_true fact850) (dec_true fact764) (dec_false fact766) (dec_false fact768) (dec_false fact1194) (dec_false fact771) (dec_false fact1195) (dec_false fact1123) (dec_true fact775) (dec_true fact1126) (dec_true fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow923 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact780, realises923⟩
-- 00000000101111000000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness925 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact782, fact784, fact786, fact788, Shared03.fact1604, Shared03.fact1626, Shared03.fact1622, fact793, Shared03.fact1614, fact796, fact798, fact728, Shared03.fact1602, fact731, fact733, Shared03.fact1597, fact1188, fact806, fact1191, fact1102, Shared03.fact1610, Shared03.fact1618, Shared03.fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises925 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  Core.mk_realises 7355648 (dec_false fact782) (dec_false fact784) (dec_false fact786) (dec_false fact788) (dec_false Shared03.fact1604) (dec_false Shared03.fact1626) (dec_false Shared03.fact1622) (dec_false fact793) (dec_true Shared03.fact1614) (dec_false fact796) (dec_true fact798) (dec_true fact728) (dec_true Shared03.fact1602) (dec_true fact731) (dec_false fact733) (dec_false Shared03.fact1597) (dec_false fact1188) (dec_false fact806) (dec_false fact1191) (dec_false fact1102) (dec_true Shared03.fact1610) (dec_true Shared03.fact1618) (dec_true Shared03.fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow925 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared03.fact1625, realises925⟩
-- 00001110101111000000111: product(poset-two-zeros, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness926 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared01.fact1299, fact365, fact368, fact371, fact375, fact380, fact383, Shared01.fact1274, Shared03.fact1613, Shared01.fact1277, Shared01.fact1284, Shared03.fact1640, Shared03.fact1601, Shared01.fact1293, Shared01.fact1288, Shared03.fact1596, Shared01.fact1294, fact396, fact424, fact421, Shared03.fact1609, Shared03.fact1617, Shared03.fact1594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises926 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  Core.mk_realises 7355760 (dec_false Shared01.fact1299) (dec_false fact365) (dec_false fact368) (dec_false fact371) (dec_true fact375) (dec_true fact380) (dec_true fact383) (dec_false Shared01.fact1274) (dec_true Shared03.fact1613) (dec_false Shared01.fact1277) (dec_true Shared01.fact1284) (dec_true Shared03.fact1640) (dec_true Shared03.fact1601) (dec_true Shared01.fact1293) (dec_false Shared01.fact1288) (dec_false Shared03.fact1596) (dec_false Shared01.fact1294) (dec_false fact396) (dec_false fact424) (dec_false fact421) (dec_true Shared03.fact1609) (dec_true Shared03.fact1617) (dec_true Shared03.fact1594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow926 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact1624, realises926⟩
-- 00000000100101010000111: sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness973 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1197, fact1199, fact1201, fact1203, Shared03.fact1891, Shared03.fact1907, Shared03.fact1902, fact1205, Shared03.fact1897, fact1207, fact1208, fact1210, fact1212, fact1214, fact1216, Shared03.fact1889, fact1218, fact1220, fact1222, fact1224, Shared03.fact1894, Shared03.fact1900, Shared03.fact1884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises973 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  Core.mk_realises 7383296 (dec_false fact1197) (dec_false fact1199) (dec_false fact1201) (dec_false fact1203) (dec_false Shared03.fact1891) (dec_false Shared03.fact1907) (dec_false Shared03.fact1902) (dec_false fact1205) (dec_true Shared03.fact1897) (dec_false fact1207) (dec_false fact1208) (dec_true fact1210) (dec_false fact1212) (dec_true fact1214) (dec_false fact1216) (dec_true Shared03.fact1889) (dec_false fact1218) (dec_false fact1220) (dec_false fact1222) (dec_false fact1224) (dec_true Shared03.fact1894) (dec_true Shared03.fact1900) (dec_true Shared03.fact1884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow973 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared03.fact1905, realises973⟩
-- 00001110100101010000111: sum(khalimsky-line, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness974 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1245, fact1246, fact1248, fact1249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises974 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  Core.mk_realises 7383408 (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1245) (dec_true fact1246) (dec_true fact1248) (dec_true fact1249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow974 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1250, realises974⟩
-- 00000000101101010000111: sum(khalimsky-line, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness976 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1271, fact1272, fact1274, fact1275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises976 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  Core.mk_realises 7384320 (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1271) (dec_true fact1272) (dec_true fact1274) (dec_true fact1275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow976 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1276, realises976⟩
-- 00001110101101010000111: sum(khalimsky-line, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness977 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1196, fact1198, fact1200, fact1202, fact1277, fact1278, fact1279, fact1204, Shared03.fact1895, fact1206, fact1280, fact1209, fact1211, fact1213, fact1215, Shared03.fact1886, fact1217, fact1219, fact1221, fact1223, Shared03.fact1892, Shared03.fact1898, Shared03.fact1882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises977 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  Core.mk_realises 7384432 (dec_false fact1196) (dec_false fact1198) (dec_false fact1200) (dec_false fact1202) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_false fact1204) (dec_true Shared03.fact1895) (dec_false fact1206) (dec_true fact1280) (dec_true fact1209) (dec_false fact1211) (dec_true fact1213) (dec_false fact1215) (dec_true Shared03.fact1886) (dec_false fact1217) (dec_false fact1219) (dec_false fact1221) (dec_false fact1223) (dec_true Shared03.fact1892) (dec_true Shared03.fact1898) (dec_true Shared03.fact1882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow977 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact1903, realises977⟩
-- 00000000100111010000111: sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness985 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1281, fact1282, fact1283, fact1284, Shared00.fact1928, Shared00.fact1934, Shared00.fact1932, fact1285, Shared00.fact1930, fact1286, fact1287, fact1288, Shared00.fact1927, fact1289, fact1290, Shared00.fact1925, fact1291, fact1292, fact1293, fact1294, Shared00.fact1929, Shared00.fact1931, Shared00.fact1924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises985 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  Core.mk_realises 7387392 (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false Shared00.fact1928) (dec_false Shared00.fact1934) (dec_false Shared00.fact1932) (dec_false fact1285) (dec_true Shared00.fact1930) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true Shared00.fact1927) (dec_true fact1289) (dec_false fact1290) (dec_true Shared00.fact1925) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true Shared00.fact1929) (dec_true Shared00.fact1931) (dec_true Shared00.fact1924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow985 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared00.fact1933, realises985⟩
-- 00001110100111010000111: sum(unit-interval-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness986 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact926, fact928, fact930, fact932, fact934, fact936, fact938, fact940, fact942, fact944, fact946, fact948, fact1027, fact951, fact953, fact955, fact1295, fact958, fact1296, fact1244, fact962, fact1247, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises986 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  Core.mk_realises 7387504 (dec_false fact926) (dec_false fact928) (dec_false fact930) (dec_false fact932) (dec_true fact934) (dec_true fact936) (dec_true fact938) (dec_false fact940) (dec_true fact942) (dec_false fact944) (dec_false fact946) (dec_true fact948) (dec_true fact1027) (dec_true fact951) (dec_false fact953) (dec_true fact955) (dec_false fact1295) (dec_false fact958) (dec_false fact1296) (dec_false fact1244) (dec_true fact962) (dec_true fact1247) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow986 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact967, realises986⟩
-- 00000000101111010000111: sum(unit-interval-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness988 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact969, fact971, fact973, fact975, fact977, fact979, fact981, fact983, fact985, fact987, fact989, fact991, fact1297, fact994, fact996, fact998, fact1298, fact1001, fact1299, fact1270, fact1005, fact1273, fact1008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises988 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  Core.mk_realises 7388416 (dec_false fact969) (dec_false fact971) (dec_false fact973) (dec_false fact975) (dec_false fact977) (dec_false fact979) (dec_false fact981) (dec_false fact983) (dec_true fact985) (dec_false fact987) (dec_true fact989) (dec_true fact991) (dec_true fact1297) (dec_true fact994) (dec_false fact996) (dec_true fact998) (dec_false fact1298) (dec_false fact1001) (dec_false fact1299) (dec_false fact1270) (dec_true fact1005) (dec_true fact1273) (dec_true fact1008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow988 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1010, realises988⟩
-- 00001110101111010000111: unit-interval-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness989 : (¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T1Space TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T2Space TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (CompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Finite TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Countable TopologyByExample.UnitIntervalScottSpace)) ∧ (FirstCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (SecondCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (BaireSpace TopologyByExample.UnitIntervalScottSpace) := ⟨Shared01.fact1298, Shared01.fact1427, Shared01.fact1429, Shared01.fact1438, Shared03.fact1590, Shared03.fact1592, Shared03.fact1591, Shared01.fact1271, Shared03.fact1612, Shared01.fact1276, Shared03.fact1588, Shared03.fact1639, Shared03.fact1600, Shared03.fact1589, Shared01.fact1275, Shared03.fact1885, Shared00.fact2009, Shared01.fact1441, fact1300, Shared01.fact1270, Shared03.fact1608, Shared03.fact1607, Shared03.fact1881⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises989 : Core.studyRow (TopologyByExample.UnitIntervalScottSpace) = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  Core.mk_realises 7388528 (dec_false Shared01.fact1298) (dec_false Shared01.fact1427) (dec_false Shared01.fact1429) (dec_false Shared01.fact1438) (dec_true Shared03.fact1590) (dec_true Shared03.fact1592) (dec_true Shared03.fact1591) (dec_false Shared01.fact1271) (dec_true Shared03.fact1612) (dec_false Shared01.fact1276) (dec_true Shared03.fact1588) (dec_true Shared03.fact1639) (dec_true Shared03.fact1600) (dec_true Shared03.fact1589) (dec_false Shared01.fact1275) (dec_true Shared03.fact1885) (dec_false Shared00.fact2009) (dec_false Shared01.fact1441) (dec_false fact1300) (dec_false Shared01.fact1270) (dec_true Shared03.fact1608) (dec_true Shared03.fact1607) (dec_true Shared03.fact1881)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow989 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UnitIntervalScottSpace), inferInstance, Shared03.fact1623, realises989⟩
-- 10001000000000000001111: closed-extension(sum(cofinite-naturals, product(two-limit-sequence, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1018 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact1301, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1018 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  Core.mk_realises 7864337 (dec_true fact1301) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_true fact1325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1018 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))), inferInstance, fact1326, realises1018⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1327, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false fact1327) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1352, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact255, Shared03.fact259, Shared03.fact235, Shared03.fact260, Shared03.fact226, Shared03.fact263, Shared03.fact251, Shared03.fact193, Shared03.fact243, Shared03.fact198, Shared03.fact201, Shared03.fact217, Shared03.fact209, Shared03.fact237, fact1353, Shared03.fact204, Shared03.fact240, Shared03.fact264, Shared03.fact229, Shared03.fact223, Shared03.fact233, Shared03.fact246, Shared03.fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true Shared03.fact255) (dec_false Shared03.fact259) (dec_false Shared03.fact235) (dec_false Shared03.fact260) (dec_false Shared03.fact226) (dec_false Shared03.fact263) (dec_false Shared03.fact251) (dec_false Shared03.fact193) (dec_false Shared03.fact243) (dec_false Shared03.fact198) (dec_false Shared03.fact201) (dec_true Shared03.fact217) (dec_true Shared03.fact209) (dec_true Shared03.fact237) (dec_true fact1353) (dec_false Shared03.fact204) (dec_false Shared03.fact240) (dec_false Shared03.fact264) (dec_false Shared03.fact229) (dec_true Shared03.fact223) (dec_true Shared03.fact233) (dec_true Shared03.fact246) (dec_true Shared03.fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact258, realises1044⟩
-- 00001100100000000000001: uncountable-johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1118 : (¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := ⟨fact1360, fact1361, fact1363, fact1364, fact1365, fact1356, fact1357, fact1359, fact1354, fact1368, fact1367, fact1369, fact1370, fact1366, fact1371, fact1362, fact1372, fact1376, fact1377, fact1378, fact1358, fact1379, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1118 : Core.studyRow (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  Core.mk_realises 4194608 (dec_false fact1360) (dec_false fact1361) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1356) (dec_false fact1357) (dec_false fact1359) (dec_true fact1354) (dec_false fact1368) (dec_false fact1367) (dec_false fact1369) (dec_false fact1370) (dec_false fact1366) (dec_false fact1371) (dec_false fact1362) (dec_false fact1372) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1358) (dec_false fact1379) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo), inferInstance, fact1355, realises1118⟩
-- 00001100100010000000001: closed-extension(open-extension(uncountable-johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1119 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1382, fact1383, fact1386, fact1391, fact1393, fact1395, fact1397, fact1399, fact1401, fact1403, fact1405, fact1407, fact1409, fact1411, fact1413, fact1385, fact1415, fact1423, fact1425, fact1427, fact1421, fact1429, fact1430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1119 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  Core.mk_realises 4198704 (dec_false fact1382) (dec_false fact1383) (dec_false fact1386) (dec_false fact1391) (dec_true fact1393) (dec_true fact1395) (dec_false fact1397) (dec_false fact1399) (dec_true fact1401) (dec_false fact1403) (dec_false fact1405) (dec_false fact1407) (dec_true fact1409) (dec_false fact1411) (dec_false fact1413) (dec_false fact1385) (dec_false fact1415) (dec_false fact1423) (dec_false fact1425) (dec_false fact1427) (dec_false fact1421) (dec_false fact1429) (dec_true fact1430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))), inferInstance, fact1432, realises1119⟩
-- 00001100100000000000000: sum(smyth-powerdomain-rationals, uncountable-johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1137 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T1Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T2Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(CompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Finite ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Countable ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(BaireSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1137 : Core.studyRow ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) = (fun i ↦ (304 : Nat).testBit i.val) :=
  Core.mk_realises 304 (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)), inferInstance, fact1456, realises1137⟩
-- 00001100100010000000000: sum(closed-extension(open-extension(uncountable-johnstone-dcpo)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1169 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1169 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (4400 : Nat).testBit i.val) :=
  Core.mk_realises 4400 (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1480, realises1169⟩
-- 00001110100000000000001: sum(sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))), closed-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1171 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1171 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (4194672 : Nat).testBit i.val) :=
  Core.mk_realises 4194672 (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194672 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1504, realises1171⟩
-- 00001110100010000000000: sum(open-extension(smyth-powerdomain-rationals), sum(poset-two-zeros, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1177 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1177 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4464 : Nat).testBit i.val) :=
  Core.mk_realises 4464 (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1177 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact1528, realises1177⟩
-- 00001110100010000000001: sum(sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1178 : (¬(TopologyByExample.TDSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1178 : Core.studyRow (((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (4198768 : Nat).testBit i.val) :=
  Core.mk_realises 4198768 (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198768 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1552, realises1178⟩
-- 00001110100010010000001: sum(sum(unit-interval-scott, two-omega-one-top-scott), closed-extension(open-extension(smyth-powerdomain-rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1184 : (¬(TopologyByExample.TDSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T1Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(T2Space (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.SoberSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (CompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(PrespectralSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Finite (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(Countable (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))) ∧ (BaireSpace (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1184 : Core.studyRow (((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) = (fun i ↦ (4231536 : Nat).testBit i.val) :=
  Core.mk_realises 4231536 (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1184 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231536 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))), inferInstance, fact1576, realises1184⟩
-- 11101100000010010001000: van-douwen-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1191 : (TopologyByExample.TDSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.DSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(PrespectralSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(Finite (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) ∧ (¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(BaireSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨Shared02.fact1974, Shared02.fact1956, Shared02.fact1960, Shared02.fact1975, Shared02.fact1971, Shared02.fact1967, Shared02.fact1973, fact1577, fact1578, fact1580, fact1579, Shared02.fact1970, Shared02.fact1962, Shared02.fact1969, fact1581, Shared02.fact1961, fact1584, fact1587, fact1583, Shared02.fact1954, Shared02.fact1968, Shared02.fact1972, Shared02.fact1959⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1191 : Core.studyRow (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) = (fun i ↦ (561207 : Nat).testBit i.val) :=
  Core.mk_realises 561207 (dec_true Shared02.fact1974) (dec_true Shared02.fact1956) (dec_true Shared02.fact1960) (dec_false Shared02.fact1975) (dec_true Shared02.fact1971) (dec_true Shared02.fact1967) (dec_false Shared02.fact1973) (dec_false fact1577) (dec_false fact1578) (dec_false fact1580) (dec_false fact1579) (dec_false Shared02.fact1970) (dec_true Shared02.fact1962) (dec_false Shared02.fact1969) (dec_false fact1581) (dec_true Shared02.fact1961) (dec_false fact1584) (dec_false fact1587) (dec_false fact1583) (dec_true Shared02.fact1954) (dec_false Shared02.fact1968) (dec_false Shared02.fact1972) (dec_false Shared02.fact1959)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561207 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily), inferInstance, Shared02.fact1963, realises1191⟩
-- 11001100000010000000000: sum(product(opc-rationals, cantor-two-origins), van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1205 : (TopologyByExample.TDSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (T1Space (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.DSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.WellFilteredSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(PrespectralSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoherentSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(Finite (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(Countable (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(SecondCountableTopology (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(BaireSpace (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1205 : Core.studyRow (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (4147 : Nat).testBit i.val) :=
  Core.mk_realises 4147 (dec_true fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_true fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1205 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4147 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, fact1611, realises1205⟩
-- 11001100000010000001000: sum(sum(opc-rationals, two-limit-sequence), van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1206 : (TopologyByExample.TDSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (T1Space (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.KCSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(T2Space (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.DSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.WellFilteredSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SoberSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(AlexandrovDiscrete (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.BSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(PrespectralSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoherentSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(ZeroDimensionalSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(Finite (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (Countable (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(SecondCountableTopology (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(BaireSpace (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1206 : Core.studyRow (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (528435 : Nat).testBit i.val) :=
  Core.mk_realises 528435 (dec_true fact1612) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1206 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528435 : Nat).testBit i.val) :=
  ⟨(((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, fact1635, realises1206⟩
-- 11001100000010010001000: sum(van-douwen-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1208 : (TopologyByExample.TDSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1208 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561203 : Nat).testBit i.val) :=
  Core.mk_realises 561203 (dec_true fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1208 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561203 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact1659, realises1208⟩
-- 11001000000111000000111: sum(alexandroff-duplicate(cofinite-naturals), unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1237 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval))) := ⟨fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1674, fact1675, fact1676, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1237 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)) = (fun i ↦ (7354387 : Nat).testBit i.val) :=
  Core.mk_realises 7354387 (dec_true fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354387 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (unitInterval)), inferInstance, fact1694, realises1237⟩
-- 11001000000111000000101: sum(alexandroff-duplicate(countable-power-cofinite-naturals), unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1238 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval))) := ⟨fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1238 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) = (fun i ↦ (5257235 : Nat).testBit i.val) :=
  Core.mk_realises 5257235 (dec_true fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715) (dec_false fact1716) (dec_true fact1717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)), inferInstance, fact1718, realises1238⟩
-- 11001000000110000000101: sum(sum(alexandroff-duplicate(countable-power-cofinite-naturals), unit-interval), duplicate-cofinite-point-coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1311 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (T1Space (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (CompactSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1311 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))) = (fun i ↦ (5249043 : Nat).testBit i.val) :=
  Core.mk_realises 5249043 (dec_true fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_true fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_true fact1741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1311 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249043 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) ⊕ (unitInterval)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point))), inferInstance, fact1742, realises1311⟩
-- 11001000000000010001001: ultrafilter-cofinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1327 : (TopologyByExample.TDSpace TopologyByExample.UltrafilterCofinite) ∧ (T1Space TopologyByExample.UltrafilterCofinite) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(T2Space TopologyByExample.UltrafilterCofinite)) ∧ (TopologyByExample.DSpace TopologyByExample.UltrafilterCofinite) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(AlexandrovDiscrete TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(CompactSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(LocallyCompactSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(PrespectralSpace TopologyByExample.UltrafilterCofinite)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCofinite) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UltrafilterCofinite)) ∧ (¬(Finite TopologyByExample.UltrafilterCofinite)) ∧ (Countable TopologyByExample.UltrafilterCofinite) ∧ (¬(FirstCountableTopology TopologyByExample.UltrafilterCofinite)) ∧ (¬(SecondCountableTopology TopologyByExample.UltrafilterCofinite)) ∧ (BaireSpace TopologyByExample.UltrafilterCofinite) := ⟨fact1743, Shared00.fact1988, Shared00.fact1993, Shared00.fact1994, Shared00.fact1989, Shared00.fact1992, Shared00.fact1997, fact1744, fact1745, fact1747, fact1746, Shared00.fact1990, Shared00.fact1984, Shared00.fact1985, Shared00.fact1986, Shared00.fact1982, Shared00.fact1996, fact1749, Shared00.fact1991, Shared00.fact1987, Shared00.fact1995, fact1750, Shared00.fact1981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1327 : Core.studyRow (TopologyByExample.UltrafilterCofinite) = (fun i ↦ (4751379 : Nat).testBit i.val) :=
  Core.mk_realises 4751379 (dec_true fact1743) (dec_true Shared00.fact1988) (dec_false Shared00.fact1993) (dec_false Shared00.fact1994) (dec_true Shared00.fact1989) (dec_false Shared00.fact1992) (dec_false Shared00.fact1997) (dec_false fact1744) (dec_false fact1745) (dec_false fact1747) (dec_false fact1746) (dec_false Shared00.fact1990) (dec_false Shared00.fact1984) (dec_false Shared00.fact1985) (dec_false Shared00.fact1986) (dec_true Shared00.fact1982) (dec_false Shared00.fact1996) (dec_false fact1749) (dec_false Shared00.fact1991) (dec_true Shared00.fact1987) (dec_false Shared00.fact1995) (dec_false fact1750) (dec_true Shared00.fact1981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751379 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterCofinite), inferInstance, Shared00.fact1998, realises1327⟩
-- 11001100000010000000001: alexandroff-duplicate(sum(product(opc-rationals, cantor-two-origins), van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1356 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Countable (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1752, fact1751, fact1753, fact1754, fact1755, fact1756, fact1757, fact1759, fact1760, fact1762, fact1764, fact1765, fact1766, fact1763, fact1761, fact1767, fact1768, fact1777, fact1778, fact1779, fact1758, fact1780, fact1781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1356 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (4198451 : Nat).testBit i.val) :=
  Core.mk_realises 4198451 (dec_true fact1752) (dec_true fact1751) (dec_false fact1753) (dec_false fact1754) (dec_true fact1755) (dec_true fact1756) (dec_false fact1757) (dec_false fact1759) (dec_false fact1760) (dec_false fact1762) (dec_false fact1764) (dec_false fact1765) (dec_true fact1766) (dec_false fact1763) (dec_false fact1761) (dec_false fact1767) (dec_false fact1768) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1758) (dec_false fact1780) (dec_true fact1781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198451 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, fact1782, realises1356⟩
-- 11001100000010000001001: alexandroff-duplicate(sum(sum(opc-rationals, two-limit-sequence), van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1357 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1784, fact1783, fact1785, fact1786, fact1787, fact1788, fact1789, fact1791, fact1792, fact1794, fact1796, fact1797, fact1798, fact1795, fact1793, fact1799, fact1800, fact1804, fact1805, fact1806, fact1790, fact1807, fact1808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1357 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (4722739 : Nat).testBit i.val) :=
  Core.mk_realises 4722739 (dec_true fact1784) (dec_true fact1783) (dec_false fact1785) (dec_false fact1786) (dec_true fact1787) (dec_true fact1788) (dec_false fact1789) (dec_false fact1791) (dec_false fact1792) (dec_false fact1794) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_false fact1795) (dec_false fact1793) (dec_false fact1799) (dec_false fact1800) (dec_false fact1804) (dec_false fact1805) (dec_true fact1806) (dec_false fact1790) (dec_false fact1807) (dec_true fact1808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722739 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, fact1809, realises1357⟩
-- 11101100000010010001001: alexandroff-duplicate(van-douwen-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1360 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) := ⟨fact1811, fact1810, fact1812, fact1813, fact1814, fact1815, fact1816, fact1818, fact1819, fact1821, fact1823, fact1824, fact1825, fact1822, fact1820, fact1826, fact1827, fact1829, fact1830, fact1831, fact1817, fact1832, fact1833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1360 : Core.studyRow (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) = (fun i ↦ (4755511 : Nat).testBit i.val) :=
  Core.mk_realises 4755511 (dec_true fact1811) (dec_true fact1810) (dec_true fact1812) (dec_false fact1813) (dec_true fact1814) (dec_true fact1815) (dec_false fact1816) (dec_false fact1818) (dec_false fact1819) (dec_false fact1821) (dec_false fact1823) (dec_false fact1824) (dec_true fact1825) (dec_false fact1822) (dec_false fact1820) (dec_true fact1826) (dec_false fact1827) (dec_false fact1829) (dec_false fact1830) (dec_true fact1831) (dec_false fact1817) (dec_false fact1832) (dec_true fact1833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755511 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)), inferInstance, fact1834, realises1360⟩
-- 11001110000010000000110: sum(cofinite-point(rationals), unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1362 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)))) := ⟨fact1835, fact1836, fact1837, fact1838, fact1839, fact1841, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1362 : Core.studyRow ((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)) = (fun i ↦ (3149939 : Nat).testBit i.val) :=
  Core.mk_realises 3149939 (dec_true fact1835) (dec_true fact1836) (dec_false fact1837) (dec_false fact1838) (dec_true fact1839) (dec_true fact1841) (dec_true fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_true fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_true fact1857) (dec_true fact1858) (dec_false fact1859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1362 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149939 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (ℚ)) ⊕ (unitInterval)), inferInstance, fact1860, realises1362⟩
-- 11001110000010000000111: sum(cofinite-point(alexandroff-duplicate(rationals)), unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1365 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval))) := ⟨fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1365 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)) = (fun i ↦ (7344243 : Nat).testBit i.val) :=
  Core.mk_realises 7344243 (dec_true fact1861) (dec_true fact1862) (dec_false fact1863) (dec_false fact1864) (dec_true fact1865) (dec_true fact1866) (dec_true fact1867) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871) (dec_false fact1872) (dec_true fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_true fact1881) (dec_true fact1882) (dec_true fact1883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1365 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344243 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) ⊕ (unitInterval)), inferInstance, fact1884, realises1365⟩
-- 11001100000000010001001: sum(sum(metric-fan, opc-arens-fort), alexandroff-duplicate(van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1419 : (TopologyByExample.TDSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (T1Space (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.WellFilteredSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(CompactSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(PrespectralSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Finite (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (Countable (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (BaireSpace (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1419 : Core.studyRow (((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (4751411 : Nat).testBit i.val) :=
  Core.mk_realises 4751411 (dec_true fact1885) (dec_true fact1886) (dec_false fact1887) (dec_false fact1888) (dec_true fact1889) (dec_true fact1890) (dec_false fact1891) (dec_false fact1892) (dec_false fact1893) (dec_false fact1894) (dec_false fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_false fact1899) (dec_true fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_true fact1904) (dec_false fact1905) (dec_false fact1906) (dec_true fact1907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751411 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, fact1908, realises1419⟩
-- 11001100000010010000001: sum(sum(torus, opc-arens-fort), alexandroff-duplicate(van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1420 : (TopologyByExample.TDSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (T1Space (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.DSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.WellFilteredSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SoberSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(AlexandrovDiscrete (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.BSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CompactSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(PrespectralSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CoherentSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(ZeroDimensionalSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Finite (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Countable (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(FirstCountableTopology (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(SecondCountableTopology (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (BaireSpace (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1420 : Core.studyRow (((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (4231219 : Nat).testBit i.val) :=
  Core.mk_realises 4231219 (dec_true fact1909) (dec_true fact1910) (dec_false fact1911) (dec_false fact1912) (dec_true fact1913) (dec_true fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_false fact1919) (dec_false fact1920) (dec_true fact1921) (dec_false fact1922) (dec_false fact1923) (dec_true fact1924) (dec_false fact1925) (dec_false fact1926) (dec_false fact1927) (dec_false fact1928) (dec_false fact1929) (dec_false fact1930) (dec_true fact1931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231219 : Nat).testBit i.val) :=
  ⟨(((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, fact1932, realises1420⟩
-- 11001100000010010001001: sum(opc-arens-fort, alexandroff-duplicate(van-douwen-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1421 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))) := ⟨fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1421 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) = (fun i ↦ (4755507 : Nat).testBit i.val) :=
  Core.mk_realises 4755507 (dec_true fact1933) (dec_true fact1934) (dec_false fact1935) (dec_false fact1936) (dec_true fact1937) (dec_true fact1938) (dec_false fact1939) (dec_false fact1940) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_false fact1944) (dec_true fact1945) (dec_false fact1946) (dec_false fact1947) (dec_true fact1948) (dec_false fact1949) (dec_false fact1950) (dec_false fact1951) (dec_true fact1952) (dec_false fact1953) (dec_false fact1954) (dec_true fact1955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755507 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.AlexandroffDuplicate (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))), inferInstance, fact1956, realises1421⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
